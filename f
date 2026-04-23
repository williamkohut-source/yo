const PptxGenJS = require("/home/claude/.npm-global/lib/node_modules/pptxgenjs");
const React = require("/home/claude/.npm-global/lib/node_modules/react");
const ReactDOMServer = require("/home/claude/.npm-global/lib/node_modules/react-dom/server");
const sharp = require("/home/claude/.npm-global/lib/node_modules/sharp");
const icons = require("/home/claude/.npm-global/lib/node_modules/react-icons/fa");
const mdIcons = require("/home/claude/.npm-global/lib/node_modules/react-icons/md");
const biIcons = require("/home/claude/.npm-global/lib/node_modules/react-icons/bi");

// Color Palette — Deep Law / Justice theme
// Primary: deep navy #1A2744
// Secondary: rich gold/amber #C9A84C
// Accent: muted red #9B2335
// Background light: #F4F6FA
// Text dark: #1A2744
// Text muted: #5A6A8A

const C = {
  navy: "1A2744",
  gold: "C9A84C",
  red: "9B2335",
  lightBg: "F4F6FA",
  white: "FFFFFF",
  textDark: "1A2744",
  textMuted: "5A6A8A",
  cardBg: "FFFFFF",
  divider: "C9A84C",
  midBlue: "2C3E6B",
  paleGold: "F5EDD6",
};

async function iconToBase64(IconComp, color = "#FFFFFF", size = 256) {
  const svg = ReactDOMServer.renderToStaticMarkup(
    React.createElement(IconComp, { color, size: String(size) })
  );
  const buf = await sharp(Buffer.from(svg)).png().toBuffer();
  return "image/png;base64," + buf.toString("base64");
}

async function main() {
  const pres = new PptxGenJS();
  pres.layout = "LAYOUT_16x9";
  pres.author = "William Kohut";
  pres.title = "Public Health Law: Regulation, Liberty, and Lifestyle";

  // ─── SLIDE 1: TITLE ──────────────────────────────────────────────────────
  {
    const s = pres.addSlide();
    s.background = { color: C.navy };

    // Large golden accent bar on left
    s.addShape(pres.ShapeType.rect, {
      x: 0, y: 0, w: 0.18, h: 5.625,
      fill: { color: C.gold }, line: { color: C.gold }
    });

    // Subtle decorative shape top-right
    s.addShape(pres.ShapeType.rect, {
      x: 7.5, y: 0, w: 2.5, h: 5.625,
      fill: { color: C.midBlue }, line: { color: C.midBlue }
    });
    s.addShape(pres.ShapeType.rect, {
      x: 8.5, y: 0, w: 1.5, h: 5.625,
      fill: { color: "22305A" }, line: { color: "22305A" }
    });

    // Scales of justice icon
    const scalesIcon = await iconToBase64(icons.FaBalanceScale, "#C9A84C", 512);
    s.addImage({ data: scalesIcon, x: 8.55, y: 1.2, w: 1.0, h: 1.0 });

    // PLSC tag
    s.addText("PLSC 2209", {
      x: 0.5, y: 0.8, w: 5, h: 0.35,
      fontSize: 13, color: C.gold, bold: true, charSpacing: 4,
      fontFace: "Calibri", margin: 0
    });

    // Main title
    s.addText("Public Health Law", {
      x: 0.5, y: 1.3, w: 7, h: 0.9,
      fontSize: 44, color: C.white, bold: true,
      fontFace: "Georgia", margin: 0
    });

    s.addText("Regulation, Liberty, and Lifestyle", {
      x: 0.5, y: 2.2, w: 7, h: 0.6,
      fontSize: 22, color: C.gold, bold: false,
      fontFace: "Georgia", italic: true, margin: 0
    });

    // Divider
    s.addShape(pres.ShapeType.rect, {
      x: 0.5, y: 3.0, w: 4.5, h: 0.04,
      fill: { color: C.gold }, line: { color: C.gold }
    });

    s.addText("William Kohut", {
      x: 0.5, y: 3.2, w: 5, h: 0.35,
      fontSize: 15, color: "B0BEDD", fontFace: "Calibri", margin: 0
    });

    s.addText("Yale University  ·  Spring 2025", {
      x: 0.5, y: 3.65, w: 5, h: 0.3,
      fontSize: 12, color: "6A7FA8", fontFace: "Calibri", margin: 0
    });
  }

  // ─── Helper: standard content slide background ───────────────────────────
  function addContentBg(s, accentColor = C.gold) {
    s.background = { color: C.lightBg };
    // Left thin accent
    s.addShape(pres.ShapeType.rect, {
      x: 0, y: 0, w: 0.12, h: 5.625,
      fill: { color: accentColor }, line: { color: accentColor }
    });
  }

  function addSlideTitle(s, title, subtitle = null) {
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 0.22, w: 9.4, h: 0.7,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText(title, {
      x: 0.3, y: 0.22, w: 9.4, h: 0.7,
      fontSize: 22, color: C.white, bold: true,
      fontFace: "Georgia", align: "left", valign: "middle", margin: [0, 0, 0, 0.2]
    });
    if (subtitle) {
      s.addText(subtitle, {
        x: 0.3, y: 0.95, w: 9.4, h: 0.3,
        fontSize: 11, color: C.textMuted, fontFace: "Calibri", italic: true, margin: 0
      });
    }
  }

  function addCard(s, x, y, w, h, accentColor = C.navy) {
    s.addShape(pres.ShapeType.rect, {
      x, y, w, h,
      fill: { color: C.white },
      line: { color: "DDE3EE", width: 1 },
      shadow: { type: "outer", color: "000000", blur: 8, offset: 2, angle: 135, opacity: 0.08 }
    });
    s.addShape(pres.ShapeType.rect, {
      x, y, w: 0.06, h,
      fill: { color: accentColor }, line: { color: accentColor }
    });
  }

  // ─── SLIDE 2: OVERVIEW ───────────────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s);
    addSlideTitle(s, "Overview & Legal Framework");

    // Left column: what is PHL
    addCard(s, 0.3, 1.15, 4.35, 2.05, C.navy);
    s.addText("What Is Public Health Law?", {
      x: 0.5, y: 1.22, w: 4.0, h: 0.35,
      fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0
    });
    s.addText([
      { text: "Governs the government's role in safeguarding population health", options: { bullet: true, breakLine: true } },
      { text: "Focuses on prevention at the population level, not individual treatment", options: { bullet: true, breakLine: true } },
      { text: "Central tension: collective welfare vs. individual liberty", options: { bullet: true } },
    ], {
      x: 0.5, y: 1.62, w: 4.0, h: 1.5,
      fontSize: 12, color: C.textDark, fontFace: "Calibri",
      paraSpaceAfter: 4, margin: 0
    });

    // Right column: legal foundations
    addCard(s, 4.85, 1.15, 4.85, 2.05, C.gold);
    s.addText("Legal Foundations", {
      x: 5.05, y: 1.22, w: 4.45, h: 0.35,
      fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0
    });
    s.addText([
      { text: "State Police Power: inherent authority to regulate health, safety, welfare", options: { bullet: true, breakLine: true } },
      { text: "Federal Authority: Commerce Clause + Taxing & Spending Power", options: { bullet: true, breakLine: true } },
      { text: "CDC: provides guidance only — not enforceable mandates", options: { bullet: true } },
    ], {
      x: 5.05, y: 1.62, w: 4.45, h: 1.5,
      fontSize: 12, color: C.textDark, fontFace: "Calibri",
      paraSpaceAfter: 4, margin: 0
    });

    // Bottom key tension callout
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 3.38, w: 9.4, h: 0.75,
      fill: { color: C.paleGold }, line: { color: C.gold, width: 1.5 }
    });
    s.addText("⚖️  Core tension: When may the state restrict individual autonomy to protect population health?", {
      x: 0.5, y: 3.42, w: 9.0, h: 0.65,
      fontSize: 13, bold: true, color: C.navy, fontFace: "Calibri", valign: "middle", margin: 0
    });

    s.addText("Slide 2", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 3: OLD vs NEW PUBLIC HEALTH ────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.red);
    addSlideTitle(s, "Evolution of Public Health", "Old vs. New Approaches");

    // Two-column comparison
    // Old PH
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 1.1, w: 4.35, h: 3.5,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("OLD PUBLIC HEALTH", {
      x: 0.3, y: 1.1, w: 4.35, h: 0.45,
      fontSize: 13, bold: true, color: C.gold, fontFace: "Georgia",
      align: "center", valign: "middle", charSpacing: 2, margin: 0
    });
    s.addText("19th – Early 20th Century", {
      x: 0.3, y: 1.55, w: 4.35, h: 0.28,
      fontSize: 10, color: "8090B0", fontFace: "Calibri",
      align: "center", italic: true, margin: 0
    });
    s.addText([
      { text: "Focus: Infectious disease (smallpox, plague, TB)", options: { bullet: true, breakLine: true } },
      { text: "Tools: Coercive and intrusive", options: { bullet: true, breakLine: true } },
      { text: "Mandatory vaccination", options: { bullet: true, indentLevel: 1, breakLine: true } },
      { text: "Quarantine and isolation", options: { bullet: true, indentLevel: 1, breakLine: true } },
      { text: "Direct interference with liberty justified by immediate threat", options: { bullet: true } },
    ], {
      x: 0.45, y: 1.9, w: 4.0, h: 2.5,
      fontSize: 12, color: C.white, fontFace: "Calibri",
      paraSpaceAfter: 5, margin: 0
    });

    // Arrow
    s.addShape(pres.ShapeType.rect, {
      x: 4.72, y: 2.6, w: 0.6, h: 0.06,
      fill: { color: C.gold }, line: { color: C.gold }
    });
    s.addText("➜", {
      x: 4.68, y: 2.45, w: 0.7, h: 0.35,
      fontSize: 22, color: C.gold, align: "center", margin: 0
    });

    // New PH
    s.addShape(pres.ShapeType.rect, {
      x: 5.35, y: 1.1, w: 4.35, h: 3.5,
      fill: { color: C.midBlue }, line: { color: C.midBlue }
    });
    s.addText("NEW PUBLIC HEALTH", {
      x: 5.35, y: 1.1, w: 4.35, h: 0.45,
      fontSize: 13, bold: true, color: C.gold, fontFace: "Georgia",
      align: "center", valign: "middle", charSpacing: 2, margin: 0
    });
    s.addText("Mid-20th Century – Present", {
      x: 5.35, y: 1.55, w: 4.35, h: 0.28,
      fontSize: 10, color: "8090B0", fontFace: "Calibri",
      align: "center", italic: true, margin: 0
    });
    s.addText([
      { text: "Focus: Chronic disease (obesity, cancer, heart disease)", options: { bullet: true, breakLine: true } },
      { text: "Causes: Lifestyle & social determinants", options: { bullet: true, breakLine: true } },
      { text: "Tools: Non-coercive behavioral regulation", options: { bullet: true, breakLine: true } },
      { text: "Taxes (cigarettes, soda)", options: { bullet: true, indentLevel: 1, breakLine: true } },
      { text: "Labeling and education", options: { bullet: true, indentLevel: 1, breakLine: true } },
      { text: "Consumer behavior regulation", options: { bullet: true, indentLevel: 1 } },
    ], {
      x: 5.5, y: 1.9, w: 4.0, h: 2.5,
      fontSize: 12, color: C.white, fontFace: "Calibri",
      paraSpaceAfter: 5, margin: 0
    });

    s.addText("Slide 3", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 4: JACOBSON v. MASSACHUSETTS ──────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.gold);
    addSlideTitle(s, "Jacobson v. Massachusetts (1905)", "Foundational Case: State Police Power & Vaccination");

    // Three info cards
    const cardData = [
      { label: "Facts", icon: "📋", text: "Cambridge required smallpox vaccination or $5 fine. Henning Jacobson refused based on personal objection and prior bad experience with vaccines.", color: C.navy },
      { label: "Issue", icon: "❓", text: "Can the state compel vaccination under its police power, even against individual objection?", color: C.midBlue },
      { label: "Holding", icon: "⚖️", text: "YES — the Supreme Court upheld the law. Individual liberty is not absolute and may be restricted for the common good.", color: C.red },
    ];

    for (let i = 0; i < 3; i++) {
      const x = 0.3 + i * 3.2;
      addCard(s, x, 1.1, 3.0, 1.8, cardData[i].color);
      s.addText(cardData[i].label, {
        x: x + 0.18, y: 1.15, w: 2.7, h: 0.35,
        fontSize: 13, bold: true, color: cardData[i].color, fontFace: "Georgia", margin: 0
      });
      s.addText(cardData[i].text, {
        x: x + 0.18, y: 1.55, w: 2.7, h: 1.25,
        fontSize: 11, color: C.textDark, fontFace: "Calibri", margin: 0
      });
    }

    // Rule box
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 3.1, w: 9.4, h: 1.05,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("RULE  —  Public health measures must be: ", {
      x: 0.5, y: 3.12, w: 4.0, h: 0.35,
      fontSize: 12, bold: true, color: C.gold, fontFace: "Georgia", margin: 0
    });
    s.addText([
      { text: "Necessary", options: { bold: true, color: C.gold, breakLine: false } },
      { text: "  ·  ", options: { color: C.white } },
      { text: "Reasonable", options: { bold: true, color: C.gold, breakLine: false } },
      { text: "  ·  ", options: { color: C.white } },
      { text: "Proportional", options: { bold: true, color: C.gold } },
    ], {
      x: 0.5, y: 3.52, w: 9.0, h: 0.5,
      fontSize: 15, fontFace: "Georgia", margin: 0
    });

    s.addText("Significance: Constitutional foundation for vaccine mandates and broad public health regulation.", {
      x: 0.3, y: 4.28, w: 9.4, h: 0.3,
      fontSize: 11, color: C.textMuted, fontFace: "Calibri", italic: true, margin: 0
    });

    s.addText("Slide 4", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 5: JEW HO v. WILLIAMSON ───────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.red);
    addSlideTitle(s, "Jew Ho v. Williamson (1900)", "Limit: Public Health Cannot Be Discriminatory");

    addCard(s, 0.3, 1.1, 5.8, 2.9, C.red);
    s.addText("Facts", { x: 0.5, y: 1.15, w: 5.4, h: 0.32, fontSize: 13, bold: true, color: C.red, fontFace: "Georgia", margin: 0 });
    s.addText("San Francisco imposed a quarantine during a plague outbreak that was applied exclusively to Chinese residents of the city, with no evidentiary basis for targeting this group.", {
      x: 0.5, y: 1.5, w: 5.4, h: 0.7, fontSize: 12, color: C.textDark, fontFace: "Calibri", margin: 0
    });
    s.addText("Holding & Reasoning", { x: 0.5, y: 2.28, w: 5.4, h: 0.32, fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Court STRUCK DOWN the quarantine", options: { bold: true, breakLine: true } },
      { text: "Measure was arbitrary and discriminatory — not rooted in legitimate health necessity", options: { bullet: true, breakLine: true } },
      { text: "Police power cannot be exercised based on prejudice or stereotyping", options: { bullet: true } },
    ], {
      x: 0.5, y: 2.65, w: 5.4, h: 1.2, fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 4, margin: 0
    });

    // Right: Rule callout
    s.addShape(pres.ShapeType.rect, {
      x: 6.3, y: 1.1, w: 3.4, h: 2.9,
      fill: { color: C.red }, line: { color: C.red }
    });
    s.addText("THE RULE", {
      x: 6.3, y: 1.15, w: 3.4, h: 0.4,
      fontSize: 14, bold: true, color: C.white, fontFace: "Georgia", align: "center", charSpacing: 3, margin: 0
    });
    s.addText([
      { text: "Public health actions must be:", options: { breakLine: true, color: C.gold, bold: true } },
      { text: " ", options: { breakLine: true } },
      { text: "Evenly applied", options: { bold: true, color: C.white, breakLine: true } },
      { text: "across all groups", options: { color: "C0C8D8", breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "Evidence-based", options: { bold: true, color: C.white, breakLine: true } },
      { text: "not rooted in fear or prejudice", options: { color: "C0C8D8" } },
    ], {
      x: 6.45, y: 1.65, w: 3.1, h: 2.2,
      fontSize: 13, fontFace: "Calibri", margin: 0
    });

    s.addText("Slide 5", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 6: PRIVACY & TESTING ───────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.gold);
    addSlideTitle(s, "Testing, Privacy & State Power", "State v. Handy  ·  Whalen v. Roe (1977)");

    // Handy
    addCard(s, 0.3, 1.1, 4.35, 3.0, C.red);
    s.addText("State v. Handy", { x: 0.5, y: 1.15, w: 4.0, h: 0.35, fontSize: 13, bold: true, color: C.red, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Mandatory HIV testing of sex offender", options: { bold: true, breakLine: true } },
      { text: "Held UNCONSTITUTIONAL", options: { bold: true, color: C.red, breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "Gov't interest was weak: results came too late to benefit the victim", options: { bullet: true, breakLine: true } },
      { text: "Privacy intrusion was unjustified given the limited public health benefit", options: { bullet: true } },
    ], {
      x: 0.5, y: 1.57, w: 4.0, h: 2.4,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 4, margin: 0
    });

    // Whalen
    addCard(s, 4.85, 1.1, 4.85, 3.0, C.navy);
    s.addText("Whalen v. Roe", { x: 5.05, y: 1.15, w: 4.45, h: 0.35, fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "NY required collection of prescription drug data", options: { bold: true, breakLine: true } },
      { text: "Held CONSTITUTIONAL", options: { bold: true, color: C.navy, breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "State had a strong public health interest in tracking drug use", options: { bullet: true, breakLine: true } },
      { text: "Adequate safeguards reduced risk of disclosure and protected patients", options: { bullet: true } },
    ], {
      x: 5.05, y: 1.57, w: 4.45, h: 2.4,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 4, margin: 0
    });

    // Key principle
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 4.22, w: 9.4, h: 0.6,
      fill: { color: C.paleGold }, line: { color: C.gold, width: 1.5 }
    });
    s.addText("Key Principle: Public health surveillance must balance privacy interests against effectiveness of the health measure.", {
      x: 0.5, y: 4.26, w: 9.0, h: 0.52,
      fontSize: 12, bold: true, color: C.navy, fontFace: "Calibri", valign: "middle", margin: 0
    });

    s.addText("Slide 6", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 7: CIVIL COMMITMENT ────────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.navy);
    addSlideTitle(s, "Civil Commitment", "Addington v. Texas (1979)");

    addCard(s, 0.3, 1.1, 5.6, 3.3, C.navy);
    s.addText("Case Overview", { x: 0.5, y: 1.15, w: 5.2, h: 0.35, fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Facts: Individual involuntarily committed for mental illness", options: { bullet: true, breakLine: true } },
      { text: "Issue: What standard of proof is required before the state can commit a person?", options: { bullet: true, breakLine: true } },
      { text: "Holding: \"Clear and convincing evidence\" standard required", options: { bullet: true, bold: true, breakLine: true } },
      { text: "Commitment involves a significant deprivation of liberty", options: { bullet: true, indentLevel: 1, breakLine: true } },
      { text: "Requires a higher threshold than ordinary civil cases", options: { bullet: true, indentLevel: 1 } },
    ], {
      x: 0.5, y: 1.58, w: 5.2, h: 2.7,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 5, margin: 0
    });

    // Standards of proof comparison
    s.addShape(pres.ShapeType.rect, {
      x: 6.1, y: 1.1, w: 3.6, h: 3.3,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("Standards of Proof", {
      x: 6.1, y: 1.15, w: 3.6, h: 0.38,
      fontSize: 12, bold: true, color: C.gold, fontFace: "Georgia", align: "center", charSpacing: 1, margin: 0
    });

    const standards = [
      { label: "Preponderance", sub: ">50% likely — civil cases", pct: 55, color: "4A7FA8" },
      { label: "Clear & Convincing", sub: "Civil commitment", pct: 75, color: C.gold },
      { label: "Beyond Reasonable Doubt", sub: "Criminal cases", pct: 95, color: C.red },
    ];

    for (let i = 0; i < 3; i++) {
      const yBase = 1.65 + i * 0.85;
      s.addText(standards[i].label, {
        x: 6.2, y: yBase, w: 3.3, h: 0.28,
        fontSize: 10, bold: true, color: C.white, fontFace: "Calibri", margin: 0
      });
      s.addText(standards[i].sub, {
        x: 6.2, y: yBase + 0.25, w: 3.3, h: 0.22,
        fontSize: 9, color: "8090B0", fontFace: "Calibri", italic: true, margin: 0
      });
      // bar bg
      s.addShape(pres.ShapeType.rect, { x: 6.2, y: yBase + 0.5, w: 3.3, h: 0.18, fill: { color: "2C3E6B" }, line: { color: "2C3E6B" } });
      // bar fill
      s.addShape(pres.ShapeType.rect, { x: 6.2, y: yBase + 0.5, w: 3.3 * standards[i].pct / 100, h: 0.18, fill: { color: standards[i].color }, line: { color: standards[i].color } });
    }

    s.addText("Significance: Limits state authority even when acting in the name of public safety.", {
      x: 0.3, y: 4.52, w: 9.4, h: 0.3,
      fontSize: 11, color: C.textMuted, fontFace: "Calibri", italic: true, margin: 0
    });

    s.addText("Slide 7", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 8: ARLINE / DISEASE & DISCRIMINATION ──────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.gold);
    addSlideTitle(s, "Disease & Discrimination", "School Board of Nassau County v. Arline (1987)");

    addCard(s, 0.3, 1.1, 6.0, 3.35, C.gold);
    s.addText("Facts", { x: 0.5, y: 1.15, w: 5.6, h: 0.3, fontSize: 12, bold: true, color: C.gold, fontFace: "Georgia", margin: 0 });
    s.addText("Teacher dismissed after contracting tuberculosis. The school board acted on fear of contagion rather than individualized medical assessment.", {
      x: 0.5, y: 1.48, w: 5.6, h: 0.6, fontSize: 12, color: C.textDark, fontFace: "Calibri", margin: 0
    });
    s.addText("Holding", { x: 0.5, y: 2.12, w: 5.6, h: 0.3, fontSize: 12, bold: true, color: C.navy, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Employer CANNOT exclude individuals with contagious disease unless:", options: { breakLine: true } },
      { text: "Justified by individualized assessment, not fear or assumption", options: { bullet: true, breakLine: true } },
      { text: "Decisions must be based on medical evidence and actual risk", options: { bullet: true } },
    ], {
      x: 0.5, y: 2.45, w: 5.6, h: 1.85,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 4, margin: 0
    });

    // Right: significance box
    s.addShape(pres.ShapeType.rect, {
      x: 6.5, y: 1.1, w: 3.2, h: 3.35,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("WHY IT MATTERS", {
      x: 6.5, y: 1.18, w: 3.2, h: 0.38,
      fontSize: 11, bold: true, color: C.gold, fontFace: "Georgia",
      align: "center", charSpacing: 2, margin: 0
    });
    s.addText([
      { text: "Protects individuals from irrational exclusion based on stigma", options: { bullet: true, breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "Requires evidence-based decision making by employers and institutions", options: { bullet: true, breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "Foundational for disability law and HIV/AIDS policy", options: { bullet: true } },
    ], {
      x: 6.65, y: 1.65, w: 2.9, h: 2.6,
      fontSize: 12, color: C.white, fontFace: "Calibri", paraSpaceAfter: 4, margin: 0
    });

    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 4.56, w: 9.4, h: 0.32,
      fill: { color: C.paleGold }, line: { color: C.gold }
    });
    s.addText("Fear and stigma are not legitimate public health justifications.", {
      x: 0.5, y: 4.58, w: 9.0, h: 0.28,
      fontSize: 11, bold: true, color: C.navy, fontFace: "Georgia", valign: "middle", margin: 0
    });

    s.addText("Slide 8", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 9: TOBACCO ─────────────────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.red);
    addSlideTitle(s, "Regulating Lifestyle: Tobacco", "A Model of Successful Public Health Policy");

    // Policy interventions list
    addCard(s, 0.3, 1.1, 4.4, 3.5, C.red);
    s.addText("Policy Interventions", { x: 0.5, y: 1.15, w: 4.0, h: 0.35, fontSize: 13, bold: true, color: C.red, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Increased tobacco taxation", options: { bullet: true, breakLine: true } },
      { text: "Restrictions on advertising and marketing", options: { bullet: true, breakLine: true } },
      { text: "Smoking bans in public spaces", options: { bullet: true, breakLine: true } },
      { text: "Mandatory warning labels on packaging", options: { bullet: true, breakLine: true } },
      { text: "Litigation against tobacco companies", options: { bullet: true } },
    ], {
      x: 0.5, y: 1.58, w: 4.0, h: 2.9,
      fontSize: 13, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 6, margin: 0
    });

    // Outcome / legal importance
    addCard(s, 4.9, 1.1, 4.8, 3.5, C.navy);
    s.addText("Outcomes & Legal Importance", { x: 5.1, y: 1.15, w: 4.4, h: 0.35, fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Significant, sustained decline in national smoking rates", options: { bullet: true, bold: false, breakLine: true } },
      { text: "Demonstrates effectiveness of non-coercive behavioral regulation", options: { bullet: true, breakLine: true } },
      { text: "Justifies government action on lifestyle without direct mandates", options: { bullet: true } },
    ], {
      x: 5.1, y: 1.58, w: 4.4, h: 1.85,
      fontSize: 13, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 7, margin: 0
    });

    s.addShape(pres.ShapeType.rect, {
      x: 4.9, y: 3.25, w: 4.8, h: 1.1,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("Tobacco = the model for modern\nbehavioral public health policy", {
      x: 4.9, y: 3.25, w: 4.8, h: 1.1,
      fontSize: 15, color: C.gold, bold: true, fontFace: "Georgia",
      align: "center", valign: "middle", margin: 0
    });

    s.addText("Slide 9", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 10: OBESITY ────────────────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.gold);
    addSlideTitle(s, "Obesity & Modern Public Health", "Policy, Legal Challenges, and Individual Choice");

    addCard(s, 0.3, 1.1, 4.35, 3.5, C.gold);
    s.addText("Policy Approaches", { x: 0.5, y: 1.15, w: 4.0, h: 0.35, fontSize: 13, bold: true, color: C.gold, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Mandatory calorie labeling (Affordable Care Act)", options: { bullet: true, breakLine: true } },
      { text: "Soda taxes and sugar regulations", options: { bullet: true, breakLine: true } },
      { text: "School food restrictions and nutrition standards", options: { bullet: true, breakLine: true } },
      { text: "Zoning laws targeting fast food outlets", options: { bullet: true } },
    ], {
      x: 0.5, y: 1.58, w: 4.0, h: 2.9,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 6, margin: 0
    });

    addCard(s, 4.85, 1.1, 4.85, 3.5, C.red);
    s.addText("Legal Challenges", { x: 5.05, y: 1.15, w: 4.45, h: 0.35, fontSize: 13, bold: true, color: C.red, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Difficult to prove causation between a specific product and obesity-related harm", options: { bullet: true, breakLine: true } },
      { text: "Courts emphasize individual choice and personal responsibility", options: { bullet: true, breakLine: true } },
      { text: "Lawsuits (e.g., McDonald's) have largely been unsuccessful", options: { bullet: true } },
    ], {
      x: 5.05, y: 1.58, w: 4.45, h: 2.9,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 6, margin: 0
    });

    // Comparison callout
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 4.73, w: 9.4, h: 0.32,
      fill: { color: C.paleGold }, line: { color: C.gold }
    });
    s.addText("Unlike tobacco: obesity involves multiple causal factors and is harder to regulate legally.", {
      x: 0.5, y: 4.75, w: 9.0, h: 0.28,
      fontSize: 11, bold: true, color: C.navy, fontFace: "Calibri", valign: "middle", margin: 0
    });

    s.addText("Slide 10", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 11: SOCIAL DETERMINANTS ────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.navy);
    addSlideTitle(s, "Social Determinants & The Prevention Paradox");

    // Social determinants grid
    const dets = [
      { label: "Poverty", desc: "Income limits access to healthy food, housing, and care" },
      { label: "Education", desc: "Shapes health literacy and access to stable employment" },
      { label: "Diet & Environment", desc: "Food deserts, pollution, and built environment affect outcomes" },
      { label: "Structural Inequality", desc: "Systemic disparities create persistent health gaps" },
    ];

    for (let i = 0; i < 4; i++) {
      const col = i % 2;
      const row = Math.floor(i / 2);
      const x = 0.3 + col * 4.7;
      const y = 1.1 + row * 1.3;
      addCard(s, x, y, 4.5, 1.15, C.navy);
      s.addText(dets[i].label, {
        x: x + 0.18, y: y + 0.06, w: 4.2, h: 0.32,
        fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0
      });
      s.addText(dets[i].desc, {
        x: x + 0.18, y: y + 0.42, w: 4.2, h: 0.65,
        fontSize: 11, color: C.textMuted, fontFace: "Calibri", margin: 0
      });
    }

    // Prevention Paradox
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 3.82, w: 9.4, h: 1.2,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("The Prevention Paradox", {
      x: 0.5, y: 3.86, w: 9.0, h: 0.35,
      fontSize: 14, bold: true, color: C.gold, fontFace: "Georgia", margin: 0
    });
    s.addText("Public health measures produce large benefits for the population but small, often invisible benefits for any given individual — leading to widespread resistance against health regulation.", {
      x: 0.5, y: 4.22, w: 9.0, h: 0.7,
      fontSize: 12, color: C.white, fontFace: "Calibri", margin: 0
    });

    s.addText("Slide 11", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 12: CONSUMER CHOICE ────────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.gold);
    addSlideTitle(s, "Consumer Choice & Government Regulation", "Tools, Examples & the Central Question");

    // Tools column
    addCard(s, 0.3, 1.1, 4.35, 2.8, C.navy);
    s.addText("Government Regulatory Tools", { x: 0.5, y: 1.15, w: 4.0, h: 0.35, fontSize: 13, bold: true, color: C.navy, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "\"Sin taxes\" — cigarettes, soda, alcohol", options: { bullet: true, breakLine: true } },
      { text: "Time, place, and manner restrictions", options: { bullet: true, breakLine: true } },
      { text: "Age limits and sales regulations", options: { bullet: true, breakLine: true } },
      { text: "Outright bans and mandatory labeling", options: { bullet: true } },
    ], {
      x: 0.5, y: 1.58, w: 4.0, h: 2.2,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 6, margin: 0
    });

    // Examples column
    addCard(s, 4.85, 1.1, 4.85, 2.8, C.gold);
    s.addText("Real-World Examples", { x: 5.05, y: 1.15, w: 4.45, h: 0.35, fontSize: 13, bold: true, color: C.gold, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Alcohol restrictions (Utah, dry counties)", options: { bullet: true, breakLine: true } },
      { text: "Cigarette vending machine restrictions", options: { bullet: true, breakLine: true } },
      { text: "School-based food and beverage regulations", options: { bullet: true } },
    ], {
      x: 5.05, y: 1.58, w: 4.45, h: 2.2,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 6, margin: 0
    });

    // Central question
    s.addShape(pres.ShapeType.rect, {
      x: 0.3, y: 4.05, w: 9.4, h: 0.9,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("Central Question:", {
      x: 0.5, y: 4.08, w: 9.0, h: 0.32,
      fontSize: 12, bold: true, color: C.gold, fontFace: "Georgia", margin: 0
    });
    s.addText("To what extent should the government regulate personal lifestyle choices in the name of public health?", {
      x: 0.5, y: 4.4, w: 9.0, h: 0.48,
      fontSize: 13, color: C.white, fontFace: "Calibri", italic: true, margin: 0
    });

    s.addText("Slide 12", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 13: EXPERIMENTAL DRUG ACCESS ──────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.red);
    addSlideTitle(s, "Experimental Drug Access", "Abigail Alliance v. Von Eschenbach (2007)");

    addCard(s, 0.3, 1.1, 5.8, 3.3, C.red);
    s.addText("Case Summary", { x: 0.5, y: 1.15, w: 5.4, h: 0.32, fontSize: 13, bold: true, color: C.red, fontFace: "Georgia", margin: 0 });
    s.addText([
      { text: "Facts: Terminally ill patients sought access to experimental (unapproved) drugs", options: { bullet: true, breakLine: true } },
      { text: "Issue: Is there a constitutional right to access experimental treatments?", options: { bullet: true, breakLine: true } },
      { text: "Holding: NO — there is no fundamental right to access unapproved drugs", options: { bullet: true, bold: true, breakLine: true } },
      { text: "The government has authority to regulate for safety and efficacy", options: { bullet: true, indentLevel: 1, breakLine: true } },
      { text: "FDA oversight does not violate substantive due process rights", options: { bullet: true, indentLevel: 1 } },
    ], {
      x: 0.5, y: 1.55, w: 5.4, h: 2.75,
      fontSize: 12, color: C.textDark, fontFace: "Calibri", paraSpaceAfter: 5, margin: 0
    });

    s.addShape(pres.ShapeType.rect, {
      x: 6.3, y: 1.1, w: 3.4, h: 3.3,
      fill: { color: C.navy }, line: { color: C.navy }
    });
    s.addText("Significance", {
      x: 6.3, y: 1.15, w: 3.4, h: 0.38,
      fontSize: 13, bold: true, color: C.gold, fontFace: "Georgia",
      align: "center", charSpacing: 2, margin: 0
    });
    s.addText([
      { text: "Reinforces limits on individual autonomy in medical decision-making", options: { bullet: true, breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "State interest in safe, effective medicine can outweigh personal desire for access", options: { bullet: true, breakLine: true } },
      { text: " ", options: { breakLine: true } },
      { text: "Tension between paternalism and self-determination remains unresolved", options: { bullet: true } },
    ], {
      x: 6.45, y: 1.65, w: 3.1, h: 2.6,
      fontSize: 12, color: C.white, fontFace: "Calibri", paraSpaceAfter: 4, margin: 0
    });

    s.addText("Slide 13", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  // ─── SLIDE 14: CONCLUSION ─────────────────────────────────────────────────
  {
    const s = pres.addSlide();
    s.background = { color: C.navy };

    s.addShape(pres.ShapeType.rect, {
      x: 0, y: 0, w: 0.18, h: 5.625,
      fill: { color: C.gold }, line: { color: C.gold }
    });
    s.addShape(pres.ShapeType.rect, {
      x: 7.3, y: 0, w: 2.7, h: 5.625,
      fill: { color: C.midBlue }, line: { color: C.midBlue }
    });

    s.addText("Key Takeaways", {
      x: 0.4, y: 0.3, w: 6.7, h: 0.58,
      fontSize: 28, bold: true, color: C.gold, fontFace: "Georgia", margin: 0
    });

    const points = [
      "Public health law is grounded in state police power — authority to regulate for health, safety, and welfare.",
      "Under Jacobson, government may restrict liberty when measures are necessary, reasonable, and proportional.",
      "Limits exist: measures cannot be discriminatory (Jew Ho), must be evidence-based (Arline), and must justify privacy intrusions (Handy, Whalen).",
      "Modern public health has shifted toward behavioral regulation (tobacco, diet, alcohol) and addressing social determinants.",
    ];

    for (let i = 0; i < points.length; i++) {
      s.addShape(pres.ShapeType.rect, {
        x: 0.4, y: 1.05 + i * 0.93, w: 0.38, h: 0.38,
        fill: { color: C.gold }, line: { color: C.gold }
      });
      s.addText(String(i + 1), {
        x: 0.4, y: 1.05 + i * 0.93, w: 0.38, h: 0.38,
        fontSize: 14, bold: true, color: C.navy, fontFace: "Georgia",
        align: "center", valign: "middle", margin: 0
      });
      s.addText(points[i], {
        x: 0.9, y: 1.05 + i * 0.93, w: 6.2, h: 0.38,
        fontSize: 12, color: C.white, fontFace: "Calibri",
        valign: "middle", margin: 0
      });
    }

    s.addText("Ongoing challenge: balancing individual autonomy vs. population health outcomes", {
      x: 0.4, y: 4.85, w: 6.7, h: 0.35,
      fontSize: 12, color: C.gold, fontFace: "Calibri", italic: true, bold: true, margin: 0
    });

    s.addText("Slide 14", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "6A7FA8", margin: 0 });
  }

  // ─── SLIDE 15: QUESTIONS ─────────────────────────────────────────────────
  {
    const s = pres.addSlide();
    addContentBg(s, C.gold);
    addSlideTitle(s, "Discussion Questions");

    const qs = [
      "When should public health override individual liberty?",
      "Are lifestyle regulations (diet, smoking, alcohol) justified or excessive?",
      "Should states limit exemptions to vaccination requirements?",
      "Is obesity a public health issue or a matter of personal responsibility?",
      "Where should courts draw the line in applying Jacobson today?",
    ];

    for (let i = 0; i < qs.length; i++) {
      const y = 1.15 + i * 0.82;
      s.addShape(pres.ShapeType.rect, {
        x: 0.3, y, w: 9.4, h: 0.68,
        fill: { color: i % 2 === 0 ? C.white : C.paleGold },
        line: { color: "DDE3EE", width: 1 },
        shadow: { type: "outer", color: "000000", blur: 4, offset: 1, angle: 135, opacity: 0.06 }
      });
      s.addShape(pres.ShapeType.rect, {
        x: 0.3, y, w: 0.06, h: 0.68,
        fill: { color: i % 2 === 0 ? C.navy : C.gold },
        line: { color: i % 2 === 0 ? C.navy : C.gold }
      });
      s.addText(`Q${i + 1}`, {
        x: 0.45, y: y + 0.08, w: 0.5, h: 0.52,
        fontSize: 13, bold: true, color: i % 2 === 0 ? C.navy : C.gold,
        fontFace: "Georgia", valign: "middle", margin: 0
      });
      s.addText(qs[i], {
        x: 0.98, y: y + 0.08, w: 8.5, h: 0.52,
        fontSize: 13, color: C.textDark, fontFace: "Calibri",
        valign: "middle", margin: 0
      });
    }

    s.addText("Slide 15", { x: 9.3, y: 5.3, w: 0.6, h: 0.2, fontSize: 9, color: "B0BEDD", margin: 0 });
  }

  await pres.writeFile({ fileName: "/home/claude/phl/PublicHealthLaw.pptx" });
  console.log("Done!");
}

main().catch(console.error);
