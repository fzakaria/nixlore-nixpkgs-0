From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-10-01
Date: Thu, 01 Oct 2026 21:20:17 +0000
Message-ID: <569184.patch.9c29625368da@nixpkgs.nixlore.dev>
In-Reply-To: <569184@nixpkgs.nixlore.dev>
References: <569184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569184/commits/9c29625368da913c214d787f797e7dd6a368c92b
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-10-01, at commit c2877069157fa9e325292d6141e5cd54b1e98ff7.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@c287706
- Nixpkgs upstream reference: NixOS/nixpkgs@67a3b45
---
 .../typst/typst-packages-from-universe.toml   | 1527 +++++++++++++++++
 1 file changed, 1527 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index ffcdf507ae0b..f1ff6e373a45 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -98,6 +98,16 @@ license = [
 ]
 homepage = "https://git.sr.ht/~slowjo/typst-abbr"
 
+[abbrev."0.2.0"]
+url = "https://packages.typst.org/preview/abbrev-0.2.0.tar.gz"
+hash = "sha256-oYwn0VZtJYBAy4PmUSZyRDQVWASOuVJecvpeOpfRINY="
+typstDeps = []
+description = "A lightweight, language-independent package for defining, using, and listing abbreviations, acronyms, initialisms, glossary terms, symbols, and custom term lists"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/girasole123/Abbrev"
+
 [abbrev."0.1.7"]
 url = "https://packages.typst.org/preview/abbrev-0.1.7.tar.gz"
 hash = "sha256-BNg9prcMY2683lwfBPlcqHYETKp2nxleGqEO45suYtY="
@@ -730,6 +740,20 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/Typst-checklist-template"
 
+[aero-dhbw."0.4.2"]
+url = "https://packages.typst.org/preview/aero-dhbw-0.4.2.tar.gz"
+hash = "sha256-pbutzY2ByRu/+4uCR5YxmK6NIDUgy4/IvGuRaNCdb5k="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossy_0_9_2",
+]
+description = "Template for TX000 papers at DHBW Ravensburg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cocoveal/aero-dhbw"
+
 [aero-dhbw."0.4.1"]
 url = "https://packages.typst.org/preview/aero-dhbw-0.4.1.tar.gz"
 hash = "sha256-NNKa/+aZimjPQByZYDlilIqWow09Ii8iugAkF7O5Zzw="
@@ -1551,6 +1575,16 @@ license = [
     "MIT",
 ]
 
+[animo."0.1.1"]
+url = "https://packages.typst.org/preview/animo-0.1.1.tar.gz"
+hash = "sha256-OqPimttH/74dHnJk2pxitHozIG9BSkixgcgpoaVSiDE="
+typstDeps = []
+description = "Build dynamic HTML and static PDF presentations"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/reproducible-reporting/animo"
+
 [ankify."0.1.0"]
 url = "https://packages.typst.org/preview/ankify-0.1.0.tar.gz"
 hash = "sha256-sbSV4jvc6VVeLIe8j/knpNJ1Z8R426bXqnpUTX38icY="
@@ -1974,6 +2008,18 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[approximate-acmsmall."0.2.1"]
+url = "https://packages.typst.org/preview/approximate-acmsmall-0.2.1.tar.gz"
+hash = "sha256-CCeDhcQnpffvXTWuVE2aQacpyGCeEJQGQqXkRHpmk9s="
+typstDeps = [
+    "bullseye_0_1_0",
+]
+description = "An imitation of the 'acmart' LaTeX document class from ACM, with the 'acmsmall' option"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/gasche/approximate-acmsmall-typst-template"
+
 [approximate-acmsmall."0.2.0"]
 url = "https://packages.typst.org/preview/approximate-acmsmall-0.2.0.tar.gz"
 hash = "sha256-+lRXEzmDpXAdKXdGnJ5stWL+5IJPXFRbKLqSWJYO67w="
@@ -2025,6 +2071,17 @@ license = [
     "MIT",
 ]
 
+[araby-book."0.2.0"]
+url = "https://packages.typst.org/preview/araby-book-0.2.0.tar.gz"
+hash = "sha256-7OCiuNDnLWsndq/o8+EdFBuLZKu63MyynrKE9XYGNPA="
+typstDeps = []
+description = "A minimalist template for typesetting Arabic books"
+license = [
+    "BSD-3-Clause",
+    "0BSD",
+]
+homepage = "https://github.com/Abdelaziz-Islam-Galal/araby-book"
+
 [araby-book."0.1.0"]
 url = "https://packages.typst.org/preview/araby-book-0.1.0.tar.gz"
 hash = "sha256-QRwGgsXy/OLEKa0z5TrqLdtsGu8oAWnbdkjIkGoH05c="
@@ -2425,6 +2482,29 @@ license = [
 ]
 homepage = "https://github.com/aybangueco/ats-friendly-resume"
 
+[atsthetic-cv."0.1.0"]
+url = "https://packages.typst.org/preview/atsthetic-cv-0.1.0.tar.gz"
+hash = "sha256-6+s5TClVNlG8gstvtO0k0hkT1t36yYydS8qrALUIG5k="
+typstDeps = [
+    "octique_0_1_1",
+    "uniwarn_0_1_1",
+]
+description = "ATS-friendly aesthetic cv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/arsmoriendy/atsthetic-cv"
+
+[attributionistic."0.1.0"]
+url = "https://packages.typst.org/preview/attributionistic-0.1.0.tar.gz"
+hash = "sha256-m5Vf4YDFRZCb48O6HhXNpXkPcAGQ8mpK9WK7rjDnKa0="
+typstDeps = []
+description = "Gather attributed figures and create image attributions section"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lines-of-codes/typst-attributionistic"
+
 [auto-bidi."0.1.0"]
 url = "https://packages.typst.org/preview/auto-bidi-0.1.0.tar.gz"
 hash = "sha256-U05E+Wh2LuEmzUISGrqcZOqh20DPez9n4S8jIaA60MU="
@@ -2704,6 +2784,26 @@ license = [
 ]
 homepage = "https://github.com/rice8y/axodendron"
 
+[azubinachweis."0.1.1"]
+url = "https://packages.typst.org/preview/azubinachweis-0.1.1.tar.gz"
+hash = "sha256-GnozMvzUTLN8LrhBcjBbN2nuMOZ8RPyD1SoChrUJyHk="
+typstDeps = []
+description = "Ausbildungsnachweis — German apprenticeship report sheet"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AyloRyd/azubinachweis"
+
+[azubinachweis."0.1.0"]
+url = "https://packages.typst.org/preview/azubinachweis-0.1.0.tar.gz"
+hash = "sha256-0hbyw2K8NqlgjSvSQ9Qjh0FzajZEueO7AmZ0hukQ8oc="
+typstDeps = []
+description = "Ausbildungsnachweis — German apprenticeship report sheet"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AyloRyd/azubinachweis"
+
 [babble-bubbles."0.1.0"]
 url = "https://packages.typst.org/preview/babble-bubbles-0.1.0.tar.gz"
 hash = "sha256-orOm67ydNPmIangnUNiiHiPU6Y5ivQ4KEmCWkFdwdw0="
@@ -2831,6 +2931,16 @@ license = [
 ]
 homepage = "https://github.com/isaacew/aiaa-typst"
 
+[bamdone-ieeeconf."0.1.4"]
+url = "https://packages.typst.org/preview/bamdone-ieeeconf-0.1.4.tar.gz"
+hash = "sha256-86AORF4bIHRZ5arzVjrbRTELMz1af4ESr9G6RT62SMY="
+typstDeps = []
+description = "An IEEE-style paper template to publish at conferences and journals for Electrical Engineering, Computer Science, and Computer Engineering"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/typst/templates"
+
 [bamdone-ieeeconf."0.1.3"]
 url = "https://packages.typst.org/preview/bamdone-ieeeconf-0.1.3.tar.gz"
 hash = "sha256-RVRTfYWfqCrazmYTFkxGJyZX4FalIJkAUvXOWY6Xbzg="
@@ -3501,6 +3611,16 @@ license = [
 ]
 homepage = "https://github.com/Tikitikitikidesuka/typst-upm-report"
 
+[beautiframe."0.4.6"]
+url = "https://packages.typst.org/preview/beautiframe-0.4.6.tar.gz"
+hash = "sha256-U+4OYmoSblmyYS7XC4OlYyq+XxYwoq1h+UcC6RrTtiE="
+typstDeps = []
+description = "Beautiful theorem-like environments with 9 styles and French math preset"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautiframe"
+
 [beautiframe."0.4.5"]
 url = "https://packages.typst.org/preview/beautiframe-0.4.5.tar.gz"
 hash = "sha256-+SJVxd+97tYdo4MYMz/dOhyHKZfVry5dsurNnB15qeY="
@@ -3551,6 +3671,16 @@ license = [
 ]
 homepage = "https://github.com/judgeNotFound/beautiful-abs"
 
+[beautitled."0.3.1"]
+url = "https://packages.typst.org/preview/beautitled-0.3.1.tar.gz"
+hash = "sha256-Fj9QJGJeN7kxi4GxmTvZ6yEKF52fUBQoi4jqKjwFPag="
+typstDeps = []
+description = "Sleek print-friendly heading styles for chapters, sections, parts, and tables of contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautitled"
+
 [beautitled."0.3.0"]
 url = "https://packages.typst.org/preview/beautitled-0.3.0.tar.gz"
 hash = "sha256-oC2N+gKwvlFKVzqBsVeWIgNqo7QAss8g/xCoUvtzXQk="
@@ -3844,6 +3974,16 @@ license = [
 ]
 homepage = "https://github.com/garethwebber/business-report"
 
+[bizu-sheet."0.1.0"]
+url = "https://packages.typst.org/preview/bizu-sheet-0.1.0.tar.gz"
+hash = "sha256-VFSROS+9FKQmBiHHUDSMajVadVwkr6YvfCR0rrGGGUw="
+typstDeps = []
+description = "Create compact revision sheets with cards, formulas, units, and checklists"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/silveirinhajuan/bizu-sheet"
+
 [black-angular-frame."0.1.1"]
 url = "https://packages.typst.org/preview/black-angular-frame-0.1.1.tar.gz"
 hash = "sha256-SV5eoo6a7gIW73RCleAE9rmawtKxfVv6AmujH4iL3/A="
@@ -4003,6 +4143,26 @@ license = [
 ]
 homepage = "https://github.com/daleione/blockcell"
 
+[blockst."0.4.1"]
+url = "https://packages.typst.org/preview/blockst-0.4.1.tar.gz"
+hash = "sha256-091t9jvjwmXcxaGZ2V52bDQ+BF/Fe4qMHP3qWWCpjtg="
+typstDeps = []
+description = "Render Scratch, Blockly, MakeCode and Open Roberta blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
+[blockst."0.4.0"]
+url = "https://packages.typst.org/preview/blockst-0.4.0.tar.gz"
+hash = "sha256-j2JynJvEgggm459hU3Zs70J5oG/A/RVkS/snCqZWVeI="
+typstDeps = []
+description = "Render Scratch, Blockly, MakeCode and Open Roberta blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
 [blockst."0.3.0"]
 url = "https://packages.typst.org/preview/blockst-0.3.0.tar.gz"
 hash = "sha256-1BLxds2Z7DtVMPrJ6YmDx+4eMEbTpUO/HnPi4GQn/EM="
@@ -4298,6 +4458,23 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."5.1.1"]
+url = "https://packages.typst.org/preview/bookly-5.1.1.tar.gz"
+hash = "sha256-qo7Ege9tpxmHrjcIRyGmYGbHEuyzgzKRu7ksR3m9Oms="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_3",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_1",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [bookly."5.1.0"]
 url = "https://packages.typst.org/preview/bookly-5.1.0.tar.gz"
 hash = "sha256-OPUCyC3QfWuwEG08zcuThhxRl1SFJ5freW88wqgZVr0="
@@ -4705,6 +4882,18 @@ license = [
 ]
 homepage = "https://github.com/bzindovic/typst-packages"
 
+[booktyps."0.1.0"]
+url = "https://packages.typst.org/preview/booktyps-0.1.0.tar.gz"
+hash = "sha256-fAoZLz6hZlG2khxwhFaWroaDegNKURmI8WD7HjzlJvo="
+typstDeps = [
+    "uniwarn_0_1_1",
+]
+description = "The booktabs look for tables, read off the table's own structure, with lots of configurability"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zral0kh/booktyps"
+
 [booticons."0.0.1"]
 url = "https://packages.typst.org/preview/booticons-0.0.1.tar.gz"
 hash = "sha256-xOEHk6dxVzFtTT+72LPfofYv/NhT+XSLvJscrvQuoLM="
@@ -4835,6 +5024,18 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
+[brilliant-cv."4.1.1"]
+url = "https://packages.typst.org/preview/brilliant-cv-4.1.1.tar.gz"
+hash = "sha256-nohKIkIf0nnfB0lFP/9vh6tJFeRdl9HXFS2jF+kUPPU="
+typstDeps = [
+    "fontawesome_0_6_2",
+]
+description = "💼 Modular, multilingual CV and cover letter template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
 [brilliant-cv."4.1.0"]
 url = "https://packages.typst.org/preview/brilliant-cv-4.1.0.tar.gz"
 hash = "sha256-pTq2q8CkypDJgTHnpeV0UrYe2S5dkkjqdgq3jhOsYnc="
@@ -5104,6 +5305,16 @@ license = [
 ]
 homepage = "https://github.com/inuEbisu/bubble-zju"
 
+[bulb."0.3.0"]
+url = "https://packages.typst.org/preview/bulb-0.3.0.tar.gz"
+hash = "sha256-PtxMdaecGBKdzTW9hyGV7Zc8NbnpjrZkj2jxAdIwfms="
+typstDeps = []
+description = "Image dithering plugin, powered by WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mielpeeters/bulb-typst"
+
 [bulb."0.2.1"]
 url = "https://packages.typst.org/preview/bulb-0.2.1.tar.gz"
 hash = "sha256-IUTeL0NnS7dlBe/L4idLw94186WOYQ8WxbpvnDANU7Y="
@@ -6121,6 +6332,31 @@ license = [
 ]
 homepage = "https://github.com/johannes-wolf/typst-canvas"
 
+[cetz-feynman-lite."0.1.0"]
+url = "https://packages.typst.org/preview/cetz-feynman-lite-0.1.0.tar.gz"
+hash = "sha256-UM0Uwn2ofGKEX9/2CbtTHwCFsXPo+E+X2HrZrFhq1Lc="
+typstDeps = [
+    "cetz_0_5_2",
+    "tidy_0_4_3",
+]
+description = "Draw customizable Feynman diagrams with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ZhouRui-xzit/Cetz-Feynman-Lite"
+
+[cetz-fields."0.1.0"]
+url = "https://packages.typst.org/preview/cetz-fields-0.1.0.tar.gz"
+hash = "sha256-5+brzeCXgOvZzOQfqT6JR2oLjeRCYeyZtzXvxqEMTh8="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Fast, configurable Coulomb-field diagrams drawn with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/lukahasch/cetz-fields"
+
 [cetz-plot."0.1.4"]
 url = "https://packages.typst.org/preview/cetz-plot-0.1.4.tar.gz"
 hash = "sha256-KqqWc7CRaLL3LioE87y20Uw6wj4pvM//tWhjbHb9jS8="
@@ -6384,6 +6620,18 @@ license = [
 ]
 homepage = "https://github.com/Dottellini/check-six"
 
+[checkitoff."0.1.0"]
+url = "https://packages.typst.org/preview/checkitoff-0.1.0.tar.gz"
+hash = "sha256-TuftUy2uBovYqjnaujMeMyxZuL1w6Nmv+hdRo7/chs8="
+typstDeps = [
+    "contexture_0_1_0",
+]
+description = "Reporting-guideline checklists (CONSORT, STROBE, SPIRIT...) filled automatically from labels anchored in the manuscript, with real page numbers from the same compilation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-checkitoff"
+
 [cheda-seu-thesis."0.3.4"]
 url = "https://packages.typst.org/preview/cheda-seu-thesis-0.3.4.tar.gz"
 hash = "sha256-PguusfcdtPd1RZ0cLORjsLaPGDFpD7z/GqEaPqbShNw="
@@ -6597,6 +6845,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/chemicoms-paper"
 
+[chengsi."0.1.2"]
+url = "https://packages.typst.org/preview/chengsi-0.1.2.tar.gz"
+hash = "sha256-T3kJQEUn06b5lFn00X/zl5H3dgOPJG1lj49eh3styEo="
+typstDeps = []
+description = "Chinese and English mathematics notes in three palettes"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/zhaozigu/typst-chengsi-template"
+
 [chengsi."0.1.0"]
 url = "https://packages.typst.org/preview/chengsi-0.1.0.tar.gz"
 hash = "sha256-MWeYtLk+VtE3Nj+5R9mXvmMiAGsvfOdHIHGFqWR29YE="
@@ -7389,6 +7647,21 @@ license = [
     "MIT-0",
 ]
 
+[classic-aau-report."0.3.2"]
+url = "https://packages.typst.org/preview/classic-aau-report-0.3.2.tar.gz"
+hash = "sha256-jl3za9tv5U6XZPiHTSB58+GTizGPAzdxNY+12dWFrjM="
+typstDeps = [
+    "glossy_0_9_2",
+    "headcount_0_1_1",
+    "hydra_0_6_3",
+    "subpar_0_2_2",
+]
+description = "A report template for students at Aalborg University (AAU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tinggaard/classic-aau-report"
+
 [classic-aau-report."0.3.1"]
 url = "https://packages.typst.org/preview/classic-aau-report-0.3.1.tar.gz"
 hash = "sha256-kDy0Z0f2ifKOdKa/PaPP608qXzmw1E6NTL40dIUY0iQ="
@@ -7582,6 +7855,17 @@ license = [
 ]
 homepage = "https://github.com/tibirius24/classic-tud-math-thesis"
 
+[classic-uni-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/classic-uni-thesis-0.1.0.tar.gz"
+hash = "sha256-kCC+t7hN/iu7v78w53gz2ZPJR8KpYzs4jDLg2JfvCG4="
+typstDeps = []
+description = "Tesis de pregrado de la Universidad Nacional de Ingeniería"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bxcowo/classic-uni-thesis"
+
 [classicthesis."0.1.0"]
 url = "https://packages.typst.org/preview/classicthesis-0.1.0.tar.gz"
 hash = "sha256-vwH5aDnDDNlki6Sb2OISLRHYMJ7esRudfLB6WPwDJhA="
@@ -8048,6 +8332,15 @@ license = [
 ]
 homepage = "https://github.com/stefan-ctrl/clean-hda-typst-template"
 
+[clean-htl."0.1.0"]
+url = "https://packages.typst.org/preview/clean-htl-0.1.0.tar.gz"
+hash = "sha256-cTm8e/WoCxmW1BxflBvMibK+8ksYvp6OK6UuV2vwS8I="
+typstDeps = []
+description = "Clean class notes for HTL students"
+license = [
+    "MIT-0",
+]
+
 [clean-hwr."0.2.0"]
 url = "https://packages.typst.org/preview/clean-hwr-0.2.0.tar.gz"
 hash = "sha256-UZaGiYDaCU1aKyzLeQcB45vm33TsxjB3tpJAx+oF9Ys="
@@ -8490,6 +8783,15 @@ license = [
 ]
 homepage = "https://github.com/guillermodotn/clean-print-cv"
 
+[clean-ualberta-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/clean-ualberta-thesis-0.1.0.tar.gz"
+hash = "sha256-RzlJ+nqJYjOaEEFCHnWBYcB80HeSDsEk/1o1IdbDgV8="
+typstDeps = []
+description = "Unofficial graduate theses at the University of Alberta"
+license = [
+    "MIT",
+]
+
 [clean-uoft-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/clean-uoft-thesis-0.1.1.tar.gz"
 hash = "sha256-huXwGuCGWGowQ0pu2T5vgKMLVMOmuylsuA0/LIxj+6w="
@@ -8648,6 +8950,16 @@ license = [
 ]
 homepage = "https://github.com/towoe/clearly-hm"
 
+[clickworthy-resume."1.1.0"]
+url = "https://packages.typst.org/preview/clickworthy-resume-1.1.0.tar.gz"
+hash = "sha256-nYPORTdGGAORQyRWaZ+H8Zr9MHQhHKFErvdVWxUXqNk="
+typstDeps = []
+description = "A simple, flexible, responsive, ATS-friendly, and click-worthy resume. Extra cover letter and extendable to a CV"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AbdullahHendy/clickworthy-resume"
+
 [clickworthy-resume."1.0.1"]
 url = "https://packages.typst.org/preview/clickworthy-resume-1.0.1.tar.gz"
 hash = "sha256-pTBkOTg2dpwyp19lP73AVasB2mQUhb8ZnBcbJHXDmgw="
@@ -9316,6 +9628,18 @@ license = [
 ]
 homepage = "https://github.com/daeh/cogsci-typst-template"
 
+[colophon."0.1.0"]
+url = "https://packages.typst.org/preview/colophon-0.1.0.tar.gz"
+hash = "sha256-sPQFLUEo15BOjS2NfqieKZKutCv32i5zC653TVI/heU="
+typstDeps = [
+    "contexture_0_1_0",
+]
+description = "A companion audit PDF (word counts, reading time, figure/table inventory) built from the actually-composed manuscript, not its source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-colophon"
+
 [color-my-agda."0.2.0"]
 url = "https://packages.typst.org/preview/color-my-agda-0.2.0.tar.gz"
 hash = "sha256-us6P+WWFuhLN4kAMMVHfsjkXN+NAQ28DwkKdBDH/ez0="
@@ -9607,6 +9931,24 @@ license = [
 ]
 homepage = "https://gitlab.com/giacomogallina/commute"
 
+[comozeidex."0.2.0"]
+url = "https://packages.typst.org/preview/comozeidex-0.2.0.tar.gz"
+hash = "sha256-m15IGCiMNYh378jk3s5cYMo9JVNyQuybraRp4FI067U="
+typstDeps = []
+description = "Styled headings and helpers for building a hierarchical index or binder — areas, categories, IDs, and notes. "
+license = [
+    "MIT",
+]
+
+[comozeidex."0.1.0"]
+url = "https://packages.typst.org/preview/comozeidex-0.1.0.tar.gz"
+hash = "sha256-pqigOje6191WwNCBlTkTlJz4Narl1nnvXbcZ7A6d4vE="
+typstDeps = []
+description = "Styled headings and helpers for building a hierarchical index or binder — areas, categories, IDs, and notes"
+license = [
+    "MIT",
+]
+
 [complete-unsaac."0.2.3"]
 url = "https://packages.typst.org/preview/complete-unsaac-0.2.3.tar.gz"
 hash = "sha256-pCWDgXlFu//d3cRN8EGKVTLotqH/o6JmWRBN45y04uQ="
@@ -9776,6 +10118,16 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.3.9"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.9.tar.gz"
+hash = "sha256-vD0H1tQJm6eS/8QMeE4grJCg82+rhr9jGI6HOD6Jy3Q="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conic-toan."0.3.8"]
 url = "https://packages.typst.org/preview/conic-toan-0.3.8.tar.gz"
 hash = "sha256-JCZ0rql/RPxUkj82XRyUQlyDwCTgDKlMVhudL48IHEA="
@@ -9900,6 +10252,16 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/typst-consketcher"
 
+[contexture."0.1.0"]
+url = "https://packages.typst.org/preview/contexture-0.1.0.tar.gz"
+hash = "sha256-4VVnLAYKYlR0T7Kuw2FfEl3EEKzV3e3jrE/NWWzf2uM="
+typstDeps = []
+description = "Low-level backend for producing several cross-referencing documents (a source document plus authored or generated companions — a glossary, an index, a list of figures, a manuscript's satellites) from one bundle compile"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-contexture"
+
 [coordy."0.1.0"]
 url = "https://packages.typst.org/preview/coordy-0.1.0.tar.gz"
 hash = "sha256-t0IDYptiuwA9SjvsOTJ//qIvC+rPZ5RbnLWWgg385+Y="
@@ -10054,6 +10416,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-crudo"
 
+[ctheorems."2.0.0"]
+url = "https://packages.typst.org/preview/ctheorems-2.0.0.tar.gz"
+hash = "sha256-yOY2CbL4n1EHCW7mxAq7Xl8TKBYYN14FwWFlw3FYfDg="
+typstDeps = []
+description = "Numbered theorem environments and proofs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sahasatvik/typst-theorems"
+
 [ctheorems."1.1.3"]
 url = "https://packages.typst.org/preview/ctheorems-1.1.3.tar.gz"
 hash = "sha256-34ri4aotL6PUrtAXaPhMb3arOGVq76hijHfJMgOyeY8="
@@ -10638,6 +11010,16 @@ license = [
     "MIT",
 ]
 
+[cyber-cv-letter."0.1.0"]
+url = "https://packages.typst.org/preview/cyber-cv-letter-0.1.0.tar.gz"
+hash = "sha256-JQwQovfsbHvpFN5OHYCghivJhs77qW3hYAMTOB2IlDQ="
+typstDeps = []
+description = "Cyber/terminal-themed professional CV and cover-letter"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gw0/cyber-cv-letter"
+
 [cyberschool-errorteaplate."0.1.12"]
 url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.12.tar.gz"
 hash = "sha256-w2wTPyhs9NmvF7t/uNDr/rmbXLacThyB5cXBwBw1KB0="
@@ -11514,6 +11896,16 @@ license = [
     "MIT-0",
 ]
 
+[dgs."0.0.2"]
+url = "https://packages.typst.org/preview/dgs-0.0.2.tar.gz"
+hash = "sha256-jTLJWYO133yMNa11ct8RJdoEeCI+oQvz3j4dMgTS11I="
+typstDeps = []
+description = "Dynamic Geometry Software — plot shapes, equations, and geometric constructions with a GeoGebra-like coordinate system"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Xyndra/typst_dgs"
+
 [dgs."0.0.1"]
 url = "https://packages.typst.org/preview/dgs-0.0.1.tar.gz"
 hash = "sha256-EZ2SQBjPfYU9BslphtzqW4KdhD2voWI6QmSQXlBhIvQ="
@@ -12143,6 +12535,18 @@ license = [
     "MIT",
 ]
 
+[dol-theme."0.1.0"]
+url = "https://packages.typst.org/preview/dol-theme-0.1.0.tar.gz"
+hash = "sha256-AkB+Bb+LLIOyj4KSun0V/HBTA58QRZ3cG5YoLAeUfWc="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "Template for problem sets for the German Linguistics Olympiad (DOL). / Vorlage für Klausuraufgaben der Deutschen Linguistikolympiade (DOL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ikaluk/dol-theme"
+
 [dorodango."0.3.0"]
 url = "https://packages.typst.org/preview/dorodango-0.3.0.tar.gz"
 hash = "sha256-twq4frs5pYo7eVzb5akc2nXlIR+RqjPNxSofoYWtvTU="
@@ -12425,6 +12829,18 @@ license = [
 ]
 homepage = "https://github.com/kn0kh/easy-abi-ausarbeitung"
 
+[easy-hgb-thesis."0.2.2"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.2.tar.gz"
+hash = "sha256-B+2WG6Rw9ZNy+HvWPh5ludYhvtS+XNYHTvYEzcOdRFs="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
 [easy-hgb-thesis."0.2.1"]
 url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.1.tar.gz"
 hash = "sha256-aBfZSoLxTJ3A8LaDOzNWhSdkVggEKBfIXKIluPZVhqQ="
@@ -13041,6 +13457,16 @@ license = [
 ]
 homepage = "https://github.com/G0STG0D/typst-packages"
 
+[electrocentrale."0.1.0"]
+url = "https://packages.typst.org/preview/electrocentrale-0.1.0.tar.gz"
+hash = "sha256-eVRkQAHZlO06m7brbTXC0WVFPWuf48IEJfx4VPVaNC0="
+typstDeps = []
+description = "Templates for ECE (École Centrale d'Électronique, a French engineering school) lab and project reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ece-elec/Electrocentrale"
+
 [elegant-culsc-record."0.11.0"]
 url = "https://packages.typst.org/preview/elegant-culsc-record-0.11.0.tar.gz"
 hash = "sha256-UVpD5wIMeVLkHIOWLgVAiFSQ86en+Zd69UGmEcOz3XM="
@@ -14057,6 +14483,19 @@ license = [
     "Unlicense",
 ]
 
+[examy."0.3.0"]
+url = "https://packages.typst.org/preview/examy-0.3.0.tar.gz"
+hash = "sha256-jy8RhOK84d7UBru+jyKPBFEDFxpduSh8ALDdwxlEXhI="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Template for writing exams, quizzes, and homework with automatic numbering, points, and cross-references"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/siefkenj/typst-examy"
+
 [examy."0.2.0"]
 url = "https://packages.typst.org/preview/examy-0.2.0.tar.gz"
 hash = "sha256-qk9mXxV63bgDl0nHTjTevpKfPCXD6vzyZL9pWhK6gtc="
@@ -14080,6 +14519,19 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/exemel"
 
+[exercise-bank."0.6.5"]
+url = "https://packages.typst.org/preview/exercise-bank-0.6.5.tar.gz"
+hash = "sha256-htkdFY6ofP8LoAGdKJCgH4T3G6+7Jzlj0+3qWTal3E0="
+typstDeps = [
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.6.4"]
 url = "https://packages.typst.org/preview/exercise-bank-0.6.4.tar.gz"
 hash = "sha256-WqXMWHa+EcFMWvBcTRna2DwUofp5oJFzbkmYn1J0p5Y="
@@ -14235,6 +14687,17 @@ license = [
 ]
 homepage = "https://github.com/mkorje/typst-exercism"
 
+[exiftract."0.1.0"]
+url = "https://packages.typst.org/preview/exiftract-0.1.0.tar.gz"
+hash = "sha256-EFZ4JgABsgqNNk+v1wmXKtRGcE9z89QIDA6YFMHAIxw="
+typstDeps = []
+description = "Read Exif metadata from images"
+license = [
+    "MIT",
+    "BSD-2-Clause",
+]
+homepage = "https://github.com/Uspfe/typst-exiftract"
+
 [exm."0.1.0"]
 url = "https://packages.typst.org/preview/exm-0.1.0.tar.gz"
 hash = "sha256-5mWv8Zj3+TAO4wop3DnrTBSFBxNfQIJMGg2QhyoC5PU="
@@ -14663,6 +15126,17 @@ license = [
 ]
 homepage = "https://github.com/sjames/diagramgrid"
 
+[faithful-acmart."0.2.0"]
+url = "https://packages.typst.org/preview/faithful-acmart-0.2.0.tar.gz"
+hash = "sha256-ZhaVDjP7LJTq94py/5Gavg1qpdKJI/n8lIxuQDl2ZG4="
+typstDeps = []
+description = "Every ACM paper format, matching LaTeX acmart"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/fzaiser/faithful-acmart"
+
 [faithful-acmart."0.1.0"]
 url = "https://packages.typst.org/preview/faithful-acmart-0.1.0.tar.gz"
 hash = "sha256-BKPoDzSkG54Qq7k3cZxdcwVNVWu6pC6IUsUS5zBnqM0="
@@ -14760,6 +15234,16 @@ license = [
 ]
 homepage = "https://github.com/austinyu/fantastic-cv"
 
+[fast-layout."0.1.0"]
+url = "https://packages.typst.org/preview/fast-layout-0.1.0.tar.gz"
+hash = "sha256-L9FgtO7uuiRjRyfLchPwx3GBwNc4uv+qzslbuWwlkrY="
+typstDeps = []
+description = "Compute fast layouts for graph plots"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/fast-layout"
+
 [fauve-cdb."0.1.0"]
 url = "https://packages.typst.org/preview/fauve-cdb-0.1.0.tar.gz"
 hash = "sha256-vc61E1kMUSVpgpQDX3lfUnpFpjenTLVeWa5WuK6TEsA="
@@ -15888,6 +16372,16 @@ license = [
     "MIT",
 ]
 
+[fom-thesis-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/fom-thesis-unofficial-0.1.0.tar.gz"
+hash = "sha256-9/9StbJQG9bkZ9LZVSYFKkHR66l5FtdZRL/hHzi5a3A="
+typstDeps = []
+description = "Unofficial thesis or academic paper template for FOM Hochschule für Oekonomie & Management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/FinnRiedel/fom-thesis-unofficial"
+
 [fontawesome."0.6.2"]
 url = "https://packages.typst.org/preview/fontawesome-0.6.2.tar.gz"
 hash = "sha256-vvvHWfXoeQhk1ceKv/IDZAtqgrfXFLKPRnXznYtG8mM="
@@ -16462,6 +16956,16 @@ license = [
 ]
 homepage = "https://github.com/cetkovicaleksa/ftn77-thesis"
 
+[fubell."0.2.0"]
+url = "https://packages.typst.org/preview/fubell-0.2.0.tar.gz"
+hash = "sha256-BbMbetDQlpalUZ/FrGZf2yVz08KKoSc+uKrk/VWlmsE="
+typstDeps = []
+description = "Thesis template for National Taiwan University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/confusedkernel/fubell"
+
 [fubell."0.1.0"]
 url = "https://packages.typst.org/preview/fubell-0.1.0.tar.gz"
 hash = "sha256-p0vrrFse8F/swSET+0pA3if2L18ndoX6M9lmfqOni9c="
@@ -17399,6 +17903,22 @@ license = [
 ]
 homepage = "https://github.com/xingjian-zhang/gh-minimal-slides"
 
+[gibz-script."0.2.0"]
+url = "https://packages.typst.org/preview/gibz-script-0.2.0.tar.gz"
+hash = "sha256-Z1Olis6kFTCAy4AF8uWUZxZ3cbUOpO9LZ1U3YIxHrU0="
+typstDeps = [
+    "ccicons_1_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "hydra_0_6_3",
+    "octique_0_1_1",
+]
+description = "Template and components (tasks, hints, supplementary, code box) with DE/EN i18n and a clean flat API to be used at GIBZ for creating teaching materials"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/GIBZ/public/typst-template"
+
 [gibz-script."0.1.0"]
 url = "https://packages.typst.org/preview/gibz-script-0.1.0.tar.gz"
 hash = "sha256-EeO7J3h6bv3HWPRPIZ6cC5dIIAq0HCHqIqP+FXkjUcA="
@@ -21814,6 +22334,20 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.5.0"]
+url = "https://packages.typst.org/preview/invoice-pro-0.5.0.tar.gz"
+hash = "sha256-yCWN862DsD2N4SIGr+o2lC2x850P1i+GtrYNsfdJ/vA="
+typstDeps = [
+    "letter-pro_3_0_0",
+    "loom_0_1_1",
+    "sepay_0_1_1",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations, EPC-QR-Code (GiroCode), and ZUGFeRD e-invoicing support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
 [invoice-pro."0.4.2"]
 url = "https://packages.typst.org/preview/invoice-pro-0.4.2.tar.gz"
 hash = "sha256-KmGM6mtyFSY3Gc5v51rbmg/gZWxfOSBp8FGE0ADcur8="
@@ -22778,6 +23312,16 @@ license = [
 ]
 homepage = "https://github.com/tianyi-smile/itemize"
 
+[itemplate."0.1.5"]
+url = "https://packages.typst.org/preview/itemplate-0.1.5.tar.gz"
+hash = "sha256-vOwtu3QIdSvFi8m0R6yvmQ93TGtzkFfJ/Nqidy/X6O8="
+typstDeps = []
+description = "A html template developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/iTemplate"
+
 [itemplate."0.1.0"]
 url = "https://packages.typst.org/preview/itemplate-0.1.0.tar.gz"
 hash = "sha256-Ff/8eqjO6JGvwGCxFeqCB38ZSUaxVhQ3iPJdnEWyvrQ="
@@ -23149,6 +23693,19 @@ license = [
 ]
 homepage = "https://github.com/Void-Skeleton/jiexi"
 
+[jilid."0.1.0"]
+url = "https://packages.typst.org/preview/jilid-0.1.0.tar.gz"
+hash = "sha256-Azx5xwjcKzG4Ea7CvO8wtgGiUqE79xLI/tj4ASeCbWU="
+typstDeps = [
+    "zebraw_0_6_3",
+]
+description = "Report, proposal, and thesis template for Indonesian universities"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/shuretokki/jilid"
+
 [jlyfish."0.1.0"]
 url = "https://packages.typst.org/preview/jlyfish-0.1.0.tar.gz"
 hash = "sha256-h7WTNYT4tPbAEF7B50fUP7oHVnNIDJxedS3CMZxcbQ4="
@@ -23235,6 +23792,16 @@ license = [
 ]
 homepage = "https://github.com/polylux-typ/jotter"
 
+[js."0.1.4"]
+url = "https://packages.typst.org/preview/js-0.1.4.tar.gz"
+hash = "sha256-M5aZ1eRWLhof4E3Wwdgl26VwgGBfO1dnOIlYK+R0Aig="
+typstDeps = []
+description = "template based on LaTeX jsarticle/jsbook document classes"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/okumuralab/typst-js"
+
 [js."0.1.3"]
 url = "https://packages.typst.org/preview/js-0.1.3.tar.gz"
 hash = "sha256-yf7bg3vx2h8KY/VSqL6lJhbiN0Vk0s/BHt7OIpIAUMw="
@@ -23554,6 +24121,16 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/kalt"
 
+[kamk-thesis."0.0.1"]
+url = "https://packages.typst.org/preview/kamk-thesis-0.0.1.tar.gz"
+hash = "sha256-/eJkgrN+V/UcJqHRgOC8+z9BYpYHkahdEG2x//c4Zyk="
+typstDeps = []
+description = "Thesis for Kajaani University of Applied Sciences (KAMK"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sourander/kamk-thesis-typst"
+
 [kangaroo."0.1.0"]
 url = "https://packages.typst.org/preview/kangaroo-0.1.0.tar.gz"
 hash = "sha256-uC/dnk5mMf59ZvnUQmd8w5Q27NxTl8QnRJWHwGe9p3g="
@@ -24263,6 +24840,20 @@ license = [
     "MIT",
 ]
 
+[lambda-notes."0.1.0"]
+url = "https://packages.typst.org/preview/lambda-notes-0.1.0.tar.gz"
+hash = "sha256-l1XfczX5GgOCNd2lFnIuvPSg5a9v7EGswLHEFs+C6sY="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+]
+description = "Clean template for university computer science notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cecco25/lambda-notes"
+
 [lambdabe."0.1.0"]
 url = "https://packages.typst.org/preview/lambdabe-0.1.0.tar.gz"
 hash = "sha256-NHOGtNhMm144z9GZap1bUJfRZIm9Yo1WteoxsuEajPE="
@@ -24527,6 +25118,18 @@ license = [
 ]
 homepage = "https://github.com/jorgexbeta/latexlike-report.git"
 
+[latexy-book."0.0.1"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.1.tar.gz"
+hash = "sha256-BmDzuxryIFVOc4UweLOWuIo7jGEz2mPVxAyGX2TwYQ8="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
 [lavandula."0.1.1"]
 url = "https://packages.typst.org/preview/lavandula-0.1.1.tar.gz"
 hash = "sha256-AgN8aUYZNgReiUX1XJMrzzWGsSoE7wMMnJdDlZVBUS4="
@@ -24561,6 +25164,16 @@ license = [
 ]
 homepage = "https://github.com/davystrong/layout-ltd"
 
+[ledger-rail."0.1.0"]
+url = "https://packages.typst.org/preview/ledger-rail-0.1.0.tar.gz"
+hash = "sha256-clJmh5bKz15OeTbbunfYaXOLAThGd7tGMO7DPbA9Or4="
+typstDeps = []
+description = "Invoice with a navy side rail and brass accents"
+license = [
+    "MIT",
+    "MIT-0",
+]
+
 [leetcode-livebook."0.1.1"]
 url = "https://packages.typst.org/preview/leetcode-livebook-0.1.1.tar.gz"
 hash = "sha256-2uOCHdsUGj52dXTvWhWxQYAbTXtvzvTvtl3R8Y7JYpU="
@@ -25313,6 +25926,20 @@ license = [
     "MIT",
 ]
 
+[longops."0.2.0"]
+url = "https://packages.typst.org/preview/longops-0.2.0.tar.gz"
+hash = "sha256-AWVcdjJ1qfLmwRiWzU/Y0fjkArr1VkX12aSO+lIgXgU="
+typstDeps = [
+    "codly_1_3_0",
+    "tidy_0_4_3",
+    "zero_0_7_0",
+]
+description = "Long operations and detailed calculations.                        Opérations posées et calculs détaillés"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/longops"
+
 [longops."0.1.1"]
 url = "https://packages.typst.org/preview/longops-0.1.1.tar.gz"
 hash = "sha256-sMJIwvbufkQ/sQsYBlp/c6Hfx1W2Hf9Ves3STdTAeJA="
@@ -28795,6 +29422,18 @@ license = [
 ]
 homepage = "https://github.com/typst-g7-32/modern-g7-32"
 
+[modern-hfut-report."0.1.1"]
+url = "https://packages.typst.org/preview/modern-hfut-report-0.1.1.tar.gz"
+hash = "sha256-2uatQpEyILvdXIswhiWRB++AyOW6tlKXT3Z67EAUrzs="
+typstDeps = [
+    "zh-format_0_1_1",
+]
+description = "合肥工业大学课程现代设计报告模板。Modern report template for HFUT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KercyDing/modern-hfut-report"
+
 [modern-hfut-report."0.1.0"]
 url = "https://packages.typst.org/preview/modern-hfut-report-0.1.0.tar.gz"
 hash = "sha256-N+hNyWfSzxYDFUaB4qPiZUsoO6nt3YtS62slggHJnLU="
@@ -29607,6 +30246,25 @@ license = [
 ]
 homepage = "https://github.com/SergeyGorchakov/russian-phd-thesis-template-typst"
 
+[modern-scut-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-scut-thesis-0.1.1.tar.gz"
+hash = "sha256-LjatVvfMMEPbctiC8vmLk1CvuXqu3+DQAE7QO0bkNmM="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cuti_0_4_0",
+    "great-theorems_0_1_2",
+    "headcount_0_1_1",
+    "i-figured_0_2_4",
+    "mitex_0_2_7",
+    "tablex_0_0_9",
+    "zebraw_0_6_3",
+]
+description = "Master's and doctoral thesis at the South China University of Technology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/snow-trap/modern-scut-thesis"
+
 [modern-scut-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-scut-thesis-0.1.0.tar.gz"
 hash = "sha256-I6dTl1WjGZuj06h3c1HcRnKBcViRnQHWbA7EIWeIMEM="
@@ -30233,6 +30891,21 @@ license = [
 ]
 homepage = "https://github.com/sysu/modern-sysu-touying"
 
+[modern-szu-slides."0.1.0"]
+url = "https://packages.typst.org/preview/modern-szu-slides-0.1.0.tar.gz"
+hash = "sha256-o32v3Y2rL+lOIYgqClYel9YwLoqIXUozVVUtnkjrivI="
+typstDeps = [
+    "cuti_0_4_0",
+    "numbly_0_1_0",
+    "theorion_0_6_0",
+    "touying_0_7_4",
+]
+description = "Shenzhen University presentation slides powered by Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Degurechaff57/szu-typst-slides"
+
 [modern-szu-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-szu-thesis-0.4.0.tar.gz"
 hash = "sha256-Tz3zDaCYNfLGuzSSdTnrkV+pX/uo/MPGSGwfFiPlKEg="
@@ -30838,6 +31511,16 @@ license = [
 ]
 homepage = "https://github.com/Timmycheng/wku-thesis"
 
+[modern-xdu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-xdu-thesis-0.1.0.tar.gz"
+hash = "sha256-U+T2sfqTerGiBh2+wPJ+c/570KteNqIJSw3kcVFyXOg="
+typstDeps = []
+description = "A thesis template for academic and professional master's theses and undergraduate theses at Xidian University. 西安电子科技大学硕士学术/专业学位论文与本科毕业设计论文模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CoderJackZhu/modern-xdu-thesis"
+
 [modern-xmu-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/modern-xmu-thesis-0.2.2.tar.gz"
 hash = "sha256-N1nubaBafT8DJObv8XBOpv5dAqI5Chco9EebruAnbIk="
@@ -31340,6 +32023,21 @@ license = [
 ]
 homepage = "https://github.com/Universitaet-Bremen/typst-template-slides"
 
+[molchemist."0.1.6"]
+url = "https://packages.typst.org/preview/molchemist-0.1.6.tar.gz"
+hash = "sha256-whc/D5c+ukyaJ8xiQA7xwjvTCoKm9To1M0yZ3eA8nZ8="
+typstDeps = [
+    "alchemist_0_2_0",
+]
+description = "Render chemical structures from Molfile, SDF, and SMILES data"
+license = [
+    "MIT",
+    "BSD-3-Clause",
+    "Apache-2.0",
+    "LLVM-exception",
+]
+homepage = "https://github.com/rice8y/molchemist"
+
 [molchemist."0.1.5"]
 url = "https://packages.typst.org/preview/molchemist-0.1.5.tar.gz"
 hash = "sha256-B2mZ12myWfXec14EYYmH10kS48uIYdU8h8svE/VQkPo="
@@ -31507,6 +32205,16 @@ license = [
 ]
 homepage = "https://github.com/TPPPP72/monet-touying-cdu"
 
+[monofolio."0.1.1"]
+url = "https://packages.typst.org/preview/monofolio-0.1.1.tar.gz"
+hash = "sha256-ry73TFgGVgNCLXKKbTo0Q09+IauqD504xjGrQd8u/ig="
+typstDeps = []
+description = "A modular, data-driven, minimal resume framework designed to make customization simple"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/harshkaso/monofolio"
+
 [monofolio."0.1.0"]
 url = "https://packages.typst.org/preview/monofolio-0.1.0.tar.gz"
 hash = "sha256-hDSYfiyZ8dwu5Sm06EFdhe151qon5Z4F/oLm9Lehl/E="
@@ -31541,6 +32249,16 @@ license = [
 ]
 homepage = "https://github.com/vincentarelbundock/mosaic"
 
+[mousse-notes."2.0.1"]
+url = "https://packages.typst.org/preview/mousse-notes-2.0.1.tar.gz"
+hash = "sha256-mDuGfQefBLg81PvfQb2idKkh2ojG4U949HWbS67omVc="
+typstDeps = []
+description = "Elegant lecture notes inspired by old math books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dogeystamp/mousse-notes"
+
 [mousse-notes."2.0.0"]
 url = "https://packages.typst.org/preview/mousse-notes-2.0.0.tar.gz"
 hash = "sha256-6s44TA5i3jSAG178WRkGMunnNEF/1DXvazdBdWzTKLo="
@@ -31571,6 +32289,23 @@ license = [
 ]
 homepage = "https://github.com/dogeystamp/mousse-notes"
 
+[moustaches."0.1.2"]
+url = "https://packages.typst.org/preview/moustaches-0.1.2.tar.gz"
+hash = "sha256-WvNghzAeM5W5fxcK8A0IfWSCzmm/DRn6fs0egnAlPz8="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "Statistiques françaises (tableaux et diagrammes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/moustaches"
+
 [moustaches."0.1.1"]
 url = "https://packages.typst.org/preview/moustaches-0.1.1.tar.gz"
 hash = "sha256-fIv80ATqCLbmtaCPXqFeyoPiUqxgSHOO1D5DX//w0j4="
@@ -31875,6 +32610,25 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/natrix"
 
+[navigator."0.1.8"]
+url = "https://packages.typst.org/preview/navigator-0.1.8.tar.gz"
+hash = "sha256-Qmh4kAH7yGkqkxb+nJVGkJVgRWfrwy6tRVo5WGIHd9k="
+typstDeps = [
+    "diatypst_0_9_3",
+    "mosaic_0_0_1",
+    "polylux_0_4_0",
+    "presentate_0_2_6",
+    "slydekit_0_4_1",
+    "touying_0_7_4",
+    "typslides_1_3_4",
+    "typstage_0_1_1",
+]
+description = "Navigation tools for presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-navigator"
+
 [navigator."0.1.7"]
 url = "https://packages.typst.org/preview/navigator-0.1.7.tar.gz"
 hash = "sha256-2Wv1MMcefPTOoxjRZZsyLx5NSFzP24iY45hoRZQIoPY="
@@ -32505,6 +33259,24 @@ license = [
 ]
 homepage = "https://github.com/eiglss/nomos"
 
+[non-boring-notes."0.1.1"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.1.1.tar.gz"
+hash = "sha256-/7W/fV8C5L8LErQ+9Zpqm3ZYSME60jZ428AAHBewNKo="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_1_1_3",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+    "unify_0_8_1",
+]
+description = "Modular and colorful papers, reports, and notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aruzdh/non-boring-notes"
+
 [non-boring-notes."0.1.0"]
 url = "https://packages.typst.org/preview/non-boring-notes-0.1.0.tar.gz"
 hash = "sha256-jaJFLzky/YUkj6WLSugs3Qxj9WEkFLE9j4z0Ielkngo="
@@ -32961,6 +33733,18 @@ license = [
 ]
 homepage = "https://github.com/8LWXpg/ntust-thesis-unofficial-typst"
 
+[nulite."0.2.0"]
+url = "https://packages.typst.org/preview/nulite-0.2.0.tar.gz"
+hash = "sha256-ZsucKGblWUptjNsU5QGwfA6M1Ze+JDN79HwW5Ecw3nA="
+typstDeps = [
+    "ctxjs_0_5_0",
+]
+description = "Generate charts with vegalite"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/j-mueller/typst-vegalite"
+
 [nulite."0.1.0"]
 url = "https://packages.typst.org/preview/nulite-0.1.0.tar.gz"
 hash = "sha256-K67G/vo5Fbm43MDi0TxNIhhktSTzjayEeyrbcejND84="
@@ -34135,6 +34919,18 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/paiagram"
 
+[palimpsest."0.1.0"]
+url = "https://packages.typst.org/preview/palimpsest-0.1.0.tar.gz"
+hash = "sha256-Ii/FqMG/8lGFXlRKlmizUkezKazXC/Xz6LmYjbGMZIY="
+typstDeps = [
+    "contexture_0_1_0",
+]
+description = "Manuscript revision and reviewer response letters, generated from a single annotated source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-palimpsest"
+
 [palimset."0.1.0"]
 url = "https://packages.typst.org/preview/palimset-0.1.0.tar.gz"
 hash = "sha256-hcJ3iawyuxmZz9wouPm8h3HxHOu9vIq2htgcj5fEqhM="
@@ -34327,6 +35123,18 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[pariman."0.2.3"]
+url = "https://packages.typst.org/preview/pariman-0.2.3.tar.gz"
+hash = "sha256-2+vRQTIyZasUYc7T1vhfL2IsjsMCLLa9BiuwgUquBig="
+typstDeps = [
+    "zero_0_7_1",
+]
+description = "Engineering Calculations with Units"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/pariman"
+
 [pariman."0.2.2"]
 url = "https://packages.typst.org/preview/pariman-0.2.2.tar.gz"
 hash = "sha256-DrJW3PVQcFt1m8g2JpkuS6Brh8AZBNL4Z/UVhqePpRE="
@@ -35182,6 +35990,55 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[pg-thesis-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/pg-thesis-unofficial-0.1.0.tar.gz"
+hash = "sha256-Vsw3qyHRJvSoS3thkfMy1j/R6VQuGn7ScEkvh9QpfMc="
+typstDeps = []
+description = "A thesis paper at Gdańsk University of Technology (Politechnika Gdańska"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jan-Kulpas/pg-thesis-unofficial"
+
+[phonokit."0.5.18"]
+url = "https://packages.typst.org/preview/phonokit-0.5.18.tar.gz"
+hash = "sha256-pjc8JxgNAA+9fsWAIERgW+gh8P3QsStYBHAb0AOH/dQ="
+typstDeps = [
+    "cetz_0_5_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.17"]
+url = "https://packages.typst.org/preview/phonokit-0.5.17.tar.gz"
+hash = "sha256-8KgxaJpFcnuT91iZx/ZI6/dgdxZv47++kD2aMIjVmIo="
+typstDeps = [
+    "cetz_0_5_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.16"]
+url = "https://packages.typst.org/preview/phonokit-0.5.16.tar.gz"
+hash = "sha256-HxUCd4Qb29qCkiE7CGAG6Oqwokh22jby3/9YMTMq23g="
+typstDeps = [
+    "cetz_0_5_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.5.15"]
 url = "https://packages.typst.org/preview/phonokit-0.5.15.tar.gz"
 hash = "sha256-/+hUed5Av1u42slwgQHkEqsvP1KyQzrywo7kssrPUUU="
@@ -36896,6 +37753,18 @@ license = [
     "MIT",
 ]
 
+[profmaquette-minimal."0.1.0"]
+url = "https://packages.typst.org/preview/profmaquette-minimal-0.1.0.tar.gz"
+hash = "sha256-tPAaf/cK8DsfRLpvBAk43Jj8+cKo1ADwJleVuwprcgs="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "Build exercise sheets with selectable solutions"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/amjmeyer/profmaquette-minimal"
+
 [project-isi-zac."0.1.0"]
 url = "https://packages.typst.org/preview/project-isi-zac-0.1.0.tar.gz"
 hash = "sha256-aBndG/X2kGLDR3A48g4B3RGvSAvYbBzpx0XBwxdEZ28="
@@ -36982,6 +37851,22 @@ license = [
 ]
 homepage = "https://github.com/david-davies/typst-prooftree"
 
+[proteograph."0.2.5"]
+url = "https://packages.typst.org/preview/proteograph-0.2.5.tar.gz"
+hash = "sha256-29gF93iM+JVHRmwThJrBF2NcdJm1HvZJ+rZ+W8ThfA8="
+typstDeps = [
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "lilaq_0_6_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "A package to visualise proteomics data"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/PAPPSO/proteograph"
+
 [proteograph."0.2.4"]
 url = "https://packages.typst.org/preview/proteograph-0.2.4.tar.gz"
 hash = "sha256-m3vrkUGh6b87uTcOBS+wlizFv7AKzPxDcMQZ0+SFfSU="
@@ -37329,6 +38214,34 @@ license = [
 ]
 homepage = "https://github.com/nzy1997/qec-thrust"
 
+[qooklet."0.7.2"]
+url = "https://packages.typst.org/preview/qooklet-0.7.2.tar.gz"
+hash = "sha256-C7qVaIrwP8HxRwVfmXFKT9A3YujqLUwuqyly48inH+Q="
+typstDeps = [
+    "codly_1_3_0",
+    "hydra_0_6_3",
+    "theorion_0_6_0",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
+[qooklet."0.7.1"]
+url = "https://packages.typst.org/preview/qooklet-0.7.1.tar.gz"
+hash = "sha256-i3k7XCBOy6YkGmzLZERGVEQEq1TLnJU5AbcFKy6HqTc="
+typstDeps = [
+    "codly_1_3_0",
+    "hydra_0_6_3",
+    "theorion_0_6_0",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
 [qooklet."0.7.0"]
 url = "https://packages.typst.org/preview/qooklet-0.7.0.tar.gz"
 hash = "sha256-4dNZZbh2uyYC9WOdErv258Bcas8MQjhGq86coYQ5OoQ="
@@ -37542,6 +38455,37 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/qooklet.git"
 
+[qrypst."0.1.1"]
+url = "https://packages.typst.org/preview/qrypst-0.1.1.tar.gz"
+hash = "sha256-3TToGYNlrcX+LZ5QYvrD5ge2WprKwc4obpiz4uYGgF0="
+typstDeps = []
+description = "Draw QR codes with an exact printed module size"
+license = [
+    "Unlicense",
+    "MIT",
+]
+homepage = "https://github.com/kljensen/qrypst"
+
+[quadrille."0.1.0"]
+url = "https://packages.typst.org/preview/quadrille-0.1.0.tar.gz"
+hash = "sha256-zucIZcoq+E0tKoOLFbD7dEYhqTUk11EUcEv0Jp7m9xg="
+typstDeps = []
+description = "Plot functions, points and vectors on graph paper"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ngelkind/quadrille"
+
+[qualitree."0.1.0"]
+url = "https://packages.typst.org/preview/qualitree-0.1.0.tar.gz"
+hash = "sha256-JjlK5NvWK21u5FIFPzAWtDjpPs+Iy6DAVAmP8pd1Cjk="
+typstDeps = []
+description = "Draw and compare cascading Houses of Quality"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tychota/qfd-typst"
+
 [quan."0.2.2"]
 url = "https://packages.typst.org/preview/quan-0.2.2.tar.gz"
 hash = "sha256-RfqVdmzMxpzRpWZEt3+g49z6+SXZkgcw9+xPXcapZk8="
@@ -37582,6 +38526,20 @@ license = [
 ]
 homepage = "https://github.com/SchrodingerBlume/typst-quan"
 
+[quati-abnt."0.2.0"]
+url = "https://packages.typst.org/preview/quati-abnt-0.2.0.tar.gz"
+hash = "sha256-GUWMDhSqEf+fpLKLvQoDhMlCZ4aNBYTztAb/bfSFajA="
+typstDeps = [
+    "equate_0_3_3",
+    "glossarium_0_5_10",
+    "subpar_0_2_2",
+]
+description = "Documents according to the Associação Brasileira de Normas Técnicas (ABNT"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gabdumal/quati_abnt"
+
 [quati-abnt."0.1.0"]
 url = "https://packages.typst.org/preview/quati-abnt-0.1.0.tar.gz"
 hash = "sha256-lZzLq3x/swaKOtzt61He5zTwtRr34TbGNm0qeXk9kgA="
@@ -38066,6 +39024,16 @@ license = [
 ]
 homepage = "https://github.com/yusancky/railynx"
 
+[rasko-europass."1.0.0"]
+url = "https://packages.typst.org/preview/rasko-europass-1.0.0.tar.gz"
+hash = "sha256-V1xuONjjyIVWNzFSAtkgz4bI7gaFwL9YNqYxqkjksl4="
+typstDeps = []
+description = "Accessible, faithful Europass CV with CEFR language grid, PDF/UA-1 output and 24 EU languages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Raskolny/europass-cv"
+
 [ratchet."0.0.4"]
 url = "https://packages.typst.org/preview/ratchet-0.0.4.tar.gz"
 hash = "sha256-68bRAbr+4vKS12zVEfnXRMtTswhP2an+uAuDRX8Ql5A="
@@ -39134,6 +40102,16 @@ license = [
 ]
 homepage = "https://github.com/Andrew15-5/rubby"
 
+[rubrol-invoice."0.1.0"]
+url = "https://packages.typst.org/preview/rubrol-invoice-0.1.0.tar.gz"
+hash = "sha256-vQyxBYP5dJ21ITFpVlVDkGAb1NCuJZ0p2H2KjfUgqvE="
+typstDeps = []
+description = "Modern B2B invoice template engineered for European e-invoicing compliance (EN 16931, Factur-X, ZUGFeRD 2.2"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/maxcomperatore/rubrol"
+
 [rufish."0.1.0"]
 url = "https://packages.typst.org/preview/rufish-0.1.0.tar.gz"
 hash = "sha256-aWMNujilrySHfxwB6cSljcoIF3nHCusJn47wym93Gww="
@@ -39207,6 +40185,20 @@ license = [
 ]
 homepage = "https://gitlab.com/ashplasek/salsa-dip"
 
+[sang-math."1.0.6"]
+url = "https://packages.typst.org/preview/sang-math-1.0.6.tar.gz"
+hash = "sha256-PXpXNKByRFJEcEE/lduD3BCUZvzh9oXl/AgAda1+hVE="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_2",
+    "touying_0_7_4",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT và hình học CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
 [sang-math."1.0.5"]
 url = "https://packages.typst.org/preview/sang-math-1.0.5.tar.gz"
 hash = "sha256-qQi8vFaYxg8uGmXhY/m4KcRlcuL7ylpHU7tHGE7uZwQ="
@@ -39313,6 +40305,25 @@ license = [
 ]
 homepage = "https://github.com/sudanchapagain/sano-presentation-template"
 
+[sanor."0.3.0"]
+url = "https://packages.typst.org/preview/sanor-0.3.0.tar.gz"
+hash = "sha256-kZKwCJrzaITJ+9oD+shTRAaoj5nds2KLHAlPoUqink4="
+typstDeps = [
+    "cetz_0_5_0",
+    "cetz_0_5_2",
+    "chemformula_0_1_3",
+    "codly_1_3_0",
+    "oxifmt_1_0_0",
+    "rowmantic_0_5_0",
+    "tidy_0_4_3",
+    "zebraw_0_6_3",
+]
+description = "Precise animated presentation utility"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/sanor"
+
 [sanor."0.2.1"]
 url = "https://packages.typst.org/preview/sanor-0.2.1.tar.gz"
 hash = "sha256-cL8DhlZw7ZZgGF4ch0n7v6WUU13cN/ZQf6744vuQM+I="
@@ -39336,6 +40347,19 @@ license = [
 ]
 homepage = "https://github.com/pacaunt/sanor"
 
+[satz."0.1.1"]
+url = "https://packages.typst.org/preview/satz-0.1.1.tar.gz"
+hash = "sha256-tD1rObceo+L+aA9lghMCcMfHDkakFAaiUDuqTDN9mno="
+typstDeps = [
+    "cades_0_3_1",
+    "cheq_0_4_0",
+]
+description = "A unified document class for everyday documents — letters, invoices, reports, journals, and grant proposals. Inspired by KOMA-Script"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kylekahraman/satz"
+
 [scaffolder."0.2.1"]
 url = "https://packages.typst.org/preview/scaffolder-0.2.1.tar.gz"
 hash = "sha256-C1/wct+NAtulHWopZsztNcAUpX/0+opIknzehNLSKRs="
@@ -39431,6 +40455,26 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.23.1"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.23.1.tar.gz"
+hash = "sha256-bdDLrOa0fBQXzYDid/zP9xTiihquutL0V11rgkfLKNQ="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.23.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.23.0.tar.gz"
+hash = "sha256-sFCblNfR79Z2h11nYDczpeTkUy/6+VttyOPXHU1/GMc="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.22.0"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.22.0.tar.gz"
 hash = "sha256-I8n6Wc2u3Ij7Wud1nad7NgavICGatRG7wSGbsE5Vm1U="
@@ -39882,6 +40926,20 @@ license = [
 ]
 homepage = "https://www.github.com/carlxw/screenplay-scripted"
 
+[scribbling-hm."0.1.11"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.11.tar.gz"
+hash = "sha256-2UZ0/HOcK8ha0wAxPAjeuZJqH+lZocv68W0msz9Hstc="
+typstDeps = [
+    "datify_1_3_0",
+    "glossarium_0_5_10",
+    "zebraw_0_6_3",
+]
+description = "Unofficial thesis and report template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.10"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.10.tar.gz"
 hash = "sha256-6LqRFWQfec0/WpxCAeYICi+aGB+6ljQT6lvxrYfoWZs="
@@ -40053,6 +41111,21 @@ license = [
 ]
 homepage = "https://github.com/lentilus/typst-scribe"
 
+[scripst."1.1.3"]
+url = "https://packages.typst.org/preview/scripst-1.1.3.tar.gz"
+hash = "sha256-DLOA0E+ZRI53iafiRLhJBiWIARb753l+A2g8AZp8K88="
+typstDeps = [
+    "hydra_0_6_3",
+    "physica_0_9_8",
+    "ratchet_0_0_4",
+    "tablem_0_3_0",
+]
+description = "Scripst - A versatile scripting template for polished articles, reports, and books. 🚀"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/An-314/scripst"
+
 [scripst."1.1.2"]
 url = "https://packages.typst.org/preview/scripst-1.1.2.tar.gz"
 hash = "sha256-U/55C3aYfPbrnxNC3c4sYf2bk8jk8yFqaVXc7hZBc4U="
@@ -40329,6 +41402,19 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
 
+[sdust."0.1.0"]
+url = "https://packages.typst.org/preview/sdust-0.1.0.tar.gz"
+hash = "sha256-L32meDLfe349ixa/tCy/RSIoI1llW15iDdzEqslaBPw="
+typstDeps = [
+    "itemize_0_2_0",
+    "wordometer_0_1_5",
+]
+description = "SDU-branded document frontpages (thesis, report, exercise, assignment, project, exam) plus theorem-style cards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simo899t/sdust"
+
 [se-jyutcitzi."0.3.2"]
 url = "https://packages.typst.org/preview/se-jyutcitzi-0.3.2.tar.gz"
 hash = "sha256-9Wep28Eazp32ug4Y+WZiC/E6WcHZeDV4BlrgT7uwUEg="
@@ -40418,6 +41504,19 @@ license = [
 ]
 homepage = "https://github.com/MLNW/typst-packages"
 
+[sepia-memo."0.2.0"]
+url = "https://packages.typst.org/preview/sepia-memo-0.2.0.tar.gz"
+hash = "sha256-jjWsKTuqWO5GMHbh5vD2OprQdPlV+LjViY3QD2qygEw="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "Research memos with cream paper and classical typography"
+license = [
+    "CC-BY-SA-4.0",
+    "MIT-0",
+]
+homepage = "https://github.com/ChennoShen239/sepia-memo"
+
 [sertyp."0.1.5"]
 url = "https://packages.typst.org/preview/sertyp-0.1.5.tar.gz"
 hash = "sha256-cCXMbka+nxsYHECdazJdmjin9mskD0LFckgNL0nEsTs="
@@ -41093,6 +42192,17 @@ license = [
 ]
 homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
 
+[shuimu-touying-zen."0.1.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-zen-0.1.0.tar.gz"
+hash = "sha256-JxdWlGpCycgLGrfwl6RCRdYgWe06W14VxjRVFVv79LQ="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A Touying template for THU physics presentations"
+license = [
+    "MIT",
+]
+
 [shuosc-shu-bachelor-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-1.0.0.tar.gz"
 hash = "sha256-Vnbv/eJJrANE6A6phhaCqsn1uNN5hfrfJ/6mKvKWlB0="
@@ -42278,6 +43388,21 @@ license = [
 ]
 homepage = "https://github.com/Lukinhasram/slr8"
 
+[slydekit."0.5.0"]
+url = "https://packages.typst.org/preview/slydekit-0.5.0.tar.gz"
+hash = "sha256-VIfNaLwvXlA/i6jiYWmcDyvg+jREXmfAPUpu8nWKyD8="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "lilaq_0_6_0",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
 [slydekit."0.4.1"]
 url = "https://packages.typst.org/preview/slydekit-0.4.1.tar.gz"
 hash = "sha256-QczSyLrZqfk1/bfBzOU5vzdmc6FgnpntDj3MBiluX8s="
@@ -42410,6 +43535,19 @@ license = [
     "MIT",
 ]
 
+[smartaref."0.1.1"]
+url = "https://packages.typst.org/preview/smartaref-0.1.1.tar.gz"
+hash = "sha256-Kzl88M3eBtwpam/brXlHhscu7pvad7W19hH6Tn+CA48="
+typstDeps = [
+    "hallon_0_1_3",
+    "subpar_0_2_2",
+]
+description = "Smart handling of consecutive references (i.e. cleveref for Typst"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/smartaref-typ"
+
 [smartaref."0.1.0"]
 url = "https://packages.typst.org/preview/smartaref-0.1.0.tar.gz"
 hash = "sha256-sGf+wEKbA0jgsORdjYcBObyvObDQQU8+dQeNR5ScUZc="
@@ -44466,6 +45604,32 @@ license = [
 ]
 homepage = "https://codeberg.org/innocent_zero/typst-resume"
 
+[syddansk-lektion."0.1.0"]
+url = "https://packages.typst.org/preview/syddansk-lektion-0.1.0.tar.gz"
+hash = "sha256-RCPp71DQ9T8Qo+ijRIOzy/Zi0LHZv1fzpSlotCLCaz4="
+typstDeps = [
+    "touying_0_7_3",
+]
+description = "An unofficial Touying port of Southern Denmark University's slideshow template"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/foxy/syddansk-lektion"
+
+[symbolica."0.1.0"]
+url = "https://packages.typst.org/preview/symbolica-0.1.0.tar.gz"
+hash = "sha256-Uq7sGEpbHVdh3mZTY4fZ76/1XxdV7NPnuz0VS8mKK1M="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "parsely_0_1_1",
+]
+description = "Perform symbolic computations and numerical evaluations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/symbolica-dev/symbolica-typst-plugin"
+
 [symbolist."0.1.0"]
 url = "https://packages.typst.org/preview/symbolist-0.1.0.tar.gz"
 hash = "sha256-Mw70mjb7Rg4s5YYcAVMipHPEh6HiVn/OxwCCcgVaP74="
@@ -44496,6 +45660,16 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-symbolx"
 
+[synapse."0.1.1"]
+url = "https://packages.typst.org/preview/synapse-0.1.1.tar.gz"
+hash = "sha256-rsCdkTTLjjg6mOQx2NHDnszYr3zI2c+AG05vxyD/Rgk="
+typstDeps = []
+description = "Synapse is a package offering an easy way to have every reference of a concept linked to its introduction throughout a document. This is heavily inspired by the knowledge package for LaTeX, but with a more idiomatic API"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/synapse"
+
 [synapse."0.1.0"]
 url = "https://packages.typst.org/preview/synapse-0.1.0.tar.gz"
 hash = "sha256-4cGrN56M1i2JpeYMdqvb1pjZS5rMyRQFcm55IthhOAE="
@@ -44730,6 +45904,19 @@ license = [
 ]
 homepage = "https://github.com/typst-community/tabbyterms"
 
+[tableau-icons."0.347.0"]
+url = "https://packages.typst.org/preview/tableau-icons-0.347.0.tar.gz"
+hash = "sha256-qxqy5PsCLIDtXKIE7j7YiYYzo1EBLXfxiwpDb8/oFzg="
+typstDeps = [
+    "shadowed_0_4_0",
+    "tidy_0_4_3",
+]
+description = "A simple package for inserting Tabler.io Icons (v3.47.0"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/joelvonrotz/tableau-icons"
+
 [tableau-icons."0.344.0"]
 url = "https://packages.typst.org/preview/tableau-icons-0.344.0.tar.gz"
 hash = "sha256-PKwpmAd/H2eVcfnBTGE2UrftPwVeskienDNok021GoI="
@@ -45930,6 +47117,22 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-sew-lecture"
 
+[tgm-hit-thesis."0.5.0"]
+url = "https://packages.typst.org/preview/tgm-hit-thesis-0.5.0.tar.gz"
+hash = "sha256-Uc+cR8lgtyMWyHvyQq0etlsD8lauRc94ke7RvUoj918="
+typstDeps = [
+    "codly_1_3_0",
+    "datify_1_3_0",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+]
+description = "Diploma thesis template for students of the HIT department at TGM Wien"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TGM-HIT/typst-diploma-thesis"
+
 [tgm-hit-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/tgm-hit-thesis-0.4.0.tar.gz"
 hash = "sha256-1oDjbsmMnO2UI2H9XdHeeuIB0nYFDYdSG+ZkWNUoFRw="
@@ -46040,6 +47243,16 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-diploma-thesis"
 
+[thaibreak."0.1.0"]
+url = "https://packages.typst.org/preview/thaibreak-0.1.0.tar.gz"
+hash = "sha256-w5tBr2xY3AjjEtXNsY3Raz48fppbIXcsf7G7gKW5BDA="
+typstDeps = []
+description = "Natural Thai word segmentation and line breaking using dictionary trie"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/kamthorn/thai-break"
+
 [theofig."0.2.0"]
 url = "https://packages.typst.org/preview/theofig-0.2.0.tar.gz"
 hash = "sha256-Pv8ZdE6J7dGg+fhTticgMm5mimi9qWTtVad04Uz05rI="
@@ -46060,6 +47273,26 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoframe."0.4.1"]
+url = "https://packages.typst.org/preview/theoframe-0.4.1.tar.gz"
+hash = "sha256-1S05Ynkmrosb9zTtLlTvczMfTmtcjGa/l8RLjFJqP1M="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
+[theoframe."0.4.0"]
+url = "https://packages.typst.org/preview/theoframe-0.4.0.tar.gz"
+hash = "sha256-OdHsVmX21dD4N7p3HomgzOJwGBO/d745O3RidtXslbo="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/typst-theoframe"
+
 [theoframe."0.3.7"]
 url = "https://packages.typst.org/preview/theoframe-0.3.7.tar.gz"
 hash = "sha256-eVeUcv0f3zBXs17RIV2GSrAIGfIWCUkVvm7/v00+MGs="
@@ -47083,6 +48316,34 @@ license = [
     "MIT",
 ]
 
+[tlacuache-thesis-msc-pcm-unam."0.1.1"]
+url = "https://packages.typst.org/preview/tlacuache-thesis-msc-pcm-unam-0.1.1.tar.gz"
+hash = "sha256-t0ZS/+MDi+XMLa48m2DoZJSTNlJWPYUn4qi7mAIXhG0="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cetz_0_5_2",
+    "ctheorems_2_0_0",
+]
+description = "Template para escribir una tesis de maestria para el posgrado en Ciencias Matemáticas de la UNAM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rubal501/tlacuache-thesis-pcm-unam"
+
+[tlacuache-thesis-msc-pcm-unam."0.1.0"]
+url = "https://packages.typst.org/preview/tlacuache-thesis-msc-pcm-unam-0.1.0.tar.gz"
+hash = "sha256-cMLmiJOeL6HJSZOREmBoSxJv/Ii0Qp3T1jxX2cYdZaI="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cetz_0_5_2",
+    "ctheorems_1_1_3",
+]
+description = "Template for writing a master's thesis for the UNAM graduate program in Mathematical Sciences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rubal501/tlacuache-thesis-pcm-unam"
+
 [tntt."0.5.4"]
 url = "https://packages.typst.org/preview/tntt-0.5.4.tar.gz"
 hash = "sha256-R+i0AepK38auSOwy9LTWiXGs5WTwa6aQ3lajgOWyFus="
@@ -47468,6 +48729,23 @@ license = [
 ]
 homepage = "https://codeberg.org/a5s/toot"
 
+[touying."0.8.0"]
+url = "https://packages.typst.org/preview/touying-0.8.0.tar.gz"
+hash = "sha256-wZ6D8oJkXXDK39MInc2VNAiMf2nQxg7I6EinKxTyoaU="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "theorion_0_6_0",
+    "uniwarn_0_1_1",
+]
+description = "A powerful package for creating presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying."0.7.4"]
 url = "https://packages.typst.org/preview/touying-0.7.4.tar.gz"
 hash = "sha256-fp/EL3OKBPehbbwyXR8o1UladQk//g9M+loWcWBdEv4="
@@ -47822,6 +49100,18 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-aqua."0.8.0"]
+url = "https://packages.typst.org/preview/touying-aqua-0.8.0.tar.gz"
+hash = "sha256-vz5dVhedccoD0Ge4rkZpm9bQ3wdcAAdPDCiLsQYZJqk="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "A powerful package for creating presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying-aqua."0.7.4"]
 url = "https://packages.typst.org/preview/touying-aqua-0.7.4.tar.gz"
 hash = "sha256-c46eo5PjIqgq5T4WUD/B2Ihb+fFDBMeOQh1k30FOQCU="
@@ -48279,6 +49569,19 @@ license = [
 ]
 homepage = "https://github.com/klnsdr/touying-htwk-stripes"
 
+[touying-liu-nyckel."0.1.2"]
+url = "https://packages.typst.org/preview/touying-liu-nyckel-0.1.2.tar.gz"
+hash = "sha256-2uMEP8QudUFnEEj5JV0hzf1yt0fcGwqNKNUbzVZnz/I="
+typstDeps = [
+    "touying_0_7_4",
+    "touying-liu-nyckel_0_1_3",
+]
+description = "A Simple Touying Theme for LiU (Linköping University, Sweden) branded slides"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.liu.se/erifr93/touying-liu-nyckel"
+
 [touying-liu-nyckel."0.1.1"]
 url = "https://packages.typst.org/preview/touying-liu-nyckel-0.1.1.tar.gz"
 hash = "sha256-Uh3vwz9eFBgBv+kOwFk/EP6iHN43FNGx+ZF2jK0WEBo="
@@ -48603,6 +49906,21 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/touying-quick.git"
 
+[touying-simpl-cau."0.2.2"]
+url = "https://packages.typst.org/preview/touying-simpl-cau-0.2.2.tar.gz"
+hash = "sha256-9xAYi7thCNJaDyOnDBOjA62aD+qvYP1hi9HmID/0QQw="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "touying_0_8_0",
+]
+description = "Touying Slide Theme for China Agricultural University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maxchang3/touying-simpl-cau"
+
 [touying-simpl-cau."0.2.1"]
 url = "https://packages.typst.org/preview/touying-simpl-cau-0.2.1.tar.gz"
 hash = "sha256-rbdyZyCytIVQVEpqo+OGT9+qlsJqBrkgleV3NKd/P78="
@@ -48649,6 +49967,36 @@ license = [
 ]
 homepage = "https://github.com/maxchang3/touying-simpl-cau"
 
+[touying-simpl-cnu."0.0.2"]
+url = "https://packages.typst.org/preview/touying-simpl-cnu-0.0.2.tar.gz"
+hash = "sha256-n4gg3EmS39Qe2bauf7QowK5pEtTy9FnD6l2HclquCbg="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "touying_0_8_0",
+]
+description = "Touying Slide Theme for Capital Normal University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maxchang3/touying-simpl-cnu"
+
+[touying-simpl-cnu."0.0.1"]
+url = "https://packages.typst.org/preview/touying-simpl-cnu-0.0.1.tar.gz"
+hash = "sha256-Vbob8DSXllpmg0O48/sQU8RUEONk47r90FW/M2+5C/I="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "touying_0_7_4",
+]
+description = "Touying Slide Theme for Capital Normal University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maxchang3/touying-simpl-cnu"
+
 [touying-simpl-ecnu."0.0.1"]
 url = "https://packages.typst.org/preview/touying-simpl-ecnu-0.0.1.tar.gz"
 hash = "sha256-gO5LN0Rb0EYH7OCQdd7N6wjEUNoFbS377aITKzLSwSw="
@@ -48808,6 +50156,21 @@ license = [
 ]
 homepage = "https://github.com/thy0s/touying-simpres"
 
+[touying-ufac-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/touying-ufac-unofficial-0.1.0.tar.gz"
+hash = "sha256-xj2Cf2ZuUECWb5PXh9+0zYX3geHjt56xcm/vSLFQp7o="
+typstDeps = [
+    "codly_1_3_0",
+    "linguify_0_5_0",
+    "touying_0_7_4",
+]
+description = "Lecture slides for the Federal University of Acre (UFAC"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/lucaslrodri/touying-ufac-unofficial"
+
 [touying-unistra-pristine."1.4.3"]
 url = "https://packages.typst.org/preview/touying-unistra-pristine-1.4.3.tar.gz"
 hash = "sha256-tRM4pgUnz84szHvMfOMdoMxA/TjSgHIB9IYxbE1UjuI="
@@ -49185,6 +50548,16 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-tricorder"
 
+[triple-aaai."0.8.0"]
+url = "https://packages.typst.org/preview/triple-aaai-0.8.0.tar.gz"
+hash = "sha256-es/ZEcRT9XXi4xfkgQViUb5kojaeKlGVaJtp4uKdw4Q="
+typstDeps = []
+description = "AAAI-style paper template for the AAAI Conference on Artificial Intelligence,\nincluding main and auxiliary tracks and workshops"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daskol/typst-templates"
+
 [trivial."0.1.0"]
 url = "https://packages.typst.org/preview/trivial-0.1.0.tar.gz"
 hash = "sha256-uCNl4PvQOTSsC63baZIGv++w60OIh2reOS1bhUOxB/w="
@@ -49456,6 +50829,18 @@ license = [
 ]
 homepage = "https://github.com/vitto4/ttuile"
 
+[tud-corporate-design-slides."0.2.0"]
+url = "https://packages.typst.org/preview/tud-corporate-design-slides-0.2.0.tar.gz"
+hash = "sha256-BtxF3qMDE5eNy7oi1bDzKu9JNxHsjhD+oxvzaRqNYS4="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Presentation template for TU Dresden (Technische Universität Dresden"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jakoblistabarth/tud-corporate-design-slides-typst"
+
 [tud-corporate-design-slides."0.1.0"]
 url = "https://packages.typst.org/preview/tud-corporate-design-slides-0.1.0.tar.gz"
 hash = "sha256-Af6m58msKbe5WbYqO7TOnx6fdOgfRYn4fU6ucliDuzw="
@@ -49794,6 +51179,19 @@ license = [
     "Unlicense",
 ]
 
+[tuwien-geo-masterthesis."0.1.0"]
+url = "https://packages.typst.org/preview/tuwien-geo-masterthesis-0.1.0.tar.gz"
+hash = "sha256-1N5cOzQg/znKTmmmzndsATQLhtxhWOnZhUl3VdBy+xg="
+typstDeps = [
+    "glossarium_0_5_10",
+    "rubber-article_0_5_2",
+]
+description = "The official template for Mastertheses at the Geo Department of TU Wien"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TUW-GEO/tuwien-geo-masterthesis.git"
+
 [twig."0.1.0"]
 url = "https://packages.typst.org/preview/twig-0.1.0.tar.gz"
 hash = "sha256-H/N3bFJq0GdMFYtdBrF7ku4898SGqZMDdUxgP3w4qtc="
@@ -50110,6 +51508,19 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-physics"
 
+[typed-scores."0.5.1"]
+url = "https://packages.typst.org/preview/typed-scores-0.5.1.tar.gz"
+hash = "sha256-DlRbwI90foP5Uw2jLpCboeV4o/fxReO+MiMrQvhHfX4="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Engrave western music notation from compact note text, powered by a Rust parser and Bravura glyphs"
+license = [
+    "MIT",
+    "OFL-1.1",
+]
+homepage = "https://github.com/GeronimoCastano/typed-scores"
+
 [typed-scores."0.5.0"]
 url = "https://packages.typst.org/preview/typed-scores-0.5.0.tar.gz"
 hash = "sha256-1kwqFCXEspJKs1+GNocTopijy7Q8zB0bu/mciNGgd2o="
@@ -51016,6 +52427,26 @@ license = [
 ]
 homepage = "https://github.com/jrossi/typst-wasm-sqlite"
 
+[typstage."0.2.0"]
+url = "https://packages.typst.org/preview/typstage-0.2.0.tar.gz"
+hash = "sha256-2ocLPyhlwrn39vzymIVqfg1byQsFjzgX4EV/XbTZT10="
+typstDeps = []
+description = "Animated HTML talks and a PDF handout from one source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/typstage"
+
+[typstage."0.1.2"]
+url = "https://packages.typst.org/preview/typstage-0.1.2.tar.gz"
+hash = "sha256-stl561cxJSG6AXx1jSpYVSgD2YRG3F2VFJGohwBeZaQ="
+typstDeps = []
+description = "Animated HTML talks and a PDF handout from one source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/typstage"
+
 [typstage."0.1.1"]
 url = "https://packages.typst.org/preview/typstage-0.1.1.tar.gz"
 hash = "sha256-kItvd+SMvk7S77FqYE0hKlwmGWozdZ7+fxnHXjzMZ6s="
@@ -51428,6 +52859,16 @@ license = [
 ]
 homepage = "https://github.com/davystrong/umbra"
 
+[underhell."0.3.1"]
+url = "https://packages.typst.org/preview/underhell-0.3.1.tar.gz"
+hash = "sha256-QtGIYoigNiTNEyk17Iz1eI1JwKKSlp5XNb9KL0AF3aQ="
+typstDeps = []
+description = "用于创建架空世界内容的文档模板,包括冒险、属性方块、法术卡、世界设定文档。A template for building worldbuilding content: adventures, stat blocks, spell cards, and setting documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kych-net/UnderHellTemplate"
+
 [unequivocal-ams."0.1.2"]
 url = "https://packages.typst.org/preview/unequivocal-ams-0.1.2.tar.gz"
 hash = "sha256-QHT9PJvdQJA9pU1MQjKvEwq4tLHGtjK0MWwBPEfcDEQ="
@@ -51471,6 +52912,17 @@ license = [
 ]
 homepage = "https://github.com/Woelkchen/uni-ms-pres-schloss/"
 
+[unichar."0.4.1"]
+url = "https://packages.typst.org/preview/unichar-0.4.1.tar.gz"
+hash = "sha256-axCGo9W0PPhQW24GKDZ6mWF5VJhiNtViCF3n/3YpUNQ="
+typstDeps = []
+description = "A partial port of the Unicode Character Database"
+license = [
+    "MIT",
+    "Unicode-3.0",
+]
+homepage = "https://github.com/MDLC01/unichar"
+
 [unichar."0.4.0"]
 url = "https://packages.typst.org/preview/unichar-0.4.0.tar.gz"
 hash = "sha256-lxUhgjs+n64yqG15Ao2NXnTaBZ1IFeuJKLaBP4eSCIw="
@@ -53789,6 +55241,18 @@ license = [
 ]
 homepage = "https://github.com/3w36zj6/typst-vitis"
 
+[vivid-cv."0.2.0"]
+url = "https://packages.typst.org/preview/vivid-cv-0.2.0.tar.gz"
+hash = "sha256-jQP2+H5EjtJ05LAKj3Zy7oVbYoD68o677Grfox8Z6r4="
+typstDeps = [
+    "fontawesome_0_6_2",
+]
+description = "A colourful, ATS friendly, design-forward resume template with a profile picture"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/loicfontaine/vivid-cv"
+
 [vivid-cv."0.1.1"]
 url = "https://packages.typst.org/preview/vivid-cv-0.1.1.tar.gz"
 hash = "sha256-0tmYI+0OGIUbDUKWO3w9Zt5x/IN7eahtKim8wME5kcE="
@@ -54079,6 +55543,18 @@ license = [
     "MIT",
 ]
 
+[weeklendar."0.1.0"]
+url = "https://packages.typst.org/preview/weeklendar-0.1.0.tar.gz"
+hash = "sha256-mWmuc2lTZJ3ACEMB798891gM30M9Fcr9oTMRdOrnKis="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw flexible weekly calendars"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yesteeer/typst-weeklendar"
+
 [wenyuan-campaign."0.1.2"]
 url = "https://packages.typst.org/preview/wenyuan-campaign-0.1.2.tar.gz"
 hash = "sha256-8cEG8eSoCFZYH/UqBYAcvz4dWCr1t1cpz8Bw6WiGPy4="
@@ -54619,6 +56095,17 @@ license = [
 ]
 homepage = "https://github.com/Typsium/xyzrender-rustyp"
 
+[yaaacv."0.1.0"]
+url = "https://packages.typst.org/preview/yaaacv-0.1.0.tar.gz"
+hash = "sha256-XZuvVxYPp45zyRdScrdcRVr3DKqqIQ74Jlv2PqSP5qA="
+typstDeps = []
+description = "Yet Another Also Awesome CV — a faithful port of the yaac-another-awesome-cv LaTeX class"
+license = [
+    "MIT",
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/barafael/yaaacv-typst"
+
 [yagenda."0.1.0"]
 url = "https://packages.typst.org/preview/yagenda-0.1.0.tar.gz"
 hash = "sha256-DqfJMlm2fX+mObaf5e+MSPj6xj70yhNLK3X3S/T7inI="
@@ -55096,6 +56583,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.5.1"]
+url = "https://packages.typst.org/preview/zen-zine-0.5.1.tar.gz"
+hash = "sha256-RM2D7vrfdT1y2LkuZFKBnVvyZcDKSnE4hzetCQnARdM="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/tomeichlersmith/zen-zine"
+
 [zen-zine."0.5.0"]
 url = "https://packages.typst.org/preview/zen-zine-0.5.0.tar.gz"
 hash = "sha256-yJnLwQ20J4ychbKGZoE7LfRlwlwTRwEPhWLXCbDF4qw="
@@ -55166,6 +56663,16 @@ license = [
 ]
 homepage = "https://github.com/tomeichlersmith/zen-zine"
 
+[zero."0.7.1"]
+url = "https://packages.typst.org/preview/zero-0.7.1.tar.gz"
+hash = "sha256-NBTXBXwzDjWJTpMmMDv3j+SY6GjT/H4sVA6S4P8Ujwg="
+typstDeps = []
+description = "Precise scientific number and unit formatting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/zero"
+
 [zero."0.7.0"]
 url = "https://packages.typst.org/preview/zero-0.7.0.tar.gz"
 hash = "sha256-3OztpnZLSobcF9DgTDr68nbFg3l0wrv5ADJo5WP2GOo="
@@ -55289,6 +56796,16 @@ license = [
 ]
 homepage = "https://github.com/Ants-Aare/zero-calc"
 
+[zh-format."0.1.1"]
+url = "https://packages.typst.org/preview/zh-format-0.1.1.tar.gz"
+hash = "sha256-1rGB3HSof1ag1a/84ALOvyArFZiiJVvcnWdfj/jGW1s="
+typstDeps = []
+description = "更好的中文文本格式包（粗体、斜体、下划线）。A package for better Chinese text formatting (bold, italic, underline"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KercyDing/zh-format"
+
 [zh-format."0.1.0"]
 url = "https://packages.typst.org/preview/zh-format-0.1.0.tar.gz"
 hash = "sha256-OydCb8cQsUjj1GBpbB57pmNnkCWusm0JbJL9Ifl4kws="
@@ -55311,6 +56828,16 @@ license = [
 ]
 homepage = "https://github.com/ctypst/zh-kit"
 
+[zhaji."0.1.0"]
+url = "https://packages.typst.org/preview/zhaji-0.1.0.tar.gz"
+hash = "sha256-s4Eqb9OZe1hRPX8jalvtb5bZNnaT/EQlCxzJ8ObxWF4="
+typstDeps = []
+description = "Clean, restrained academic lecture notes and book template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Boshugege/typst-zhaji"
+
 [zhconv."0.3.1"]
 url = "https://packages.typst.org/preview/zhconv-0.3.1.tar.gz"
 hash = "sha256-0TyTXVJ73tbTh/y2vGG1ORDwORMve0oQUhyBUO297Lg="
