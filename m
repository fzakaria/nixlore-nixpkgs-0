From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-11-29
Date: Sun, 29 Nov 2026 13:58:09 +0000
Message-ID: <595040.patch.55b12393a762@nixpkgs.nixlore.dev>
In-Reply-To: <595040@nixpkgs.nixlore.dev>
References: <595040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595040/commits/55b12393a762835a2f4873775d78980e323fcbf6
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typst universe commit: c46da27452ad970fbf0c94c2e03dc7ddad16692b

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia9eeb764868e29b24563442a8cb158086a6a6964
---
 .../typst/typst-packages-from-universe.toml   | 5472 +++++++++++++++++
 1 file changed, 5472 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index f1ff6e373a45..179955443f8a 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -18,6 +18,20 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/typst-aasvg"
 
+[aatts."0.1.0"]
+url = "https://packages.typst.org/preview/aatts-0.1.0.tar.gz"
+hash = "sha256-6W8rfpz5UoxszuQPo/ZLIpOc/K0yZZZ6+ngkYNyNTmA="
+typstDeps = [
+    "cades_0_3_1",
+    "codly_2_0_0",
+    "tdtr_0_6_1",
+]
+description = "Academic slides, posters and articles with a shared design system"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simon-muenker/aatts"
+
 [ab-annotate."0.1.0"]
 url = "https://packages.typst.org/preview/ab-annotate-0.1.0.tar.gz"
 hash = "sha256-ntSGkeBQcrKhh0MVIo7a308Y4DytylY/I+whY0kYi2Y="
@@ -224,6 +238,60 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/ifacconf-typst"
 
+[abntly."0.1.1"]
+url = "https://packages.typst.org/preview/abntly-0.1.1.tar.gz"
+hash = "sha256-jw26zEtpzFx0ocz7pKdjCQWm8DNFEGLL0+26oFR0uhY="
+typstDeps = [
+    "equate_0_3_3",
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+    "subpar_0_2_2",
+]
+description = "Academic works in the Brazilian ABNT standard (NBR 14724, 6023, 6024, 6027, 6028, 10520"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucaslrodri/abntly"
+
+[abntly."0.1.0"]
+url = "https://packages.typst.org/preview/abntly-0.1.0.tar.gz"
+hash = "sha256-ntvXR/4UStBM0OKR2p8S2m1oKXiETP8BwxEqYOhl1h0="
+typstDeps = [
+    "equate_0_3_3",
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+    "subpar_0_2_2",
+]
+description = "Academic works in the Brazilian ABNT standard (NBR 14724, 6023, 6024, 6027, 6028, 10520"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucaslrodri/abntly"
+
+[abntyp."0.7.0"]
+url = "https://packages.typst.org/preview/abntyp-0.7.0.tar.gz"
+hash = "sha256-M/C9w600in6ntr5vRSdCmzlPfAqjulnpMELuIEhHsXI="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
+[abntyp."0.6.0"]
+url = "https://packages.typst.org/preview/abntyp-0.6.0.tar.gz"
+hash = "sha256-/razBYl/Tj5i2+SQEtAYF4oDe2/CPYD6kVCHh0CMhho="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
 [abntyp."0.1.5"]
 url = "https://packages.typst.org/preview/abntyp-0.1.5.tar.gz"
 hash = "sha256-wQbyR43xs8379jb4gyTxnvLx3WdPqpz82c/zfBC/QYM="
@@ -320,6 +388,16 @@ license = [
 ]
 homepage = "https://github.com/JL-ghcoder/Typst-Pre-Template"
 
+[academic-uiu-fydp."0.1.0"]
+url = "https://packages.typst.org/preview/academic-uiu-fydp-0.1.0.tar.gz"
+hash = "sha256-B7+i/h+GmjFhgTJSI6+cA8NM7jkLV4Tx75NuHhGqqRw="
+typstDeps = []
+description = "Final year design project reports for UIU CSE"
+license = [
+    "CC-BY-4.0",
+]
+homepage = "https://github.com/shaadahmmed/uiu-fydp-template"
+
 [academicv."1.1.0"]
 url = "https://packages.typst.org/preview/academicv-1.1.0.tar.gz"
 hash = "sha256-OzuK3FlqGPgFEoBz3J8zTJXfxG5qbO0oZFGVPofXqA0="
@@ -1400,6 +1478,18 @@ license = [
 ]
 homepage = "https://github.com/lf-/typst-algorithmic"
 
+[algorythmst."0.1.0"]
+url = "https://packages.typst.org/preview/algorythmst-0.1.0.tar.gz"
+hash = "sha256-YFlqy7lCtkOIycZHD37myjLNYDshqAYZUrsDBJesAY0="
+typstDeps = [
+    "lovelace_0_3_0",
+]
+description = "Beautiful pseudocode blocks for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simo899t/algorythmst"
+
 [algotel."0.1.0"]
 url = "https://packages.typst.org/preview/algotel-0.1.0.tar.gz"
 hash = "sha256-lKzcPSAwPpli28wDGqPbc6T8VEIwWY6m9AqG7KXcKvw="
@@ -1436,6 +1526,47 @@ license = [
 ]
 homepage = "https://github.com/Raunak12775/aloecius-aip"
 
+[altacv."1.10.0"]
+url = "https://packages.typst.org/preview/altacv-1.10.0.tar.gz"
+hash = "sha256-4SRYNpy0E06KBWPnjlWI+E5/1AWTbe6WoUJyKfV8pOA="
+typstDeps = [
+    "fontawesome_0_6_2",
+    "zebra_0_1_0",
+]
+description = "Curriculum vitae driven by a JSON Resume-style data dict"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/alta-typst"
+
+[altacv."1.9.0"]
+url = "https://packages.typst.org/preview/altacv-1.9.0.tar.gz"
+hash = "sha256-Z+PjnnGyed5IUU2hK9nTL0fipofvRuLux66z0YFM37s="
+typstDeps = [
+    "fontawesome_0_6_2",
+    "gairm-import_0_10_1",
+    "zebra_0_1_0",
+]
+description = "Curriculum vitae driven by a JSON Resume-style data dict"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/alta-typst"
+
+[altacv."1.7.0"]
+url = "https://packages.typst.org/preview/altacv-1.7.0.tar.gz"
+hash = "sha256-fg3NbyRxy0ueZL+uFn5GLd/C33Kq17IGYU4WbwE5x0w="
+typstDeps = [
+    "fontawesome_0_6_2",
+    "gairm-import_0_8_1",
+    "zebra_0_1_0",
+]
+description = "Curriculum vitae driven by a JSON Resume-style data dict"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/alta-typst"
+
 [altacv."1.6.0"]
 url = "https://packages.typst.org/preview/altacv-1.6.0.tar.gz"
 hash = "sha256-l/l3rTb9pnVFdG4sl0/Uuq+FKn4JC9cPuTSMbJ2Aho8="
@@ -1575,6 +1706,16 @@ license = [
     "MIT",
 ]
 
+[animo."0.2.0"]
+url = "https://packages.typst.org/preview/animo-0.2.0.tar.gz"
+hash = "sha256-2B3tUv4Q2jm96UMDRX0PbPnv3ACcjrKkM1MB+wqeIaQ="
+typstDeps = []
+description = "Build dynamic HTML and static PDF presentations from a single source"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/reproducible-reporting/animo"
+
 [animo."0.1.1"]
 url = "https://packages.typst.org/preview/animo-0.1.1.tar.gz"
 hash = "sha256-OqPimttH/74dHnJk2pxitHozIG9BSkixgcgpoaVSiDE="
@@ -2044,6 +2185,20 @@ license = [
 ]
 homepage = "https://codeberg.org/gasche/approximate-acmsmall-typst-template"
 
+[appunti."0.1.1"]
+url = "https://packages.typst.org/preview/appunti-0.1.1.tar.gz"
+hash = "sha256-0wIzsOS9R4Cxriml0V4cGmtpDRZSeyfXcBjYyNlajrY="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "hydra_0_6_3",
+    "theorion_0_6_0",
+]
+description = "Lecture notes with theorem environments, algorithms and a customizable color theme"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/evaevangelisti/appunti"
+
 [appunti."0.1.0"]
 url = "https://packages.typst.org/preview/appunti-0.1.0.tar.gz"
 hash = "sha256-ZTZjnmh82tAnw9+Lt7gFfHxUyaDsD3QD8Q6kPoxoUlI="
@@ -2201,6 +2356,16 @@ license = [
 ]
 homepage = "https://github.com/amitsinghg1/arch-plotter"
 
+[arkheion."0.1.3"]
+url = "https://packages.typst.org/preview/arkheion-0.1.3.tar.gz"
+hash = "sha256-S3m8mSSfTa75qog5ZE6EVjZxcIK73aOEgwsFyDsJoK4="
+typstDeps = []
+description = "Preprint paper in the style of popular arXiv submissions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mgoulao/arkheion"
+
 [arkheion."0.1.2"]
 url = "https://packages.typst.org/preview/arkheion-0.1.2.tar.gz"
 hash = "sha256-vrbrU9n/31T1a3YgjTH0MYvNdIBCWmFrRNeCDxWyX38="
@@ -2804,6 +2969,16 @@ license = [
 ]
 homepage = "https://github.com/AyloRyd/azubinachweis"
 
+[babble-bubbles."0.2.0"]
+url = "https://packages.typst.org/preview/babble-bubbles-0.2.0.tar.gz"
+hash = "sha256-xpYnDSvw6kJmn/Za4OyAquINWtA/tlu9zAOdVSkgrmY="
+typstDeps = []
+description = "A package to create callouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ShadowMitia/typst-babble-bubbles"
+
 [babble-bubbles."0.1.0"]
 url = "https://packages.typst.org/preview/babble-bubbles-0.1.0.tar.gz"
 hash = "sha256-orOm67ydNPmIangnUNiiHiPU6Y5ivQ4KEmCWkFdwdw0="
@@ -3059,6 +3234,19 @@ license = [
 ]
 homepage = "https://github.com/mismatchtea/bar-point/"
 
+[barbet-slides."0.2.1"]
+url = "https://packages.typst.org/preview/barbet-slides-0.2.1.tar.gz"
+hash = "sha256-9m2gzAiq6jjVq3WPoIQhenmE37H6CmZK49QWB8ulxLo="
+typstDeps = [
+    "typslides_1_4_0",
+]
+description = "Traditional Chinese slides for law school presentations"
+license = [
+    "GPL-3.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/zhenhuang-tw/barbet-slides"
+
 [barcala."0.3.0"]
 url = "https://packages.typst.org/preview/barcala-0.3.0.tar.gz"
 hash = "sha256-HkIqKNTmTMfQ6W4+2wpw4lnkZnp51uLFSwwZoc4Ajoo="
@@ -3236,6 +3424,24 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-based"
 
+[based-schemes."0.1.1"]
+url = "https://packages.typst.org/preview/based-schemes-0.1.1.tar.gz"
+hash = "sha256-Sr+J+KTTQcLjJtsKyBi7lixTWwWjqVFxbYdNcKwjo8A="
+typstDeps = []
+description = "Use Base16/Base24 schemes with ease"
+license = [
+    "MIT",
+]
+
+[based-schemes."0.1.0"]
+url = "https://packages.typst.org/preview/based-schemes-0.1.0.tar.gz"
+hash = "sha256-S2UvoqqiPIylleR/zr2oC1i4+jNo7ny23QyO9BpfCyc="
+typstDeps = []
+description = "Use Base16/Base24 schemes with ease"
+license = [
+    "MIT",
+]
+
 [basho."0.1.0"]
 url = "https://packages.typst.org/preview/basho-0.1.0.tar.gz"
 hash = "sha256-21yRPKLeLrQv0zu9nx8lY6GoiUeuRGA7ZOKAPShCdW4="
@@ -3418,6 +3624,16 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/basic-report-typst-template"
 
+[basic-resume."0.2.10"]
+url = "https://packages.typst.org/preview/basic-resume-0.2.10.tar.gz"
+hash = "sha256-4BBgMWxbRl7IhNXzo3XlctU4zW07b/UGrR8HKgcYxiU="
+typstDeps = []
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/stuxf/basic-typst-resume-template"
+
 [basic-resume."0.2.9"]
 url = "https://packages.typst.org/preview/basic-resume-0.2.9.tar.gz"
 hash = "sha256-iRPfdb+68aSFQNZ5D7YRx3O4zAFoVEo4wmgJTXJZahs="
@@ -3554,6 +3770,28 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[basic-resume-plus."0.3.0"]
+url = "https://packages.typst.org/preview/basic-resume-plus-0.3.0.tar.gz"
+hash = "sha256-N5S9CrkFeu3gfQY9lwbfHcUQ1fGHgPvqBuXCzeJZTH0="
+typstDeps = []
+description = "Create ATS-friendly resumes with a clean, standard layout"
+license = [
+    "Unlicense",
+]
+homepage = "https://codeberg.org/ressler/basic-resume-plus-typst-template"
+
+[basic-resume-plus."0.2.10"]
+url = "https://packages.typst.org/preview/basic-resume-plus-0.2.10.tar.gz"
+hash = "sha256-9R/DHSYGcWy8oHfX8YMrkaLDat4rgTxQWI2liIH4K+g="
+typstDeps = [
+    "iconic-salmon-svg_3_0_0",
+]
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://codeberg.org/ressler/basic-resume-plus-typst-template"
+
 [beago-suite."0.2.0"]
 url = "https://packages.typst.org/preview/beago-suite-0.2.0.tar.gz"
 hash = "sha256-TArY2vAuuXZLfgXTMNTg7Tbr0bcMrPUOmBmLnDkXdik="
@@ -3601,6 +3839,15 @@ license = [
 ]
 homepage = "https://github.com/bendix4620/beam"
 
+[beam-bnl."0.1.0"]
+url = "https://packages.typst.org/preview/beam-bnl-0.1.0.tar.gz"
+hash = "sha256-jkmj2gWIBiS4ccojeCcAbLEYki+swuC3qANUBxNfGlk="
+typstDeps = []
+description = "Community letterhead for Brookhaven National Laboratory"
+license = [
+    "MIT-0",
+]
+
 [bean-upm."0.1.0"]
 url = "https://packages.typst.org/preview/bean-upm-0.1.0.tar.gz"
 hash = "sha256-WOhY8YuDqZELAz4+WDN6Ojltt7igcGYL9zw6mVdnc10="
@@ -3775,6 +4022,20 @@ license = [
 ]
 homepage = "https://github.com/lucas-bublitz/bellbird-udesc-paper"
 
+[benplate."0.2.0"]
+url = "https://packages.typst.org/preview/benplate-0.2.0.tar.gz"
+hash = "sha256-iYib2a41dU8l0wmFV5fkQOWfNe55/2iZZXlicuBIJdI="
+typstDeps = [
+    "drafting_0_2_2",
+    "hydra_0_6_3",
+    "outrageous_0_4_1",
+]
+description = "A flexible template for final theses, term papers and similar documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nasenbaer39/benplate"
+
 [benplate."0.1.0"]
 url = "https://packages.typst.org/preview/benplate-0.1.0.tar.gz"
 hash = "sha256-pyztfq9ZBQ93wpHX0r+qyFqTZIxts/w98uqBC51SQQY="
@@ -3789,6 +4050,17 @@ license = [
 ]
 homepage = "https://github.com/Nasenbaer39/benplate"
 
+[bhs-school-bundle."0.3.3"]
+url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.3.tar.gz"
+hash = "sha256-C3/lQropsnEmeVirpIxC+eicou3oXOXFkdv7TTGnFpY="
+typstDeps = [
+    "merman_0_3_0",
+]
+description = "Professional thesis and report template for vocational high schools in Austria following formal requirements of HAK/HAS and Kolleg Imst (Austria), easily customizable for other schools. The Template contains necassary headlines and examples for images, tables, citations, etc"
+license = [
+    "MIT",
+]
+
 [bhs-school-bundle."0.3.2"]
 url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.2.tar.gz"
 hash = "sha256-rUMXZEgTl9+KfXr/4Y4e4GBxxZsvt3NvKZoSOYrod2s="
@@ -3841,6 +4113,16 @@ license = [
 ]
 homepage = "https://github.com/timontrettin/bht-thesis-template-typst"
 
+[biaoge."0.1.2"]
+url = "https://packages.typst.org/preview/biaoge-0.1.2.tar.gz"
+hash = "sha256-Ra/UR74NcgVPeeHUKJfqZ4J0iwhlOsoCEmlWov3KaZc="
+typstDeps = []
+description = "表哥 — Table toolkit for CSV grouping, cell merging, column splitting, and summary tables"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-biaoge"
+
 [biaoge."0.1.1"]
 url = "https://packages.typst.org/preview/biaoge-0.1.1.tar.gz"
 hash = "sha256-dVPjDvCoUQCU6UzqHTVYu80ndyN63EYxoBeMjZT6ynU="
@@ -3974,6 +4256,22 @@ license = [
 ]
 homepage = "https://github.com/garethwebber/business-report"
 
+[biznaga-uma-tfe."0.1.0"]
+url = "https://packages.typst.org/preview/biznaga-uma-tfe-0.1.0.tar.gz"
+hash = "sha256-lGSSOG/K8sOztFozFlR7joSlk4pimt4UQC8rYN05q00="
+typstDeps = [
+    "abbr_0_3_1",
+    "algol-code_0_1_0",
+    "equate_0_3_3",
+    "tiaoma_0_3_0",
+    "unify_0_8_1",
+]
+description = "Unofficial thesis template (TFG/TFM) for the School of Telecommunication Engineering (ETSIT), University of Málaga"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/oscarpaa/typst-uma-template"
+
 [bizu-sheet."0.1.0"]
 url = "https://packages.typst.org/preview/bizu-sheet-0.1.0.tar.gz"
 hash = "sha256-VFSROS+9FKQmBiHHUDSMajVadVwkr6YvfCR0rrGGGUw="
@@ -4143,6 +4441,26 @@ license = [
 ]
 homepage = "https://github.com/daleione/blockcell"
 
+[blockst."0.4.3"]
+url = "https://packages.typst.org/preview/blockst-0.4.3.tar.gz"
+hash = "sha256-qPPBPXGfPKj/6RcFg5Iz4TF1IWJN1p7//6lO59MEyFk="
+typstDeps = []
+description = "Render Scratch, Blockly, MakeCode and Open Roberta blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
+[blockst."0.4.2"]
+url = "https://packages.typst.org/preview/blockst-0.4.2.tar.gz"
+hash = "sha256-cueTYwouePdhJ6mL/ysa4fNUXkYc4HrlJpHE4JkeIz8="
+typstDeps = []
+description = "Render Scratch, Blockly, MakeCode and Open Roberta blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
 [blockst."0.4.1"]
 url = "https://packages.typst.org/preview/blockst-0.4.1.tar.gz"
 hash = "sha256-091t9jvjwmXcxaGZ2V52bDQ+BF/Fe4qMHP3qWWCpjtg="
@@ -4207,6 +4525,16 @@ license = [
 ]
 homepage = "https://github.com/Loewe1000/blockst"
 
+[blue-ledger."0.1.0"]
+url = "https://packages.typst.org/preview/blue-ledger-0.1.0.tar.gz"
+hash = "sha256-GlM9vWdD2Cm6zKpfG9Lle/CUnu3aOioq30megOwI2uU="
+typstDeps = []
+description = "Printable injection log sheets, a six-site rotation key and a least-recently-used site helper. Logging only"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shipandsail/typst-blue-ledger"
+
 [bluenote-ist."0.1.1"]
 url = "https://packages.typst.org/preview/bluenote-ist-0.1.1.tar.gz"
 hash = "sha256-WmxgjBEQMulU6rAZ/F88w1xaKJQVHSaTfmknvfklkJA="
@@ -4458,6 +4786,40 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."5.3.0"]
+url = "https://packages.typst.org/preview/bookly-5.3.0.tar.gz"
+hash = "sha256-PAqFSmgoNErY3fmvrFL5PjOflIscOTFc64jLTd2cQYQ="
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
+[bookly."5.2.0"]
+url = "https://packages.typst.org/preview/bookly-5.2.0.tar.gz"
+hash = "sha256-3e/7Me2SmRiNqCKyip2YD3WAppoe+L13cSeqvceMZ8U="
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
 [bookly."5.1.1"]
 url = "https://packages.typst.org/preview/bookly-5.1.1.tar.gz"
 hash = "sha256-qo7Ege9tpxmHrjcIRyGmYGbHEuyzgzKRu7ksR3m9Oms="
@@ -4882,6 +5244,18 @@ license = [
 ]
 homepage = "https://github.com/bzindovic/typst-packages"
 
+[booktyps."0.1.1"]
+url = "https://packages.typst.org/preview/booktyps-0.1.1.tar.gz"
+hash = "sha256-JhAou/nGVFZQ6Slh/f0OVTpkidKcibvdoz2RSGbU8RQ="
+typstDeps = [
+    "uniwarn_0_1_1",
+]
+description = "The booktabs look for tables, read off the table's own structure, with lots of configurability"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zral0kh/booktyps"
+
 [booktyps."0.1.0"]
 url = "https://packages.typst.org/preview/booktyps-0.1.0.tar.gz"
 hash = "sha256-fAoZLz6hZlG2khxwhFaWroaDegNKURmI8WD7HjzlJvo="
@@ -4964,6 +5338,28 @@ license = [
 ]
 homepage = "https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3bYXx6FurPtAURke7sUV8ktrtFNt"
 
+[brainroot."0.2.0"]
+url = "https://packages.typst.org/preview/brainroot-0.2.0.tar.gz"
+hash = "sha256-r3TqTm1wbh5lytBH2gWcDccbLJUeIQRiiECLSg8LXh0="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Mind maps from nested lists: seven layouts, twelve themes, hand-drawn mode"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/brainroot"
+
+[breather."0.2.0"]
+url = "https://packages.typst.org/preview/breather-0.2.0.tar.gz"
+hash = "sha256-EJZUafCTT+Mln+RzxZOILWLVW6PfT4asFoqOiKWo7k0="
+typstDeps = []
+description = "Fix overlapping lines caused by tall inline math (display fractions, big operators, matrices) with a single show rule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-breather"
+
 [breather."0.1.0"]
 url = "https://packages.typst.org/preview/breather-0.1.0.tar.gz"
 hash = "sha256-iWXLHpQeyfV2y4Gnuwiu33XS/XbLcKWBhSasRxG+s18="
@@ -5305,6 +5701,16 @@ license = [
 ]
 homepage = "https://github.com/inuEbisu/bubble-zju"
 
+[bulb."0.4.0"]
+url = "https://packages.typst.org/preview/bulb-0.4.0.tar.gz"
+hash = "sha256-vuur+4c7lLOSIL47qaVdeWlpEGGQIXTA13ASHpeH6I0="
+typstDeps = []
+description = "Image dithering plugin, powered by WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mielpeeters/bulb-typst"
+
 [bulb."0.3.0"]
 url = "https://packages.typst.org/preview/bulb-0.3.0.tar.gz"
 hash = "sha256-PtxMdaecGBKdzTW9hyGV7Zc8NbnpjrZkj2jxAdIwfms="
@@ -5354,6 +5760,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-bullseye"
 
+[bureaucrat."0.3.0"]
+url = "https://packages.typst.org/preview/bureaucrat-0.3.0.tar.gz"
+hash = "sha256-lcDZ1VcyfpNaV6v+Uz5omVc0uKpkExUUfmRlIy07B9Q="
+typstDeps = []
+description = "Create business letters and other documents according to Norwegian Standard 4129:1995. Strict template with correct placing of addresses and plenty of other metadata"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/turbohanstad/typst-bureaucrat"
+
 [burik."0.1.0"]
 url = "https://packages.typst.org/preview/burik-0.1.0.tar.gz"
 hash = "sha256-m7+iJFQv3vXz78f8Ncr9uNe6SaSrVJltRTSWtY0KWas="
@@ -5365,6 +5781,28 @@ license = [
     "MIT",
 ]
 
+[but-fit-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/but-fit-thesis-0.1.0.tar.gz"
+hash = "sha256-MFJ307tNkhy072isDGp9uXsz8imJ7bLm/oP5AI7eFGg="
+typstDeps = [
+    "drafting_0_2_2",
+]
+description = "Theses at FIT, Brno University of Technology"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/nesfit/fit-typst-template"
+
+[butterick-resume."0.1.2"]
+url = "https://packages.typst.org/preview/butterick-resume-0.1.2.tar.gz"
+hash = "sha256-Q3aQZ2Wonm3yuHoRLLGQs87PLO0SVFK0yHptgEw3Tgg="
+typstDeps = []
+description = "Résumé template based on Matthew Butterick's guide"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/jassielof/typst-templates"
+
 [butterick-resume."0.1.1"]
 url = "https://packages.typst.org/preview/butterick-resume-0.1.1.tar.gz"
 hash = "sha256-tennMMOpG1DJUJKr6InbeFNmb0HAhp+RfjqDioa+XrM="
@@ -5385,6 +5823,16 @@ license = [
 ]
 homepage = "https://github.com/jassielof/typst-templates"
 
+[bye-ubc."0.2.4"]
+url = "https://packages.typst.org/preview/bye-ubc-0.2.4.tar.gz"
+hash = "sha256-fM2ldD0TIIMIP33+W4v0tFL8GB04QKpE8Jaoh10j9Sk="
+typstDeps = []
+description = "A template for theses at the University of British Columbia"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DJDuque/bye-ubc"
+
 [bye-ubc."0.2.3"]
 url = "https://packages.typst.org/preview/bye-ubc-0.2.3.tar.gz"
 hash = "sha256-tFqwzWsS69SWdP9j5rnpB1fCIgzhoBh1FpPPrkNbkm4="
@@ -5415,6 +5863,19 @@ license = [
 ]
 homepage = "https://github.com/DJDuque/bye-ubc"
 
+[bypst."0.6.0"]
+url = "https://packages.typst.org/preview/bypst-0.6.0.tar.gz"
+hash = "sha256-yqL5Dx1jkIXcyJswlqgSHUqCvxbqoSrkvCH/0qihW6A="
+typstDeps = [
+    "codetastic_0_2_2",
+    "touying_0_8_0",
+]
+description = "Create BIPS-branded academic presentations with Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bips-hb/bips-typst"
+
 [bypst."0.5.0"]
 url = "https://packages.typst.org/preview/bypst-0.5.0.tar.gz"
 hash = "sha256-3UsiT7N+fhAu1ZPFfaCBH/IPluMaOfoo0D/iOuitSt4="
@@ -5467,6 +5928,18 @@ license = [
 ]
 homepage = "https://github.com/bips-hb/bips-typst"
 
+[bytefield."0.0.9"]
+url = "https://packages.typst.org/preview/bytefield-0.0.9.tar.gz"
+hash = "sha256-lTS1BwRyMTP+KKRVcN6ow+yqyEuTFkdMNU1XwFu1y4k="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "A package to create network protocol headers, memory map, register definitions and more"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-bytefield"
+
 [bytefield."0.0.8"]
 url = "https://packages.typst.org/preview/bytefield-0.0.8.tar.gz"
 hash = "sha256-fV2+Mv9DoMpYBKwljBCvlWhNiyWMwDeJCHPaa+y9aeA="
@@ -5914,6 +6387,16 @@ license = [
 ]
 homepage = "https://github.com/mayasheth/cardinal-su-thesis"
 
+[carrot-vvsu-report."1.0.0"]
+url = "https://packages.typst.org/preview/carrot-vvsu-report-1.0.0.tar.gz"
+hash = "sha256-QegZQp51FHb6YADj2+HLi3cl90nynwsMRKXVAwq8i6Y="
+typstDeps = []
+description = "Community template for VVSU reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/seinedkoda/typst-vvsu-report"
+
 [cartao."0.2.0"]
 url = "https://packages.typst.org/preview/cartao-0.2.0.tar.gz"
 hash = "sha256-EN47shdewOszij89m1kqWciX9C27PGTIfpJsV29zA+s="
@@ -5932,6 +6415,29 @@ license = [
     "MIT",
 ]
 
+[cartouche."0.1.0"]
+url = "https://packages.typst.org/preview/cartouche-0.1.0.tar.gz"
+hash = "sha256-IaZyivxlStXy1KkeZ1JmBNpb3H8ZGHRAZUquKZpHqgA="
+typstDeps = []
+description = "Place styled epigraphs anywhere on the page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Paulmue0/cartouche"
+
+[casson-uom-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/casson-uom-thesis-0.1.2.tar.gz"
+hash = "sha256-9jCnExb1aCyB3EEbI+iKrc3mr/SBGGm7efWVbJlflBo="
+typstDeps = [
+    "subpar_0_2_2",
+    "wordometer_0_1_6",
+]
+description = "University of Manchester template based on the Presentation of Theses/Dissertations Policy. This template has been updated for 2026 policy versions. Responsibility for ensuring compliance with the University of Manchester Presentation of Theses Policy remains with the candidate"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ALEX-CASSON-LAB/casson-uom-thesis"
+
 [casson-uom-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/casson-uom-thesis-0.1.1.tar.gz"
 hash = "sha256-K7J3knhLJtA7SZzC7KWCTksBps9B9sxRVkEuAQbb0sU="
@@ -6061,6 +6567,16 @@ license = [
 ]
 homepage = "https://codeberg.org/hpcfzl/cekinar"
 
+[cellpress-unofficial."0.1.2"]
+url = "https://packages.typst.org/preview/cellpress-unofficial-0.1.2.tar.gz"
+hash = "sha256-YTKt6eppKrEq3Ju1ZVpR4GreMWl7fraK+FH+e8w+6Qc="
+typstDeps = []
+description = "Unofficial Cell Press template"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/cellpress-unofficial"
+
 [cellpress-unofficial."0.1.1"]
 url = "https://packages.typst.org/preview/cellpress-unofficial-0.1.1.tar.gz"
 hash = "sha256-tcztgYuJ2aezrNldO2A15GA/uYXh7bcKxon0byhDTUY="
@@ -6112,6 +6628,18 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/cetramed-polylux"
 
+[cetz."0.5.3"]
+url = "https://packages.typst.org/preview/cetz-0.5.3.tar.gz"
+hash = "sha256-cf4LM+22YtYsi78zoXKCbbwbUdWUhXti2gExEJQJf2Y="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Providing a drawing API inspired by TikZ and Processing"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz"
+
 [cetz."0.5.2"]
 url = "https://packages.typst.org/preview/cetz-0.5.2.tar.gz"
 hash = "sha256-UV6cirE61a8MOthqdcT9daKHawncARq7sHi7b46M0CM="
@@ -6345,6 +6873,18 @@ license = [
 ]
 homepage = "https://github.com/ZhouRui-xzit/Cetz-Feynman-Lite"
 
+[cetz-fields."0.2.0"]
+url = "https://packages.typst.org/preview/cetz-fields-0.2.0.tar.gz"
+hash = "sha256-NjSMp6gEhZ2kcsc3wP+Gmgv5EgrfDygptZqbky+f98c="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Fast, configurable Coulomb-field diagrams drawn with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/lukahasch/cetz-fields"
+
 [cetz-fields."0.1.0"]
 url = "https://packages.typst.org/preview/cetz-fields-0.1.0.tar.gz"
 hash = "sha256-5+brzeCXgOvZzOQfqT6JR2oLjeRCYeyZtzXvxqEMTh8="
@@ -7040,6 +7580,18 @@ license = [
 ]
 homepage = "https://github.com/JeppeKlitgaard/chomp"
 
+[chordish."0.3.0"]
+url = "https://packages.typst.org/preview/chordish-0.3.0.tar.gz"
+hash = "sha256-hzvXxOLY1adxC5CBgO1TcvV8IRxCCkzEh0bEoytoLCA="
+typstDeps = [
+    "conchord_0_4_0",
+]
+description = "A simple template for creating guitar, ukulele, and mandolin chord sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/soxfox42/chordish"
+
 [chordish."0.2.3"]
 url = "https://packages.typst.org/preview/chordish-0.2.3.tar.gz"
 hash = "sha256-ZNNvYdrnY7xv48wXqNnoSsMUGnQ0j4F9PptS5XZwhYU="
@@ -7480,6 +8032,16 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[citesugar."0.2.0"]
+url = "https://packages.typst.org/preview/citesugar-0.2.0.tar.gz"
+hash = "sha256-5xccK2Qp/KmCRCMhnSNhyNKg3QfVbwpJkeZpZxVV7HM="
+typstDeps = []
+description = "More ways to cite, and with shorter syntax"
+license = [
+    "MIT",
+]
+homepage = "https://sr.ht/~retroflexivity/citesugar/"
+
 [citesugar."0.1.0"]
 url = "https://packages.typst.org/preview/citesugar-0.1.0.tar.gz"
 hash = "sha256-a3uTsFw1Gd6S8u4wpgHhmnXErEjooJvrUeuAMOIThqU="
@@ -7638,6 +8200,26 @@ license = [
 ]
 homepage = "https://github.com/neruthes/typstpkg-cjk-unshrink"
 
+[clanker-slop-nicematrix."0.1.1"]
+url = "https://packages.typst.org/preview/clanker-slop-nicematrix-0.1.1.tar.gz"
+hash = "sha256-Lbmg+fvnpDVUI7Op5mzHVcVSC+DqkleT3CBfkg3yrqk="
+typstDeps = []
+description = "Draw matrices with dotted leaders, blocks and rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coder56765/clanker-slop-nicematrix"
+
+[clanker-slop-nicematrix."0.1.0"]
+url = "https://packages.typst.org/preview/clanker-slop-nicematrix-0.1.0.tar.gz"
+hash = "sha256-gCnRwDpmGyPQ1+vGZhWMeHZgRql7m3MkJdnRRLjGeb0="
+typstDeps = []
+description = "Draw matrices with dotted leaders, blocks and rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coder56765/clanker-slop-nicematrix"
+
 [clari-docs."0.1.0"]
 url = "https://packages.typst.org/preview/clari-docs-0.1.0.tar.gz"
 hash = "sha256-IN9hC9VhHgKwzx+5fSMkiW+e1NfOAwqgsS6LkI4ih4M="
@@ -7797,6 +8379,28 @@ license = [
 ]
 homepage = "https://github.com/ppgsi-lab/classic-ppgsi"
 
+[classic-thesis-uct."0.1.5"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.5.tar.gz"
+hash = "sha256-WodUwCFQM6Sdwy8t9JkIqABh9tDWzc6JXneUZdMtGjE="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
+[classic-thesis-uct."0.1.4"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.4.tar.gz"
+hash = "sha256-GcS+ZIp7uQzTm6YlWxB5AxCo+jp+OcZbQSpAOBaDZvo="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
 [classic-thesis-uct."0.1.3"]
 url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.3.tar.gz"
 hash = "sha256-WhueF8XXUzbgsQU5cfqIfsadJxxDlPI9H1G/h+GYGbM="
@@ -7866,6 +8470,17 @@ license = [
 ]
 homepage = "https://github.com/bxcowo/classic-uni-thesis"
 
+[classic-unipi-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/classic-unipi-thesis-0.1.0.tar.gz"
+hash = "sha256-mFHI529Jdotfh9my8lk8BiKKFBxXtD2GC+T3PBcifCY="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Thesis at the University of Pisa (unofficial"
+license = [
+    "MIT-0",
+]
+
 [classicthesis."0.1.0"]
 url = "https://packages.typst.org/preview/classicthesis-0.1.0.tar.gz"
 hash = "sha256-vwH5aDnDDNlki6Sb2OISLRHYMJ7esRudfLB6WPwDJhA="
@@ -8274,6 +8889,20 @@ license = [
 ]
 homepage = "https://github.com/ahmed-bahlaoui/clean-ensam"
 
+[clean-esi."0.1.0"]
+url = "https://packages.typst.org/preview/clean-esi-0.1.0.tar.gz"
+hash = "sha256-NKi4xyfkvqXARzmUk+KM/Ntsc+zjAbJws2Sf03YOCso="
+typstDeps = [
+    "booktabs_0_0_4",
+    "lovelace_0_3_1",
+    "zebraw_0_6_3",
+]
+description = "Final-year project (PFE) thesis for ESI Algiers, following the school's formatting standards"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Chamiln17/clean-esi"
+
 [clean-fuh."0.1.0"]
 url = "https://packages.typst.org/preview/clean-fuh-0.1.0.tar.gz"
 hash = "sha256-ckiIOYHU7gy+CF8TQF/jmkCJAlfkFXqdG4l08uLt8h0="
@@ -8874,6 +9503,26 @@ license = [
 ]
 homepage = "https://gitlab.hpi.de/robert.richter/typst-research-proposal-template/"
 
+[cleanified-hpi-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.3.0.tar.gz"
+hash = "sha256-3U61goXk7UxMrxfi4lQ0B5zOQPfK6hCVXM4C/6yi7qY="
+typstDeps = []
+description = "A clean thesis template for Bachelor's and Master's theses at HPI, University of Potsdam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felixhoffmnn/hpi-thesis-template"
+
+[cleanified-hpi-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.2.0.tar.gz"
+hash = "sha256-zSiYDlKQguTZFcKwbTM3PeIHOtNjjxbM5AasOtTyZcc="
+typstDeps = []
+description = "A clean thesis template for Bachelor's and Master's theses at HPI, University of Potsdam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felixhoffmnn/hpi-thesis-template"
+
 [cleanified-hpi-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.1.0.tar.gz"
 hash = "sha256-i9PVHwzDggQOO3gJV3Ai702hftGqFve7248bcrxz37c="
@@ -8914,6 +9563,17 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[clear-mci."0.1.0"]
+url = "https://packages.typst.org/preview/clear-mci-0.1.0.tar.gz"
+hash = "sha256-vZp3gyp/cTK17+0XTrKsmHVy1X2Q6L6nGUkdCyP7X2E="
+typstDeps = []
+description = "An unofficial template for Chinese-language academic manuscripts for Modern Chemical Industry (现代化工"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/jack8487/clear-mci"
+
 [clear-tub."0.2.0"]
 url = "https://packages.typst.org/preview/clear-tub-0.2.0.tar.gz"
 hash = "sha256-eh853j3ZECLzKApVvJL2GNOJujhkZLljsN5b0Q76pLY="
@@ -9131,6 +9791,18 @@ license = [
 ]
 homepage = "https://github.com/omega-800/cntopo-typ.git"
 
+[cob-unofficial."0.1.3"]
+url = "https://packages.typst.org/preview/cob-unofficial-0.1.3.tar.gz"
+hash = "sha256-1gf4cq1jbdorvem8xdaVotNWlGK1PSDhA7m7LmC/Xg8="
+typstDeps = [
+    "hallon_0_1_3",
+]
+description = "Unofficial CoB (The Company of Biologists) template"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/cob-unofficial"
+
 [cob-unofficial."0.1.2"]
 url = "https://packages.typst.org/preview/cob-unofficial-0.1.2.tar.gz"
 hash = "sha256-P2VZnAH1K7FhKlkFDyhvuT0M3zGbfSfcj1Fci3vBoA4="
@@ -9382,6 +10054,18 @@ license = [
 ]
 homepage = "https://github.com/Bynaryman/codez"
 
+[codly."2.0.0"]
+url = "https://packages.typst.org/preview/codly-2.0.0.tar.gz"
+hash = "sha256-uXwjpob7mzpGFtnFtaOzmvsfHfvWSEAmxY7i9CRNLe8="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Code blocks for Typst with line numbers, annotations, themes, and syntax-aware diffs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dherse/codly"
+
 [codly."1.3.0"]
 url = "https://packages.typst.org/preview/codly-1.3.0.tar.gz"
 hash = "sha256-rbwurMz3kfF4+MJmpyjLHeW88RPclvqnGRfiTJVm5us="
@@ -9764,6 +10448,22 @@ license = [
 ]
 homepage = "https://github.com/micheledusi/Combo"
 
+[community-cnam-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/community-cnam-thesis-0.1.2.tar.gz"
+hash = "sha256-6OH7OtooE9LzpR8eG9Epz6TCw3tyIlirp8n1L2i3ems="
+typstDeps = [
+    "bookly_5_3_0",
+    "cheq_0_4_0",
+    "lovelace_0_3_1",
+    "marginalia_0_3_1",
+    "zebraw_0_6_3",
+]
+description = "Template for writing theses of Cnam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/community-cnam-thesis"
+
 [community-cnam-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/community-cnam-thesis-0.1.1.tar.gz"
 hash = "sha256-oxGKFwM69jYl4niJsRVhhzpPPDduERuM2UG18f8P+AY="
@@ -9796,6 +10496,26 @@ license = [
 ]
 homepage = "https://github.com/maucejo/community-cnam-thesis"
 
+[community-fmi-jena-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/community-fmi-jena-thesis-0.3.0.tar.gz"
+hash = "sha256-RgNniFNVnfV5QxETjlwkfBZcloWl6rd8sJcH89ixkg8="
+typstDeps = []
+description = "Theses at the Faculty of Mathematics and Computer Science (FMI), University of Jena"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/HerrMotz/Jena-FMI-Thesis-for-Typst"
+
+[community-fmi-jena-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/community-fmi-jena-thesis-0.2.0.tar.gz"
+hash = "sha256-jL1J66k+f4F/EeYt8t872IDqruHnODgGUYzft9k5wpM="
+typstDeps = []
+description = "Theses at the Faculty of Mathematics and Computer Science (FMI), University of Jena"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/HerrMotz/Jena-FMI-Thesis-for-Typst"
+
 [community-gzqy-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/community-gzqy-thesis-0.1.0.tar.gz"
 hash = "sha256-RvlRNRd8pwtP1R5TcZ2Y8Dh0xy1j12h9QABNLmUxynE="
@@ -9805,6 +10525,16 @@ license = [
     "MIT",
 ]
 
+[community-itu-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/community-itu-thesis-0.3.0.tar.gz"
+hash = "sha256-bQ0hBUd0zLohocDOKAv/5CAlAn93rGXTcbPELB7RUmM="
+typstDeps = []
+description = "İstanbul Teknik Üniversitesi (İTÜ) lisansüstü tez şablonu — Thesis template for Istanbul Technical University graduate theses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hmzsnc96/itu-thesis"
+
 [community-itu-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/community-itu-thesis-0.2.0.tar.gz"
 hash = "sha256-r0nxwkPQ1IMRBWN5K+vLmriE2yz4rT4XmMZ3seAMDCc="
@@ -9931,6 +10661,24 @@ license = [
 ]
 homepage = "https://gitlab.com/giacomogallina/commute"
 
+[comozeidex."0.3.1"]
+url = "https://packages.typst.org/preview/comozeidex-0.3.1.tar.gz"
+hash = "sha256-nL+yr9uVH0wVAig2rK++cZvoaqu9VgKt/Fog5Sj6NAE="
+typstDeps = []
+description = "Styled headings and helpers for building a hierarchical index or binder — areas, categories, IDs, and notes. "
+license = [
+    "MIT",
+]
+
+[comozeidex."0.3.0"]
+url = "https://packages.typst.org/preview/comozeidex-0.3.0.tar.gz"
+hash = "sha256-KFRgM9VFIv+YgQXm0Eh4H0Jh4R2U48GrOY5AZ3hAbNE="
+typstDeps = []
+description = "Styled headings and helpers for building a hierarchical index or binder — areas, categories, IDs, and notes. "
+license = [
+    "MIT",
+]
+
 [comozeidex."0.2.0"]
 url = "https://packages.typst.org/preview/comozeidex-0.2.0.tar.gz"
 hash = "sha256-m15IGCiMNYh378jk3s5cYMo9JVNyQuybraRp4FI067U="
@@ -10106,6 +10854,18 @@ license = [
     "MIT-0",
 ]
 
+[confy."0.1.1"]
+url = "https://packages.typst.org/preview/confy-0.1.1.tar.gz"
+hash = "sha256-RegNFpwuo8yNPLbCP9ngHpuiTnt+aJeh4hDjj0OnhjI="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Reusable confusion matrix renderer built on CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ODAncona/confy"
+
 [confy."0.1.0"]
 url = "https://packages.typst.org/preview/confy-0.1.0.tar.gz"
 hash = "sha256-YXaqkbSERTy8MXGWNSMFHloL5k1zdgz+5Kuss3vmJNY="
@@ -10118,6 +10878,36 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.4.2"]
+url = "https://packages.typst.org/preview/conic-toan-0.4.2.tar.gz"
+hash = "sha256-0FuXbNH3mka6A4jxi4OHvAnC9TzDUEg4jcLBMM5Rcd8="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.4.1"]
+url = "https://packages.typst.org/preview/conic-toan-0.4.1.tar.gz"
+hash = "sha256-NkIUnt9gQN4sTaNTR8TzNF12CWeU7CbNR6TFRGg/EVA="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.4.0"]
+url = "https://packages.typst.org/preview/conic-toan-0.4.0.tar.gz"
+hash = "sha256-ddlN9qXzuGsdyuyzQYkAxPBne4YL8mQrK0jZ3eDCETY="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conic-toan."0.3.9"]
 url = "https://packages.typst.org/preview/conic-toan-0.3.9.tar.gz"
 hash = "sha256-vD0H1tQJm6eS/8QMeE4grJCg82+rhr9jGI6HOD6Jy3Q="
@@ -10262,6 +11052,18 @@ license = [
 ]
 homepage = "https://github.com/eusebe/typst-contexture"
 
+[convenient-karnaughs."1.0.0"]
+url = "https://packages.typst.org/preview/convenient-karnaughs-1.0.0.tar.gz"
+hash = "sha256-Qx4Pg2pUDKUuVv7i2vA6osh90e38G+RibioRApzqmFM="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Drawing Karnaugh maps made convenient—with batteries included"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/p-98/convenient-karnaughs"
+
 [coordy."0.1.0"]
 url = "https://packages.typst.org/preview/coordy-0.1.0.tar.gz"
 hash = "sha256-t0IDYptiuwA9SjvsOTJ//qIvC+rPZ5RbnLWWgg385+Y="
@@ -10352,6 +11154,39 @@ license = [
 ]
 homepage = "https://github.com/kamack38/cram-snap"
 
+[credit-matrix."0.13.0"]
+url = "https://packages.typst.org/preview/credit-matrix-0.13.0.tar.gz"
+hash = "sha256-v0mjjhV8YCuiGuBK6FhIAPNYaOlkE/KlHp04HUgVSjM="
+typstDeps = []
+description = "Write CRediT author statements, role tables and heatmaps"
+license = [
+    "MIT",
+    "CC-BY-4.0",
+]
+homepage = "https://github.com/simonvanlierde/credit-matrix"
+
+[credit-matrix."0.12.0"]
+url = "https://packages.typst.org/preview/credit-matrix-0.12.0.tar.gz"
+hash = "sha256-p/h+MsAud6VD7gnuYqMI/SLOPpKlhZLfmcj1OPW/Cek="
+typstDeps = []
+description = "Write CRediT author statements, role tables and heatmaps"
+license = [
+    "MIT",
+    "CC-BY-4.0",
+]
+homepage = "https://github.com/simonvanlierde/credit-matrix"
+
+[credit-matrix."0.11.0"]
+url = "https://packages.typst.org/preview/credit-matrix-0.11.0.tar.gz"
+hash = "sha256-bO2SMmIpjbfBmKHRHwG0yQ5ai5g1/umRSPy+vt9jTIY="
+typstDeps = []
+description = "Write CRediT author statements, role tables and heatmaps"
+license = [
+    "MIT",
+    "CC-BY-4.0",
+]
+homepage = "https://github.com/simonvanlierde/credit-matrix"
+
 [crisp-cv."1.0.0"]
 url = "https://packages.typst.org/preview/crisp-cv-1.0.0.tar.gz"
 hash = "sha256-CycEpzial8zNU3b0NQDp89u9o1nHgxzB5gPHj/aOwN4="
@@ -10416,6 +11251,17 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-crudo"
 
+[csan."0.7.1"]
+url = "https://packages.typst.org/preview/csan-0.7.1.tar.gz"
+hash = "sha256-lN5Khg1k71hygjl/7VdDz/OWGIlgNQAF/PKlR+c56WI="
+typstDeps = []
+description = "Generate Cutter call numbers for library cataloging"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/veralvx/csan"
+
 [ctheorems."2.0.0"]
 url = "https://packages.typst.org/preview/ctheorems-2.0.0.tar.gz"
 hash = "sha256-yOY2CbL4n1EHCW7mxAq7Xl8TKBYYN14FwWFlw3FYfDg="
@@ -10714,6 +11560,30 @@ license = [
 ]
 homepage = "https://github.com/nathan-ed/typst-package-ctz-euclide"
 
+[ctz-interval."0.1.0"]
+url = "https://packages.typst.org/preview/ctz-interval-0.1.0.tar.gz"
+hash = "sha256-vxWhi1onU3PI6R9G38mEJ7c2b68YWH5rzgB43DWxajQ="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw intervals on a number line, after ProfLycee"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/amjmeyer/ctz-interval"
+
+[cubst."0.1.0"]
+url = "https://packages.typst.org/preview/cubst-0.1.0.tar.gz"
+hash = "sha256-Ld2spYuUxWmk7ioqxOUbVHElJafWMzr7pLPn1I3tfVk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw N*N Rubik's cubes, skewb, pyraminx, megaminx and Square-1 diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ANCuber/cubst"
+
 [cumcm-muban."0.4.0"]
 url = "https://packages.typst.org/preview/cumcm-muban-0.4.0.tar.gz"
 hash = "sha256-+fYW/GtAfmYMg7cO9I7qrTEVqWcOu+EFl5I4w2IOvSI="
@@ -10764,6 +11634,28 @@ license = [
 ]
 homepage = "https://github.com/a-kkiri/CUMCM-typst-template"
 
+[cupful."0.1.0"]
+url = "https://packages.typst.org/preview/cupful-0.1.0.tar.gz"
+hash = "sha256-zgoUQZ0LLwi4FwUdR+6+Mhl89juTDZrDRdKcEHyQjZg="
+typstDeps = []
+description = "Convert cup, tablespoon and teaspoon measures of common ingredients to grams in recipes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/theluckystrike/cupful"
+
+[cupst."0.1.0"]
+url = "https://packages.typst.org/preview/cupst-0.1.0.tar.gz"
+hash = "sha256-ZgIMKIVaZFs6ktYGbkah77FmxFfxZTGBb1/bXbYMB8k="
+typstDeps = [
+    "orchid_0_1_0",
+]
+description = "Journal article layout inspired by Cambridge University Press"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sun-jiao/cupst"
+
 [curli."0.1.0"]
 url = "https://packages.typst.org/preview/curli-0.1.0.tar.gz"
 hash = "sha256-4keObGQlLWVk5gX862jIzNrUwC/ML5lKNuzsGjzcaY8="
@@ -10956,6 +11848,16 @@ license = [
 ]
 homepage = "https://github.com/csimide/cuti"
 
+[cv-nikudanngo."0.1.0"]
+url = "https://packages.typst.org/preview/cv-nikudanngo-0.1.0.tar.gz"
+hash = "sha256-Ns+3IPN5K1WjMCIw2/CuvTPORvYtj2xKJC45rGWHzRs="
+typstDeps = []
+description = "Create a Japanese-style résumé (履歴書) in the standard format used for job applications in Japan"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nikudanngo/typst-ja-resume-template"
+
 [cv-soft-and-hard."0.1.0"]
 url = "https://packages.typst.org/preview/cv-soft-and-hard-0.1.0.tar.gz"
 hash = "sha256-mmOJjM+f4EfATDnGN7DgviAZkfJ4r+2XZHlr2GdSYGk="
@@ -11617,6 +12519,16 @@ license = [
 ]
 homepage = "https://github.com/micheledusi/Deckz"
 
+[deep-dish."0.1.0"]
+url = "https://packages.typst.org/preview/deep-dish-0.1.0.tar.gz"
+hash = "sha256-bgOVHn25b40F0JhZjaHLKpu2K8IgkEBcshMy8RJwHKg="
+typstDeps = []
+description = "Dictionary deep merge operations with customisable rules"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-deep-dish"
+
 [defined."0.1.0"]
 url = "https://packages.typst.org/preview/defined-0.1.0.tar.gz"
 hash = "sha256-4ON8im4nwdi8cydBmnwYRY7d8Qovu+X2+63G+Z8aEH4="
@@ -11757,6 +12669,16 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/definitely-not-tuw-thesis"
 
+[deixis."0.2.0"]
+url = "https://packages.typst.org/preview/deixis-0.2.0.tar.gz"
+hash = "sha256-XnMeiuR//Hbe11Mp3Ar6qdW9NKmSsHyg1fdE/O+zicQ="
+typstDeps = []
+description = "Typeset decoupled notes, connectors, and spatial highlights"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/typst-deixis"
+
 [deixis."0.1.1"]
 url = "https://packages.typst.org/preview/deixis-0.1.1.tar.gz"
 hash = "sha256-SKpRFOYAJFOvV6vmsCfqvPR6ZNKmQGG3R1Ofg5NEduU="
@@ -11916,6 +12838,48 @@ license = [
 ]
 homepage = "https://github.com/Xyndra/typst_dgs"
 
+[dh-sheets."0.1.0"]
+url = "https://packages.typst.org/preview/dh-sheets-0.1.0.tar.gz"
+hash = "sha256-GameRTfY7ZXVCiI0Z3cyzBRi64tg7MqLMe+WIb5G+JY="
+typstDeps = []
+description = "Create answer sheets for exams, purpose-built for Carneige Mellon Science Olympiad exams"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/Maimas2/answering-sheets"
+
+[dhbw-oderso."2.4.2"]
+url = "https://packages.typst.org/preview/dhbw-oderso-2.4.2.tar.gz"
+hash = "sha256-+aPZ2jcxze7GNEE7BK5GRWiJuefwnqTrajAe4jS8DTw="
+typstDeps = [
+    "codly_1_3_0",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+]
+description = "All kinds of theses at DHBW and IHK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dhbw-typst/oderso-template"
+
+[dhbw-oderso."2.4.1"]
+url = "https://packages.typst.org/preview/dhbw-oderso-2.4.1.tar.gz"
+hash = "sha256-v0o50Z9cg5s8fs7QwxlxVXkXemJC3jVGZZsRcikGsFg="
+typstDeps = [
+    "codly_1_3_0",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+]
+description = "All kinds of theses at DHBW and IHK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dhbw-typst/oderso-template"
+
 [dhbw-oderso."2.4.0"]
 url = "https://packages.typst.org/preview/dhbw-oderso-2.4.0.tar.gz"
 hash = "sha256-qlKEZ7vVY2nQujhkJlKe0aaTpR78tIhqVRtV11QxREw="
@@ -11964,6 +12928,16 @@ license = [
 ]
 homepage = "https://github.com/dhbw-typst/oderso-template"
 
+[diagraph."0.3.8"]
+url = "https://packages.typst.org/preview/diagraph-0.3.8.tar.gz"
+hash = "sha256-hMXadYMWsPXiDmSvG7mXry82oFivuDNlQcdHl1BluY8="
+typstDeps = []
+description = "Draw graphs with Graphviz. Use mathematical formulas as labels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/diagraph.git"
+
 [diagraph."0.3.7"]
 url = "https://packages.typst.org/preview/diagraph-0.3.7.tar.gz"
 hash = "sha256-6TnXXx0zQzZryH6L7Dh5EICe39sZM9la7OQc+wbWK6M="
@@ -12146,6 +13120,37 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/diagraph-layout.git"
 
+[dialtone-fax."0.1.0"]
+url = "https://packages.typst.org/preview/dialtone-fax-0.1.0.tar.gz"
+hash = "sha256-KQzYlox+abv0S9ZCQzg5zek45UGF+nuRvstOuavWhSg="
+typstDeps = []
+description = "Fax pages with a cover block, a type size floor and no shading"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/faxforagents/dialtone-fax"
+
+[diatypst."0.10.1"]
+url = "https://packages.typst.org/preview/diatypst-0.10.1.tar.gz"
+hash = "sha256-PBxddwMkASeM1U8dalkFVyCxjfM+imHaIaG0IoSVcRs="
+typstDeps = []
+description = "easy slides in typst - sensible defaults, easy syntax, well styled"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/skriptum/Diatypst"
+
+[diatypst."0.10.0"]
+url = "https://packages.typst.org/preview/diatypst-0.10.0.tar.gz"
+hash = "sha256-LF1ssI7YQUxjL7at16RHMrVucXo9Pazfjn5QhQ/IU08="
+typstDeps = []
+description = "easy slides in typst - sensible defaults, easy syntax, well styled"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/skriptum/Diatypst"
+
 [diatypst."0.9.3"]
 url = "https://packages.typst.org/preview/diatypst-0.9.3.tar.gz"
 hash = "sha256-2qE/ajmbf2qIS9RUGYhlmBnMDNLyIzuMW/1P7K+ZNuI="
@@ -12319,6 +13324,24 @@ license = [
 ]
 homepage = "https://github.com/ParaN3xus/digestify"
 
+[digidraw."0.9.4"]
+url = "https://packages.typst.org/preview/digidraw-0.9.4.tar.gz"
+hash = "sha256-C427e1097kPPw/O2Dvi4k2EuejffocXpJKcMwH4y6vA="
+typstDeps = [
+    "alertoni_1_0_0",
+    "cetz_0_5_2",
+    "chribel_1_2_0",
+    "cmarker_0_1_10",
+    "tableau-icons_0_347_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "Drawing digital timing diagrams with style and (almost all of) the WaveDrom syntax"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-digidraw"
+
 [digidraw."0.9.3"]
 url = "https://packages.typst.org/preview/digidraw-0.9.3.tar.gz"
 hash = "sha256-jkP0kbUblXRw7fCxJDy4QgM6X9i3MzvsqjMLZvxWQV8="
@@ -12402,6 +13425,30 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/dining-table"
 
+[dio."0.2.0"]
+url = "https://packages.typst.org/preview/dio-0.2.0.tar.gz"
+hash = "sha256-/K6+DXTAUDTuUVkGdCjBRkpK2RRUdFCnYn9tmp9abR4="
+typstDeps = []
+description = "Render draw.io diagrams with draw.io's own renderer"
+license = [
+    "MIT",
+    "Apache-2.0",
+    "Zlib",
+]
+homepage = "https://github.com/I-Azy-I/typst-dio"
+
+[dio."0.1.0"]
+url = "https://packages.typst.org/preview/dio-0.1.0.tar.gz"
+hash = "sha256-s7OVj9S0EaobqiAaf1TuFgR2x9dLiyDaVeHVqYNJNng="
+typstDeps = []
+description = "Render draw.io diagrams with draw.io's own renderer"
+license = [
+    "MIT",
+    "Apache-2.0",
+    "Zlib",
+]
+homepage = "https://github.com/I-Azy-I/typst-dio"
+
 [diorama."0.1.0"]
 url = "https://packages.typst.org/preview/diorama-0.1.0.tar.gz"
 hash = "sha256-TMf9bDeoybmLIm/3pq1JHAnLxbfxS7FoHe1EKsrhKRY="
@@ -12580,6 +13627,28 @@ license = [
     "MIT",
 ]
 
+[dorost."0.2.0"]
+url = "https://packages.typst.org/preview/dorost-0.2.0.tar.gz"
+hash = "sha256-f1mm1U7Rul4Q5rPL8z7pcVTGGWM0EI5a2QQAYTIirDE="
+typstDeps = []
+description = "Compose English, Persian, and mixed-script documents"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/alirezaopmc/dorost"
+
+[dorost."0.1.1"]
+url = "https://packages.typst.org/preview/dorost-0.1.1.tar.gz"
+hash = "sha256-ADMay3UF7R7DoOiFLuYmeXdyQBIVDx3Eut2aBrzp9bE="
+typstDeps = []
+description = "Compose English, Persian, and mixed-script documents"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/alirezaopmc/dorost"
+
 [dovenv."0.1.0"]
 url = "https://packages.typst.org/preview/dovenv-0.1.0.tar.gz"
 hash = "sha256-H0yY6dW6FwFTkTE6K8A0UmjSbPbIFuh+RH2ggD6JbZw="
@@ -12753,6 +13822,39 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-droplet"
 
+[dsek."0.1.0"]
+url = "https://packages.typst.org/preview/dsek-0.1.0.tar.gz"
+hash = "sha256-lEoFbUKrsB8GEp1IOnWAwTVHzx+aQqeSRLnqUcYGBzE="
+typstDeps = [
+    "datify_1_3_0",
+    "tidy_0_4_3",
+]
+description = "Document types for the D-guild's various documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dsek-LTH/dsek-typst"
+
+[dsviz."0.2.2"]
+url = "https://packages.typst.org/preview/dsviz-0.2.2.tar.gz"
+hash = "sha256-lncbg0aYJcfOx57o8PEiL/q7iGz7Ob8vyZ9E8TMyKiE="
+typstDeps = []
+description = "Draw data-structure and computer-systems diagrams from a compact text DSL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wesleyel/dsviz"
+
+[dsviz."0.1.0"]
+url = "https://packages.typst.org/preview/dsviz-0.1.0.tar.gz"
+hash = "sha256-FQyx+zsm4bGd6Q+sUwce6MIbvsspsZvE/PhGchNPbEA="
+typstDeps = []
+description = "Draw data-structure diagrams from a compact text DSL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wesleyel/dsviz"
+
 [dtree."0.1.1"]
 url = "https://packages.typst.org/preview/dtree-0.1.1.tar.gz"
 hash = "sha256-KTJ+Us6XVsZqcf8y2dKrDvtfwHKskg1Pxsd61UlbRBU="
@@ -12809,6 +13911,16 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/dvdtyp"
 
+[ea-nasir."0.1.1"]
+url = "https://packages.typst.org/preview/ea-nasir-0.1.1.tar.gz"
+hash = "sha256-QoMAEm8jl37hJPUEXjqvpjcXTWbDISfQh0qW/giWxfs="
+typstDeps = []
+description = "Plaintext accounting: manage accounts and transactions for multiple currencies and create reports from that. Parse and process beancount files"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/runjak/ea-nasir"
+
 [ea-nasir."0.1.0"]
 url = "https://packages.typst.org/preview/ea-nasir-0.1.0.tar.gz"
 hash = "sha256-en3SQAZoXD+ADdm4WUWYqb2n58mvEWNKtjEr5tQs3zg="
@@ -12819,6 +13931,23 @@ license = [
 ]
 homepage = "https://codeberg.org/runjak/ea-nasir"
 
+[earthrise-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/earthrise-thesis-0.1.0.tar.gz"
+hash = "sha256-DayyFaDvOB1o2tAx3QdZxWqBm+Bw04hoOrMl03FJbwE="
+typstDeps = [
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+    "glossarium_0_5_9",
+    "physica_0_9_5",
+    "subpar_0_2_2",
+    "zero_0_5_0",
+]
+description = "Doctoral thesis in print and digital editions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AndrejOrsula/earthrise_thesis_template"
+
 [easy-abi-ausarbeitung."0.1.0"]
 url = "https://packages.typst.org/preview/easy-abi-ausarbeitung-0.1.0.tar.gz"
 hash = "sha256-UyrNdnu35NxweUyly1fkIPsvtTdQzrTzs/yumkJ/YxA="
@@ -12829,6 +13958,30 @@ license = [
 ]
 homepage = "https://github.com/kn0kh/easy-abi-ausarbeitung"
 
+[easy-hgb-thesis."0.2.4"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.4.tar.gz"
+hash = "sha256-bdw5a9N3sXeohK6ymQvDHzst0iEjkYrq4X1wuIZNwvA="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
+[easy-hgb-thesis."0.2.3"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.3.tar.gz"
+hash = "sha256-cW6Ee5ggexpZNZYx4a7NYc/PkVSH673TgHnV5U4UZvI="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
 [easy-hgb-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/easy-hgb-thesis-0.2.2.tar.gz"
 hash = "sha256-B+2WG6Rw9ZNy+HvWPh5ludYhvtS+XNYHTvYEzcOdRFs="
@@ -12879,6 +14032,16 @@ license = [
 ]
 homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
 
+[easy-internship."0.1.0"]
+url = "https://packages.typst.org/preview/easy-internship-0.1.0.tar.gz"
+hash = "sha256-BAjkE+I5EM9pV3G2TbgF7bafck/8bxhbtnt8e2ILago="
+typstDeps = []
+description = "Internship and school reports with cover and logos"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/PierreLapolla/easy-internship"
+
 [easy-paper."0.2.2"]
 url = "https://packages.typst.org/preview/easy-paper-0.2.2.tar.gz"
 hash = "sha256-zt7ui+1b+4LeqPAFXb2SZ04guoOm+foITYnwEKPoWLs="
@@ -13082,6 +14245,18 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-echarm-package"
 
+[ecnu-math-hwk."0.1.1"]
+url = "https://packages.typst.org/preview/ecnu-math-hwk-0.1.1.tar.gz"
+hash = "sha256-VBsWhUSWdK7yR9CkeatHXyF0TobjJSAuNCuuhZZNJzw="
+typstDeps = [
+    "itemize_0_3_0",
+]
+description = "Mathematics homework at East China Normal University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
+
 [ecnu-math-hwk."0.1.0"]
 url = "https://packages.typst.org/preview/ecnu-math-hwk-0.1.0.tar.gz"
 hash = "sha256-HusKl6SfN0bnb5i52YMn/xonxwdy8sBpwFwHfOi5XeM="
@@ -13094,6 +14269,16 @@ license = [
 ]
 homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
 
+[econ-working-paper."0.6.1"]
+url = "https://packages.typst.org/preview/econ-working-paper-0.6.1.tar.gz"
+hash = "sha256-nLpfQfcs8CaJNBAliZnnYiZg426OjoDBxHOwFZHVcGc="
+typstDeps = []
+description = "Working-paper template for SSRN and social science manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/statzhero/econ-working-paper"
+
 [econ-working-paper."0.6.0"]
 url = "https://packages.typst.org/preview/econ-working-paper-0.6.0.tar.gz"
 hash = "sha256-7VvhSu2YsxbaLYhH80+bj8HB1SPAYyzKkPUbE7hCd9A="
@@ -13175,6 +14360,16 @@ license = [
     "MIT",
 ]
 
+[efilrst."0.4.0"]
+url = "https://packages.typst.org/preview/efilrst-0.4.0.tar.gz"
+hash = "sha256-23nEoyWDkcsBOkJHj0O0ndqLanjG+xtXJ9FHgkmXbjA="
+typstDeps = []
+description = "A simple referenceable list library"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jmigual/typst-efilrst"
+
 [efilrst."0.3.3"]
 url = "https://packages.typst.org/preview/efilrst-0.3.3.tar.gz"
 hash = "sha256-+qCadoEBFAPVKOsaZAoCugUMqqxmGoti4UCYxj+TJxg="
@@ -13276,6 +14471,20 @@ license = [
     "MIT",
 ]
 
+[eggs."0.10.0"]
+url = "https://packages.typst.org/preview/eggs-0.10.0.tar.gz"
+hash = "sha256-H0q4/NN8lAFw9YmWkyACfVMqX8C0VA9f5P1lc9FiylI="
+typstDeps = [
+    "elembic_1_1_1",
+    "headcount_0_1_1",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://sr.ht/~retroflexivity/eggs/"
+
 [eggs."0.9.0"]
 url = "https://packages.typst.org/preview/eggs-0.9.0.tar.gz"
 hash = "sha256-Tw4qQw/kFqrZAQ6kdOnybaBL2IadsQE8UUih9lOC1DI="
@@ -13842,6 +15051,18 @@ license = [
     "MIT",
 ]
 
+[elsevier-cas-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/elsevier-cas-unofficial-0.1.0.tar.gz"
+hash = "sha256-xwCwAWlGilfq/LaBVqR3Ymj6LiUJzBv6LkyEeT+fCes="
+typstDeps = []
+description = "Articles for Elsevier journals in the CAS layout"
+license = [
+    "MIT",
+    "MIT-0",
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/CarloLucibello/elsevier-cas.typ"
+
 [elsevier-replica."0.1.0"]
 url = "https://packages.typst.org/preview/elsevier-replica-0.1.0.tar.gz"
 hash = "sha256-o1IUljQZYsG07P89VYzDL0yAUu7Jv8jf19hNjPK7DEI="
@@ -13896,6 +15117,18 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[emergraph."0.1.0"]
+url = "https://packages.typst.org/preview/emergraph-0.1.0.tar.gz"
+hash = "sha256-oUpmg+OSV1T6Uxj++a6XPSaZj5kKIM2NP+VR2NrOSbc="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for H.T. Odum's Energy Systems Language blocks and diagrams"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/luciodias/emergraph"
+
 [endfield-doc."0.1.2"]
 url = "https://packages.typst.org/preview/endfield-doc-0.1.2.tar.gz"
 hash = "sha256-XeAR4WF1vTYe+x8Fk+Fmeyf5jRcNAbORWINadWBlqrM="
@@ -14012,6 +15245,17 @@ license = [
 ]
 homepage = "https://github.com/bkorecic/enunciado-facil-fcfm"
 
+[eorscope."0.1.1"]
+url = "https://packages.typst.org/preview/eorscope-0.1.1.tar.gz"
+hash = "sha256-pCGaeFphexrLyGk4WbbSawP0V9VBr6UABgPfqTScFzI="
+typstDeps = []
+description = "Statutory employer cost of an employee in 76 countries, with sources"
+license = [
+    "MIT",
+    "CC-BY-4.0",
+]
+homepage = "https://github.com/eorscope/eorscope-typst"
+
 [epsi-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/epsi-thesis-0.1.0.tar.gz"
 hash = "sha256-Oaaj9/z88YWw7wOaII+uKj9MUb2+IAXv0l8ui9K5rjk="
@@ -14282,6 +15526,21 @@ license = [
     "MIT",
 ]
 
+[ethz-iis-assignment."1.0.1"]
+url = "https://packages.typst.org/preview/ethz-iis-assignment-1.0.1.tar.gz"
+hash = "sha256-NqVuMV5X38gJI3TEenu4VZXRfyI9s/32QKppEvSjOfM="
+typstDeps = [
+    "cetz_0_5_2",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+    "timeliney_0_4_0",
+]
+description = "ETH Zurich IIS thesis assignment sheet template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-assignment."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-assignment-1.0.0.tar.gz"
 hash = "sha256-1igZuf92d5mG/JNbHrrvR7YhVYi8HQ0dNfHabfLC4ZI="
@@ -14297,6 +15556,21 @@ license = [
 ]
 homepage = "https://github.com/pulp-platform/iis-typst"
 
+[ethz-iis-dissertation."2.0.0"]
+url = "https://packages.typst.org/preview/ethz-iis-dissertation-2.0.0.tar.gz"
+hash = "sha256-7vDeoEFpjeLIAcj9bRvY2UkF8gz8h7SUhuPso3CSaTM="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_5_2",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+]
+description = "ETH Zurich IIS PhD dissertation template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-dissertation."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-dissertation-1.0.0.tar.gz"
 hash = "sha256-6Tbdh2ExFFc3J+FpfDOqThhQnNwmy4bQa3l6aF21lPU="
@@ -14312,6 +15586,23 @@ license = [
 ]
 homepage = "https://github.com/pulp-platform/iis-typst"
 
+[ethz-iis-research-plan."1.0.1"]
+url = "https://packages.typst.org/preview/ethz-iis-research-plan-1.0.1.tar.gz"
+hash = "sha256-nv/2OOqXzR0dVVqOt5YRO3F+ph6OJIvL9htEyjK6Skk="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+    "timeliney_0_4_0",
+]
+description = "ETH Zurich IIS PhD research plan template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-research-plan."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-research-plan-1.0.0.tar.gz"
 hash = "sha256-yXSad6eNFHoXEbxa0531bmA0M5Xq+fIj84Io5+c1QDQ="
@@ -14329,6 +15620,22 @@ license = [
 ]
 homepage = "https://github.com/pulp-platform/iis-typst"
 
+[ethz-iis-thesis."1.0.1"]
+url = "https://packages.typst.org/preview/ethz-iis-thesis-1.0.1.tar.gz"
+hash = "sha256-KYypXpwQZO/sDm3fw0FsCz8IpKmP7G1XMkGF0Xo9lM0="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_5_2",
+    "ethz-iis-thesis_1_0_0",
+    "finite_0_5_1",
+    "gentle-clues_1_3_1",
+]
+description = "ETH Zurich IIS thesis/semester project report template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [ethz-iis-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/ethz-iis-thesis-1.0.0.tar.gz"
 hash = "sha256-qbEtjNkWHNH8kCufq5L3nPSXJGYm8UtBcTkGxLzHHgc="
@@ -14380,6 +15687,17 @@ license = [
 ]
 homepage = "https://github.com/gmborjasb/euler-math"
 
+[exam-zh-next."0.1.0"]
+url = "https://packages.typst.org/preview/exam-zh-next-0.1.0.tar.gz"
+hash = "sha256-/PlLi3cM7RerF9GkIKYJSlxQyKMxiVUfuvueXNXWe+w="
+typstDeps = []
+description = "Chinese exam papers with student and teacher versions"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/pku-lemonade/exam-zh-next"
+
 [examify."0.1.2"]
 url = "https://packages.typst.org/preview/examify-0.1.2.tar.gz"
 hash = "sha256-QEiZEFgeMlVqMR0n9VujShiPUvS+NFwUsTlrbp/7pLU="
@@ -14483,6 +15801,45 @@ license = [
     "Unlicense",
 ]
 
+[examy."1.1.0"]
+url = "https://packages.typst.org/preview/examy-1.1.0.tar.gz"
+hash = "sha256-FhU+MjUr8c+R561jNmF3sQIY7xmO2hA+Wru7FVA4gu0="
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
+[examy."1.0.0"]
+url = "https://packages.typst.org/preview/examy-1.0.0.tar.gz"
+hash = "sha256-phAT/G1EnL65CObQd+PLiI6p3nEnQZ2n8RhJeCYno6o="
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
+[examy."0.4.0"]
+url = "https://packages.typst.org/preview/examy-0.4.0.tar.gz"
+hash = "sha256-f70EMvOFIqssuZMSNeNGC54ok5ktUDnGKLBn/pruGDQ="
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
 [examy."0.3.0"]
 url = "https://packages.typst.org/preview/examy-0.3.0.tar.gz"
 hash = "sha256-jy8RhOK84d7UBru+jyKPBFEDFxpduSh8ALDdwxlEXhI="
@@ -14519,6 +15876,35 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/exemel"
 
+[exercise-bank."0.8.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.8.0.tar.gz"
+hash = "sha256-4uhncG/48kjaDj+6VzzTMWtrNtg91XVy6P3PAdTqrhI="
+typstDeps = [
+    "beautitled_0_3_1",
+    "taskize_0_2_10",
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
+[exercise-bank."0.7.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.7.0.tar.gz"
+hash = "sha256-Wj5T0UWSvUUUWqlGsPK1yuSRwk78TNSmCk/uxV8Br+A="
+typstDeps = [
+    "beautitled_0_3_1",
+    "tiaoma_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.6.5"]
 url = "https://packages.typst.org/preview/exercise-bank-0.6.5.tar.gz"
 hash = "sha256-htkdFY6ofP8LoAGdKJCgH4T3G6+7Jzlj0+3qWTal3E0="
@@ -14718,6 +16104,36 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-xml-table-parser"
 
+[exp-cover-letter."0.1.0"]
+url = "https://packages.typst.org/preview/exp-cover-letter-0.1.0.tar.gz"
+hash = "sha256-MEuU0epKIeQoZz7FUhrBsL03okhr96ivEgrMvqjMNpo="
+typstDeps = []
+description = "Cover letter that matches an exp-resume header"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tahzeer/exp-cover-letter-template"
+
+[exp-resume."0.3.0"]
+url = "https://packages.typst.org/preview/exp-resume-0.3.0.tar.gz"
+hash = "sha256-axpHV2cSmZ0XKc8kxeFecu4CI2WyHTP/x5ta4rPLT7A="
+typstDeps = []
+description = "ATS-friendly resume with configurable sections and contact links"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tahzeer/exp-resume-template"
+
+[exp-resume."0.2.0"]
+url = "https://packages.typst.org/preview/exp-resume-0.2.0.tar.gz"
+hash = "sha256-c3srHzCaGccl305iiGT29MzxJODHiPd5HnVzJYG8wzA="
+typstDeps = []
+description = "ATS-friendly resume with configurable sections and contact links"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/tahzeer/exp-resume-template"
+
 [exp-resume."0.1.2"]
 url = "https://packages.typst.org/preview/exp-resume-0.1.2.tar.gz"
 hash = "sha256-w5nQbLaXfD+9+MEU0FlHy5e5OaDQwr0kdmCCpRtoLuc="
@@ -15105,6 +16521,20 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
+[faboxyst."0.3.0"]
+url = "https://packages.typst.org/preview/faboxyst-0.3.0.tar.gz"
+hash = "sha256-L63jYqERL4uhD06qVFnkSVpN8ErjVzxV22sOSMbQzkQ="
+typstDeps = [
+    "cetz_0_5_2",
+    "longops_0_2_0",
+    "nibart_0_3_0",
+]
+description = "Draw RTL-aware boxes, paper components, frames, and covers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/faboxyst"
+
 [faboxyst."0.1.0"]
 url = "https://packages.typst.org/preview/faboxyst-0.1.0.tar.gz"
 hash = "sha256-BYRznkgzngoaYoQC4INhuTEt09Uu6EoGVrlAyaMxDAk="
@@ -15158,6 +16588,18 @@ license = [
 ]
 homepage = "https://github.com/han190/fancy-affil"
 
+[fancy-cookbook."3.0.0"]
+url = "https://packages.typst.org/preview/fancy-cookbook-3.0.0.tar.gz"
+hash = "sha256-RIWK5vKogWEWUBsGq1cEXNeCwrLbyLywThgVmZUGUIk="
+typstDeps = [
+    "datify_1_3_0",
+]
+description = "Create simple recipe collections and cookbooks in color and your language"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ajrarn/fancy-cookbook"
+
 [fancy-cookbook."2.1.0"]
 url = "https://packages.typst.org/preview/fancy-cookbook-2.1.0.tar.gz"
 hash = "sha256-fku8Y/m2TJr3NjUA2TLkyqI8XrMLfPG66NilYMfuZAQ="
@@ -15202,6 +16644,36 @@ license = [
     "MIT-0",
 ]
 
+[fancy-uc3m-thesis."1.0.1"]
+url = "https://packages.typst.org/preview/fancy-uc3m-thesis-1.0.1.tar.gz"
+hash = "sha256-3zkY2FQlfGhmB6F5+Q09hNI8iOI4hkFWK0/ZD3fRmr0="
+typstDeps = [
+    "gantty_0_5_1",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor/master thesis template for Universidad Carlos III de Madrid"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/guluc3m/uc3m-thesis-typst"
+
+[fancy-uc3m-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/fancy-uc3m-thesis-1.0.0.tar.gz"
+hash = "sha256-ySRYN9OpkdGa+w88vkSaso/YhE7qYacyJu0huXJZhYs="
+typstDeps = [
+    "gantty_0_5_1",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor/master thesis template for Universidad Carlos III de Madrid"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/guluc3m/uc3m-thesis-typst"
+
 [fancy-units."0.1.1"]
 url = "https://packages.typst.org/preview/fancy-units-0.1.1.tar.gz"
 hash = "sha256-T5+jI23IzepSp4YHaPM4unZ547rvZieHmmYgjBz/ud0="
@@ -15234,6 +16706,22 @@ license = [
 ]
 homepage = "https://github.com/austinyu/fantastic-cv"
 
+[farfadet."0.2.0"]
+url = "https://packages.typst.org/preview/farfadet-0.2.0.tar.gz"
+hash = "sha256-wPy/HgV49+gxRwpMKQ5bmPdZ60/Dw/F5+j377FFBb08="
+typstDeps = [
+    "cetz_0_5_3",
+    "codly_2_0_0",
+    "ficons_0_1_0",
+    "wrap-it_0_1_1",
+]
+description = "Lay out French maths lessons, exercises and tests"
+license = [
+    "EUPL-1.2",
+    "MIT-0",
+]
+homepage = "https://forge.apps.education.fr/romaindeschamps/farfadet"
+
 [fast-layout."0.1.0"]
 url = "https://packages.typst.org/preview/fast-layout-0.1.0.tar.gz"
 hash = "sha256-L9FgtO7uuiRjRyfLchPwx3GBwNc4uv+qzslbuWwlkrY="
@@ -15288,6 +16776,40 @@ license = [
 ]
 homepage = "https://github.com/yangyuchenhahaha/-typst-"
 
+[fei-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/fei-thesis-1.0.0.tar.gz"
+hash = "sha256-LwpeKpH50K4jzbN4DVWNaykwKI/oef/EVmOBEOh9puU="
+typstDeps = [
+    "abbr_0_3_1",
+    "algorithmic_1_0_7",
+    "chemformula_0_1_3",
+    "mitex_0_2_7",
+    "numbly_0_1_0",
+    "physica_0_9_8",
+]
+description = "Official template for writing thesis on Slovak University of Technology in Bratislava Faculty of Electrical Engineering and Information Technology  (STU FEI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OskarMihalik/fei-thesis"
+
+[fei-thesis."0.0.8"]
+url = "https://packages.typst.org/preview/fei-thesis-0.0.8.tar.gz"
+hash = "sha256-5nZ01RW2dkV0qBFMYuSerAZMoHTCgaaqrb0sK9D5nFE="
+typstDeps = [
+    "abbr_0_3_1",
+    "algorithmic_1_0_7",
+    "chemformula_0_1_3",
+    "mitex_0_2_7",
+    "numbly_0_1_0",
+    "physica_0_9_8",
+]
+description = "Official template for writing thesis on Slovak University of Technology in Bratislava Faculty of Electrical Engineering and Information Technology  (STU FEI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OskarMihalik/fei-thesis"
+
 [fei-thesis."0.0.7"]
 url = "https://packages.typst.org/preview/fei-thesis-0.0.7.tar.gz"
 hash = "sha256-wZxs1Q9Qa8WexiGWTxcUk5/VuaaEbGK8R9CSaDbQEeM="
@@ -15825,6 +17347,16 @@ license = [
 ]
 homepage = "https://github.com/ykrem/fitch"
 
+[fittable."0.0.1"]
+url = "https://packages.typst.org/preview/fittable-0.0.1.tar.gz"
+hash = "sha256-c9gqh83LTYeE1DBtx7xprHxKhAfg8BoY9iZ4RALX4wA="
+typstDeps = []
+description = "Distribute leftover space into `auto` columns of a table or a grid"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ybbyoddfe/fittable"
+
 [flagada."1.0.1"]
 url = "https://packages.typst.org/preview/flagada-1.0.1.tar.gz"
 hash = "sha256-B9yP1QmuOLMYa8KM3bzNya4evE3XN7xIlWAJqUazyh4="
@@ -15899,6 +17431,18 @@ license = [
 ]
 homepage = "https://github.com/leiserfg/fleck"
 
+[fletcher."0.6.0"]
+url = "https://packages.typst.org/preview/fletcher-0.6.0.tar.gz"
+hash = "sha256-W4+ZdlAuyoyzr87tNdPY5YRmPJ59q44ySnPd1XBU1yE="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Draw diagrams with nodes and arrows"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fletcher-package/fletcher"
+
 [fletcher."0.5.8"]
 url = "https://packages.typst.org/preview/fletcher-0.5.8.tar.gz"
 hash = "sha256-kiqiNzFU4imhPnwzwV1bGgGfS3mZOo96JsKboA5yjtU="
@@ -16149,6 +17693,37 @@ license = [
 ]
 homepage = "https://github.com/Jollywatt/typst-fletcher"
 
+[flipside."0.2.1"]
+url = "https://packages.typst.org/preview/flipside-0.2.1.tar.gz"
+hash = "sha256-40OUZktGUK6w3PQbMHe7mV2sylFdREEmFNg5IPb7Q8g="
+typstDeps = []
+description = "Print double-sided flash cards that line up in duplex"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/ffasbend/flipside"
+
+[floe."0.2.2"]
+url = "https://packages.typst.org/preview/floe-0.2.2.tar.gz"
+hash = "sha256-AaIKPPi/9QQZxMXCi/kpobUZKVKoSEIIjwheU5TbBAw="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "hydra_0_6_1",
+    "lovelace_0_3_0",
+    "merman_0_1_0",
+    "physica_0_9_8",
+    "tablex_0_0_9",
+    "unify_0_7_0",
+    "zap_0_5_0",
+]
+description = "Universal 5-layer design system: tokenized primitives, equal-height layouts, multi-science chemistry/physics/plotting engines, pedagogical callouts, and master document presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SpanishSyntax/Floe"
+
 [flow."0.4.0"]
 url = "https://packages.typst.org/preview/flow-0.4.0.tar.gz"
 hash = "sha256-jVTngjp0l7q9mFzCs8IkegDPa8Z607XnFLcBOv1z9jU="
@@ -16747,6 +18322,16 @@ license = [
 ]
 homepage = "https://github.com/liuguangxi/fractusist"
 
+[frame-it."2.1.0"]
+url = "https://packages.typst.org/preview/frame-it-2.1.0.tar.gz"
+hash = "sha256-lHQyESgfi1dN0VI4XjGgwq2FUu98JE0j7qdpjuKb0Oo="
+typstDeps = []
+description = "Define theorems with seamless syntax and easy custom styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/marc-thieme/frame-it"
+
 [frame-it."2.0.0"]
 url = "https://packages.typst.org/preview/frame-it-2.0.0.tar.gz"
 hash = "sha256-YXkMw1kWlcKVnPlMiI5jRwhP2ezhT2qVSCvzYqHocsw="
@@ -16902,6 +18487,16 @@ license = [
 ]
 homepage = "https://github.com/Raphael-CV/frogst"
 
+[frosted-facts."0.1.0"]
+url = "https://packages.typst.org/preview/frosted-facts-0.1.0.tar.gz"
+hash = "sha256-J3jUFsckYMzdx+1Jo8rIigeylpR9fKvf3X/fnuv2TXA="
+typstDeps = []
+description = "US-style Nutrition Facts panels, per-100 g nutrition tables and Mifflin-St Jeor energy helpers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shipandsail/typst-frosted-facts"
+
 [fruitify."0.1.1"]
 url = "https://packages.typst.org/preview/fruitify-0.1.1.tar.gz"
 hash = "sha256-CEvzympelzWxXFudpn/7w1noPcfrq7RWUxcVHw+FqIs="
@@ -16956,6 +18551,16 @@ license = [
 ]
 homepage = "https://github.com/cetkovicaleksa/ftn77-thesis"
 
+[fubell."0.2.1"]
+url = "https://packages.typst.org/preview/fubell-0.2.1.tar.gz"
+hash = "sha256-4pCNaMw078iF18daKyQvuvgNY/N9eIX9GiJIzrL6c3s="
+typstDeps = []
+description = "Thesis template for National Taiwan University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/confusedkernel/fubell"
+
 [fubell."0.2.0"]
 url = "https://packages.typst.org/preview/fubell-0.2.0.tar.gz"
 hash = "sha256-BbMbetDQlpalUZ/FrGZf2yVz08KKoSc+uKrk/VWlmsE="
@@ -17033,6 +18638,16 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/typst-funarray"
 
+[functable."0.2.1"]
+url = "https://packages.typst.org/preview/functable-0.2.1.tar.gz"
+hash = "sha256-y9E0fcqFH66Xlgiam369PnDhxcycmJ8AFEdZCi3PFyQ="
+typstDeps = []
+description = "Sign, variation, and convexity tables in the French tkz-tab style, plus value tables (tableaux de valeurs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-functable"
+
 [functable."0.2.0"]
 url = "https://packages.typst.org/preview/functable-0.2.0.tar.gz"
 hash = "sha256-3prNOrse9JF0ljHXBjtDm32OmoXU/2k1pjcSx7kZyog="
@@ -17110,6 +18725,17 @@ license = [
 ]
 homepage = "https://github.com/Wallbreaker5th/fuzzy-cnoi-statement"
 
+[fy-docs-i18n."0.1.0"]
+url = "https://packages.typst.org/preview/fy-docs-i18n-0.1.0.tar.gz"
+hash = "sha256-yCHGHN1nprI2LjasuNozEpPGzQ0KD0lnpzSXglv9GyA="
+typstDeps = []
+description = "Query multilingual text with configurable language matching"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Fengyang-Conglomerate/fy-docs-typst-i18n"
+
 [fyrst-ru-labreport."0.1.0"]
 url = "https://packages.typst.org/preview/fyrst-ru-labreport-0.1.0.tar.gz"
 hash = "sha256-RC/HAKUic0fHniU1UNL4lsTmd9d+l+ZseEU7f4cVv+c="
@@ -17272,6 +18898,56 @@ license = [
 ]
 homepage = "https://github.com/MatheSchool/typst-g-exam"
 
+[gairm-import."1.0.0"]
+url = "https://packages.typst.org/preview/gairm-import-1.0.0.tar.gz"
+hash = "sha256-RVjuwuIkEsdkMpHUcm7BOb1A1bUWCe4OBG+wzySZ4QI="
+typstDeps = []
+description = "Validate JSON against a JSON Schema or a schema you build, and get typed values"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
+[gairm-import."0.13.0"]
+url = "https://packages.typst.org/preview/gairm-import-0.13.0.tar.gz"
+hash = "sha256-KU1gwidLIKyqMBA1SH7cWgJo7KYVqVjJ+kvu1tPMZAc="
+typstDeps = []
+description = "Validate JSON against a JSON Schema; JSON Resume built in"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
+[gairm-import."0.12.0"]
+url = "https://packages.typst.org/preview/gairm-import-0.12.0.tar.gz"
+hash = "sha256-AIpmSllRrRz+zqz7tbZmnFdzyYuYdCntp1iMAxcKShI="
+typstDeps = []
+description = "Validate JSON against a JSON Schema; JSON Resume built in"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
+[gairm-import."0.11.0"]
+url = "https://packages.typst.org/preview/gairm-import-0.11.0.tar.gz"
+hash = "sha256-vnPKH7yi94BQk4fGNVscs965CJ31jO34KnnU8sBBh5I="
+typstDeps = []
+description = "Validate JSON against a JSON Schema; JSON Resume built in"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
+[gairm-import."0.10.1"]
+url = "https://packages.typst.org/preview/gairm-import-0.10.1.tar.gz"
+hash = "sha256-18iSodS6ecmnAxclmoUJhEoz6cwu0i+tmo8xvVCjNuM="
+typstDeps = []
+description = "Parses and validates JSON against JSON Schema and returns a normalised dict; built-in support for JSON Resumes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
 [gairm-import."0.9.0"]
 url = "https://packages.typst.org/preview/gairm-import-0.9.0.tar.gz"
 hash = "sha256-2fDyhe6VcwX68bCOWYjZR9fuz2lKfOveJDj0kzyl5po="
@@ -17669,6 +19345,30 @@ license = [
 ]
 homepage = "https://github.com/apcamargo/genotypst"
 
+[gentle-clues."1.3.3"]
+url = "https://packages.typst.org/preview/gentle-clues-1.3.3.tar.gz"
+hash = "sha256-+cSRK98lJgzMpG3pJmEhyUyo14vg0/+IFN5BeJnyZzo="
+typstDeps = [
+    "linguify_0_5_0",
+]
+description = "A package to simply create and add some admonitions to your documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-gentle-clues"
+
+[gentle-clues."1.3.2"]
+url = "https://packages.typst.org/preview/gentle-clues-1.3.2.tar.gz"
+hash = "sha256-lbo1zfwAt2LfJ5d2F13iGy9SKlEtad1AwWhUxc1K5bQ="
+typstDeps = [
+    "linguify_0_5_0",
+]
+description = "A package to simply create and add some admonitions to your documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-gentle-clues"
+
 [gentle-clues."1.3.1"]
 url = "https://packages.typst.org/preview/gentle-clues-1.3.1.tar.gz"
 hash = "sha256-mPtaZ8EA96C3rUmUHuDwH2+4xYyjDqMO4GFzTxWrkT0="
@@ -18424,6 +20124,38 @@ license = [
 ]
 homepage = "https://github.com/rice8y/glotter"
 
+[gobanist."0.2.0"]
+url = "https://packages.typst.org/preview/gobanist-0.2.0.tar.gz"
+hash = "sha256-M5W/eMwjud7ZXGWziOwtK8s5HwIWqNI8v8Unx+WiVuA="
+typstDeps = []
+description = "Draw Go (baduk, weiqi) boards, game diagrams and tsumego problems, and read SGF files"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/gxono/gobanist"
+
+[gobanist."0.1.0"]
+url = "https://packages.typst.org/preview/gobanist-0.1.0.tar.gz"
+hash = "sha256-C9GllHnfsVS+xe+EDpqj5BHC4Cr3zFJjC2TYqj8s2bI="
+typstDeps = []
+description = "Draw Go (baduk, weiqi) boards, game diagrams and tsumego problems, and read SGF files"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/gxono/gobanist"
+
+[goldstitch."0.1.0"]
+url = "https://packages.typst.org/preview/goldstitch-0.1.0.tar.gz"
+hash = "sha256-PaRYHlfwGjQD0iuCyIsfFEOurmEUrVWHsUI+/s2dcss="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "Draw coupled-cluster Goldstone diagrams from compact notation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/robertodr/ccdiagrams"
+
 [golixp-resume-zh-cn."0.1.2"]
 url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.2.tar.gz"
 hash = "sha256-3FD3O8yoin37hSjQbS4BFtQY+po2Zd/ZhIo7l4wBBV4="
@@ -18656,6 +20388,18 @@ license = [
 ]
 homepage = "https://github.com/euwbah/graph-gen"
 
+[grayness."0.8.0"]
+url = "https://packages.typst.org/preview/grayness-0.8.0.tar.gz"
+hash = "sha256-pTTYhN7ISosBj1/jW96d81wthnZYM11W6okGDs/5KcE="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Simple image editing capabilities like converting to grayscale and cropping via a WASM plugin"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/grayness"
+
 [grayness."0.7.0"]
 url = "https://packages.typst.org/preview/grayness-0.7.0.tar.gz"
 hash = "sha256-F/JBSNRTGez4YNpcGjqOXbeXqAKtY6na9jASb+rbdRE="
@@ -18766,6 +20510,30 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-great-theorems"
 
+[gribouille."0.9.0"]
+url = "https://packages.typst.org/preview/gribouille-0.9.0.tar.gz"
+hash = "sha256-GL/M6vlUXm2lsawfK3Z/I6N0gJVhcUXyItsvcjgDcZQ="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
+[gribouille."0.8.0"]
+url = "https://packages.typst.org/preview/gribouille-0.8.0.tar.gz"
+hash = "sha256-nsu+h+DihZs2QJdRf0sGmfkVSS+F6uD3h+/CRDztUXQ="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
 [gribouille."0.7.0"]
 url = "https://packages.typst.org/preview/gribouille-0.7.0.tar.gz"
 hash = "sha256-e5IozoqtmitNcbvJ/oMNXC1ReY8Wjn7gKG4zO/Ffj/I="
@@ -19136,6 +20904,21 @@ license = [
 ]
 homepage = "https://github.com/chaoticgoodcomputing/typst-resume-starter"
 
+[guido."0.2.0"]
+url = "https://packages.typst.org/preview/guido-0.2.0.tar.gz"
+hash = "sha256-5dltbRuGQuj+/CLvdN8F/Wnm0jNkHyN2sD5mTjgP/G8="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "gentle-clues_1_3_1",
+    "hydra_0_6_3",
+]
+description = "An opinionated template for short guides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-guido"
+
 [guido."0.1.0"]
 url = "https://packages.typst.org/preview/guido-0.1.0.tar.gz"
 hash = "sha256-CppM7FpXyrZi7n6ioLaUjVcj3bRKiscMr7JkI2XhON0="
@@ -19189,6 +20972,18 @@ license = [
 ]
 homepage = "https://github.com/chengwu26/gzu-thesis-unofficial.git"
 
+[h-brs-thesis-unofficial."0.2.0"]
+url = "https://packages.typst.org/preview/h-brs-thesis-unofficial-0.2.0.tar.gz"
+hash = "sha256-GMb9qLqdT++VS5YWnRBzoQs2C3u0LkXbNW9onfG89yA="
+typstDeps = [
+    "abbr_0_3_1",
+]
+description = "Unofficial thesis template for Hochschule Bonn-Rhein-Sieg"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/geisterzeit/h-brs-thesis-unofficial"
+
 [h-brs-thesis-unofficial."0.1.2"]
 url = "https://packages.typst.org/preview/h-brs-thesis-unofficial-0.1.2.tar.gz"
 hash = "sha256-pZxrNLz0NhO2U11AsKQlA5lvt6yVLne9UwcFhgf+20w="
@@ -19246,6 +21041,16 @@ license = [
 ]
 homepage = "https://github.com/habaneraa/typst-resume-one-page"
 
+[hadronic-rirekisho."0.1.1"]
+url = "https://packages.typst.org/preview/hadronic-rirekisho-0.1.1.tar.gz"
+hash = "sha256-cx+09pRN7YCAIC1NvOXRWaWZBxnrKIJa6R1wwKDdesI="
+typstDeps = []
+description = "A template for a traditional Japanese rirekisho (履歴書) resume"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/yoshphys/typst-hadronic-rirekisho"
+
 [hadronic-rirekisho."0.1.0"]
 url = "https://packages.typst.org/preview/hadronic-rirekisho-0.1.0.tar.gz"
 hash = "sha256-+4c+9sofVK+0FasLNF+dEcxm1tku+cQ/utJpB821qqo="
@@ -19296,6 +21101,16 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/haita"
 
+[hallon."0.1.4"]
+url = "https://packages.typst.org/preview/hallon-0.1.4.tar.gz"
+hash = "sha256-BXNBh/xAaUJ1aW2voqkXciE5XPF1NRRmSg9fnH92Ecw="
+typstDeps = []
+description = "Subfigures, named references and other utility functions"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/hallon-typ"
+
 [hallon."0.1.3"]
 url = "https://packages.typst.org/preview/hallon-0.1.3.tar.gz"
 hash = "sha256-9kcl4hljULasqs0HIg3aRotQXLsnuFySehrROqCNOio="
@@ -20674,6 +22489,25 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-heroic"
 
+[hes-so-core."0.1.0"]
+url = "https://packages.typst.org/preview/hes-so-core-0.1.0.tar.gz"
+hash = "sha256-wKWOH0LB+lKtlVcc30LSkEZ+X9hArlWSR1jhsDbTUjo="
+typstDeps = [
+    "cheq_0_4_0",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_10",
+    "icu-datetime_0_2_2",
+    "mmdr_0_2_2",
+    "wordometer_0_1_6",
+]
+description = "Common library for most HES-SO templates and packages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HES-SO/Typst-HES-SO-core"
+
 [hetvid."0.2.1"]
 url = "https://packages.typst.org/preview/hetvid-0.2.1.tar.gz"
 hash = "sha256-LoEFGE9I+RvuqNMh1dgIGIncMKpttWAAZr2JoUqHhAc="
@@ -20799,6 +22633,50 @@ license = [
 ]
 homepage = "https://github.com/tcfollett/homework-template"
 
+[hortulus."0.1.2"]
+url = "https://packages.typst.org/preview/hortulus-0.1.2.tar.gz"
+hash = "sha256-V3whuKP9sVSAxDUQQk/Na42XacbDbUdacJ0YEQF+0+8="
+typstDeps = []
+description = "Watercolour flora and gilt ornaments grown in page margins"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Richard7987/hortulus"
+
+[hortulus."0.1.1"]
+url = "https://packages.typst.org/preview/hortulus-0.1.1.tar.gz"
+hash = "sha256-zaypeBMVQr1kEGQGXv74lBtZLjTEmzzQFG/AfV20OUg="
+typstDeps = []
+description = "Watercolour flora and gilt ornaments grown in page margins"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Richard7987/hortulus"
+
+[hortulus."0.1.0"]
+url = "https://packages.typst.org/preview/hortulus-0.1.0.tar.gz"
+hash = "sha256-avQBlECkb2FhS6LiTWe5ql9PD0OTTHDLNObIC2SEAqE="
+typstDeps = []
+description = "Watercolour flora and gilt ornaments grown in page margins"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Richard7987/hortulus"
+
+[hsmz-thesis-unofficial."0.4.0"]
+url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.4.0.tar.gz"
+hash = "sha256-VNJkZ+84mkNTEYHn4LWmP9lqf0VT+hu1Hr0DA5ueveo="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cheq_0_3_1",
+    "wordometer_0_1_6",
+]
+description = "Unofficial template for theses at Hochschule Mainz (HSMZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/PfurtschellerP/hsmz-thesis-template-typst"
+
 [hsmz-thesis-unofficial."0.3.0"]
 url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.3.0.tar.gz"
 hash = "sha256-UDRRyoaZUwvQ5p4U309e94AnQ3k4HD1whvx+xL91wWM="
@@ -21486,6 +23364,16 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/identified"
 
+[idraaak-step-cards."0.1.0"]
+url = "https://packages.typst.org/preview/idraaak-step-cards-0.1.0.tar.gz"
+hash = "sha256-CtSmBb6+Za+nE+ypONVjJMiCLR+bnZCdJqaZNYCre94="
+typstDeps = []
+description = "Illustrated instruction cards in Arabic or English"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/nedal-dev/idraaak-step-cards"
+
 [idwtet."0.3.0"]
 url = "https://packages.typst.org/preview/idwtet-0.3.0.tar.gz"
 hash = "sha256-EJpapwNV9RD50LXl0XBXsU8uF/NrR+uFCSBXb1lQ/10="
@@ -21664,6 +23552,18 @@ license = [
 ]
 homepage = "https://github.com/pammacdotnet/IJIMAI"
 
+[ilkman."0.1.0"]
+url = "https://packages.typst.org/preview/ilkman-0.1.0.tar.gz"
+hash = "sha256-9xZwsMcOV+FLogHH5HqxrtxDI20JVv0eFcnLVAkRICw="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Modular book and slide kit with one design language: im- components, palettes, generative covers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ilkermansur/ilkman"
+
 [illc-mol-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/illc-mol-thesis-0.2.0.tar.gz"
 hash = "sha256-aQisDHYRzCywWs1ayT5nRFO64F2bBPUJJgANhEGZSsk="
@@ -21716,6 +23616,16 @@ license = [
 ]
 homepage = "https://codeberg.org/foxy/illc-mol-thesis"
 
+[ilm."3.0.0"]
+url = "https://packages.typst.org/preview/ilm-3.0.0.tar.gz"
+hash = "sha256-3JBbnp1pK9aqmXyOk4BsRZwgueiaK+YJhNyUbo8IY9I="
+typstDeps = []
+description = "Versatile and minimal template for non-fiction writing. Ideal for class notes, reports, and books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/talal/ilm"
+
 [ilm."2.1.1"]
 url = "https://packages.typst.org/preview/ilm-2.1.1.tar.gz"
 hash = "sha256-Wg8FUKaysGXXMB/FiIAUMgaTM9yBtyD7hPtwXCERv7k="
@@ -22262,6 +24172,16 @@ license = [
 ]
 homepage = "https://github.com/euwbah/intextual"
 
+[intl-math."0.1.1"]
+url = "https://packages.typst.org/preview/intl-math-0.1.1.tar.gz"
+hash = "sha256-OYLxZdjQ3Wk36+vG/IdZ6vhKrka+JkSTu+fKKA+wi6s="
+typstDeps = []
+description = "Math operators that print in the document's language: you write sin(x) and it typesets sen(x) in Spanish, sin(x) in English. New languages can be added without forking"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/intl-math"
+
 [intl-math."0.1.0"]
 url = "https://packages.typst.org/preview/intl-math-0.1.0.tar.gz"
 hash = "sha256-+Kr75Uj7vdnuDOLGdOZlYQ5iW3/PoPDhG3fyc4di+CM="
@@ -22294,6 +24214,16 @@ license = [
 ]
 homepage = "https://github.com/ck3d/typst2commonmark"
 
+[invar."0.1.0"]
+url = "https://packages.typst.org/preview/invar-0.1.0.tar.gz"
+hash = "sha256-5WdSpM9cfefDA3crPXpB+SCsOWdGg+U17nfnabfTvDA="
+typstDeps = []
+description = "Precision invoices with expressive typography"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/haydn/invar"
+
 [invaria."0.2.0"]
 url = "https://packages.typst.org/preview/invaria-0.2.0.tar.gz"
 hash = "sha256-3HIT/a28XqsGOF1/0UQdPA3tCgk5/zsEISYgV2gKRRk="
@@ -22334,6 +24264,19 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.6.0"]
+url = "https://packages.typst.org/preview/invoice-pro-0.6.0.tar.gz"
+hash = "sha256-IGvvc98ZBvsvclN7mzVvfHBmR264XYKJCRiPbjdGYvk="
+typstDeps = [
+    "loom_0_1_1",
+    "sepay_0_1_1",
+]
+description = "Professional invoicing engine with ZUGFeRD/Factur-X e-invoicing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
 [invoice-pro."0.5.0"]
 url = "https://packages.typst.org/preview/invoice-pro-0.5.0.tar.gz"
 hash = "sha256-yCWN862DsD2N4SIGr+o2lC2x850P1i+GtrYNsfdJ/vA="
@@ -23264,6 +25207,30 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
 
+[itemize."0.3.1"]
+url = "https://packages.typst.org/preview/itemize-0.3.1.tar.gz"
+hash = "sha256-orS/BmsRQ36ndUrd3RIhqjHmid7wQjPWlIjVY0+3Evg="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "An easy way to customize enum and list"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tianyi-smile/itemize"
+
+[itemize."0.3.0"]
+url = "https://packages.typst.org/preview/itemize-0.3.0.tar.gz"
+hash = "sha256-h9i1p3AT/c04lPO+EFPRtHktf7yDcbWG41XNMT+yK88="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "An easy way to customize enum and list"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tianyi-smile/itemize"
+
 [itemize."0.2.0"]
 url = "https://packages.typst.org/preview/itemize-0.2.0.tar.gz"
 hash = "sha256-lpYFxvv5BT9M29CVn3GSDqBv3r3PAEpSR070caAcF7M="
@@ -23312,6 +25279,66 @@ license = [
 ]
 homepage = "https://github.com/tianyi-smile/itemize"
 
+[itemplate."1.0.0"]
+url = "https://packages.typst.org/preview/itemplate-1.0.0.tar.gz"
+hash = "sha256-rXA2awcbLqkkO/Rpc5jWIlJ+bbOL7+P4pxyLC/8+Jg4="
+typstDeps = []
+description = "A modern academic HTML documentation template with a numbered, collapsible sidebar and a responsive app shell"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
+[itemplate."0.9.0"]
+url = "https://packages.typst.org/preview/itemplate-0.9.0.tar.gz"
+hash = "sha256-28cxz3EvyfPs7Q+FTDCjvefid/uiuNU9iLlPEQYbyKw="
+typstDeps = []
+description = "A modern academic HTML documentation template with a numbered, collapsible sidebar and a responsive app shell"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
+[itemplate."0.8.0"]
+url = "https://packages.typst.org/preview/itemplate-0.8.0.tar.gz"
+hash = "sha256-AlENtCA2dsG5HbfAtDclDIluZ3Kx+VgcKYsGribDRn4="
+typstDeps = []
+description = "A modern academic HTML documentation template with a numbered, collapsible sidebar and a responsive app shell"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
+[itemplate."0.7.0"]
+url = "https://packages.typst.org/preview/itemplate-0.7.0.tar.gz"
+hash = "sha256-St63K7Hc0Ft27K2zKe38MJdVjsxeiqgW90j8rZsLxqg="
+typstDeps = []
+description = "A html template developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
+[itemplate."0.6.0"]
+url = "https://packages.typst.org/preview/itemplate-0.6.0.tar.gz"
+hash = "sha256-ImAzhWSY8e7rVoUXB6dydI1UbYkAj5PZEAD4SpBcMlU="
+typstDeps = []
+description = "A html template developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
+[itemplate."0.5.0"]
+url = "https://packages.typst.org/preview/itemplate-0.5.0.tar.gz"
+hash = "sha256-DJkikSnwAG0cECHjnYRbl/QgZmZs/l0SGYNJbQXL1yY="
+typstDeps = []
+description = "A html template developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/itemplate"
+
 [itemplate."0.1.5"]
 url = "https://packages.typst.org/preview/itemplate-0.1.5.tar.gz"
 hash = "sha256-vOwtu3QIdSvFi8m0R6yvmQ93TGtzkFfJ/Nqidy/X6O8="
@@ -23683,6 +25710,40 @@ license = [
 ]
 homepage = "https://github.com/mike-unk/jastylest-zh.git"
 
+[jiangcai-jufe-master-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/jiangcai-jufe-master-thesis-0.1.1.tar.gz"
+hash = "sha256-NtnC6r+ZhLqT+FFTTIREqSPJ2qD761f3B8vHbJUcDGs="
+typstDeps = [
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+    "kouhu_0_2_0",
+    "numblex_0_2_0",
+    "pointless-size_0_1_3",
+    "rexllent_0_4_1",
+]
+description = "江西财经大学硕士论文模板，jiangcai-jufe-master-thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MaxforCherubim/Jufe-master-thesis-Typst-template"
+
+[jiangcai-jufe-master-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/jiangcai-jufe-master-thesis-0.1.0.tar.gz"
+hash = "sha256-PAJgUR6vO2j0XmXZfVTFYs1+RytLd+JHk2qTJ99Yt/w="
+typstDeps = [
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+    "kouhu_0_2_0",
+    "numblex_0_2_0",
+    "pointless-size_0_1_3",
+    "rexllent_0_4_1",
+]
+description = "江西财经大学硕士论文模板，jiangcai-jufe-master-thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MaxforCherubim/Jufe-master-thesis-Typst-template"
+
 [jiexi."0.1.0"]
 url = "https://packages.typst.org/preview/jiexi-0.1.0.tar.gz"
 hash = "sha256-mUB6Xqe0nbSq7xYz6OWpvotNMNF9cPomXhg33V3zFGo="
@@ -23693,6 +25754,19 @@ license = [
 ]
 homepage = "https://github.com/Void-Skeleton/jiexi"
 
+[jilid."0.2.0"]
+url = "https://packages.typst.org/preview/jilid-0.2.0.tar.gz"
+hash = "sha256-V1e5EQE3x+wZJJBE1jI7k1HYnUp28nW/tbmTst+VvPk="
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
 [jilid."0.1.0"]
 url = "https://packages.typst.org/preview/jilid-0.1.0.tar.gz"
 hash = "sha256-Azx5xwjcKzG4Ea7CvO8wtgGiUqE79xLI/tj4ASeCbWU="
@@ -24039,6 +26113,26 @@ license = [
     "MIT",
 ]
 
+[jxl-loader."0.5.1"]
+url = "https://packages.typst.org/preview/jxl-loader-0.5.1.tar.gz"
+hash = "sha256-Y0voTjojXOXwTtNrnAfH/S9lOj7BvkTPG/X3Ecal4no="
+typstDeps = []
+description = "JPEG XL (JXL) decoder and loader"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/frabera/jxltypst"
+
+[jxl-loader."0.5.0"]
+url = "https://packages.typst.org/preview/jxl-loader-0.5.0.tar.gz"
+hash = "sha256-9xITC4phn7Clb4NMTPGQ3XBU4x2adLnoiTvFG66R990="
+typstDeps = []
+description = "JPEG XL (JXL) decoder and loader"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/frabera/jxltypst"
+
 [jxl-loader."0.4.0"]
 url = "https://packages.typst.org/preview/jxl-loader-0.4.0.tar.gz"
 hash = "sha256-4qF3mIGLWfz4Ij/bcrLkH1DVUgvMpGkmNMIQ1sIwE7A="
@@ -24109,6 +26203,30 @@ license = [
 ]
 homepage = "https://github.com/derekchai/typst-karnaugh-map"
 
+[kalt."0.1.2"]
+url = "https://packages.typst.org/preview/kalt-0.1.2.tar.gz"
+hash = "sha256-bV2Cig/YCfxK/TQBJa6nDNXf4k9JjichQMf6IygaPTc="
+typstDeps = [
+    "sertyp_0_1_5",
+]
+description = "Calculate arithmetic, complex numbers, vectors, and matrices with native syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/kalt"
+
+[kalt."0.1.1"]
+url = "https://packages.typst.org/preview/kalt-0.1.1.tar.gz"
+hash = "sha256-zlQDCOdSsAVG4/pIrkhdg5dkvvQR/QSmjexHnkP26VA="
+typstDeps = [
+    "sertyp_0_1_5",
+]
+description = "nested equation evaluation without limits"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/kalt"
+
 [kalt."0.1.0"]
 url = "https://packages.typst.org/preview/kalt-0.1.0.tar.gz"
 hash = "sha256-iRJWxyCJk3A9rE+O8wHI57k3qJYgDWTNs1Q5o0N1la0="
@@ -24121,6 +26239,36 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/kalt"
 
+[kamk-thesis."0.0.4"]
+url = "https://packages.typst.org/preview/kamk-thesis-0.0.4.tar.gz"
+hash = "sha256-6rqUTBGSaYinXE0L3PCGanwsl1tITeQ7niid5RMm/h0="
+typstDeps = []
+description = "Thesis for Kajaani University of Applied Sciences (KAMK"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sourander/kamk-thesis-typst"
+
+[kamk-thesis."0.0.3"]
+url = "https://packages.typst.org/preview/kamk-thesis-0.0.3.tar.gz"
+hash = "sha256-HGTmdmg1vPLC/Mdt948zHK5dA1H3UCcNqpYi+I/mIHc="
+typstDeps = []
+description = "Thesis for Kajaani University of Applied Sciences (KAMK"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sourander/kamk-thesis-typst"
+
+[kamk-thesis."0.0.2"]
+url = "https://packages.typst.org/preview/kamk-thesis-0.0.2.tar.gz"
+hash = "sha256-jgq0y/JaofpLZ+5yVPg9q4g2LCr/x+9vtQ8rdWfb7d4="
+typstDeps = []
+description = "Thesis for Kajaani University of Applied Sciences (KAMK"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sourander/kamk-thesis-typst"
+
 [kamk-thesis."0.0.1"]
 url = "https://packages.typst.org/preview/kamk-thesis-0.0.1.tar.gz"
 hash = "sha256-/eJkgrN+V/UcJqHRgOC8+z9BYpYHkahdEG2x//c4Zyk="
@@ -24161,6 +26309,18 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/kantan"
 
+[karnaugh-express."1.0.0"]
+url = "https://packages.typst.org/preview/karnaugh-express-1.0.0.tar.gz"
+hash = "sha256-3Z5f6WNGqo3m9k4SJ7czbRtGS7T3BjSaoMgPWfM71+E="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "A package for creating highly customizable karnaugh maps"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/uzzlius/typst-karnaugh-express"
+
 [karnaugh-express."0.1.1"]
 url = "https://packages.typst.org/preview/karnaugh-express-0.1.1.tar.gz"
 hash = "sha256-UjYw8ikCcHcjdeacCFpKwIWNNtUBCsEvWdO6DPtF2YY="
@@ -24255,6 +26415,26 @@ license = [
 ]
 homepage = "https://github.com/williambdean/keepsake"
 
+[keisen."0.2.0"]
+url = "https://packages.typst.org/preview/keisen-0.2.0.tar.gz"
+hash = "sha256-nktki8j2qOIuzdre8y4T6PCXZ2zQ14YVp7FP/7t2lTM="
+typstDeps = []
+description = "Create elegant display tables from tabular data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/keisen"
+
+[keisen."0.1.0"]
+url = "https://packages.typst.org/preview/keisen-0.1.0.tar.gz"
+hash = "sha256-wIzbuVJ5bHhfCS+2x/I4KogD4Zm9Oj/lH2FKlHJoUzU="
+typstDeps = []
+description = "Create elegant display tables from tabular data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/keisen"
+
 [keyle."0.4.0"]
 url = "https://packages.typst.org/preview/keyle-0.4.0.tar.gz"
 hash = "sha256-K8chDewNytta/ogD+ymBIuBPGZQ3RfxiZCIP5xY90t4="
@@ -24342,6 +26522,26 @@ license = [
     "MIT",
 ]
 
+[kinetic-kit."0.2.2"]
+url = "https://packages.typst.org/preview/kinetic-kit-0.2.2.tar.gz"
+hash = "sha256-T4/ZWFAasRI6NKPJt98cwibPym7FXx7j+3hntwL3KkM="
+typstDeps = []
+description = "Doctoral thesis published through KIT Scientific Publishing"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ll-nick/kinetic-kit"
+
+[kinetic-kit."0.2.1"]
+url = "https://packages.typst.org/preview/kinetic-kit-0.2.1.tar.gz"
+hash = "sha256-USSW7JREvOjir3Thigszgwg8Bzk/pqLCHSRsARj12t0="
+typstDeps = []
+description = "Doctoral thesis published through KIT Scientific Publishing"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ll-nick/kinetic-kit"
+
 [kinetic-kit."0.1.1"]
 url = "https://packages.typst.org/preview/kinetic-kit-0.1.1.tar.gz"
 hash = "sha256-GxJubl3zVF+Pm6i5zZPlYcQ4WRHc+0Ih/qwjhP9HbJU="
@@ -24376,6 +26576,16 @@ license = [
 ]
 homepage = "https://github.com/aualbert/kino"
 
+[kip."0.2.0"]
+url = "https://packages.typst.org/preview/kip-0.2.0.tar.gz"
+hash = "sha256-MM9NBLSeNCFxgdM2waqfBSXyINB90neXHOJtqnRq07Y="
+typstDeps = []
+description = "Render diagrams written in Pikchr, a PIC-like markup language, as SVG"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ragtux/kip"
+
 [kip."0.1.0"]
 url = "https://packages.typst.org/preview/kip-0.1.0.tar.gz"
 hash = "sha256-NSCF5pfu723hckSAF9wzu3GCPTOKfBDijj8k4wr49C8="
@@ -24483,6 +26693,16 @@ license = [
     "MIT",
 ]
 
+[komet."0.3.0"]
+url = "https://packages.typst.org/preview/komet-0.3.0.tar.gz"
+hash = "sha256-9EDMvqYwPEXwvleS9SrM3VtSMYGEFZ+qr+l3TWzcHmw="
+typstDeps = []
+description = "Selected high-performance computations for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/komet"
+
 [komet."0.2.0"]
 url = "https://packages.typst.org/preview/komet-0.2.0.tar.gz"
 hash = "sha256-eLYkNvp62q+uDynm5pmvqukuLyMnJ92Uh5DF/tRqRsY="
@@ -24829,6 +27049,31 @@ license = [
 ]
 homepage = "https://github.com/lace-wing/lacy-ubc-math-project"
 
+[lagom-eit-lth."0.1.0"]
+url = "https://packages.typst.org/preview/lagom-eit-lth-0.1.0.tar.gz"
+hash = "sha256-MtRXukVQ6m92nQo23PN6qyOy6p7+0Buf/G+oSOuhJhs="
+typstDeps = [
+    "droplet_0_3_1",
+    "gantty_0_5_1",
+    "wordometer_0_1_6",
+]
+description = "Unofficial thesis for degree projects at Electrical and information technology at Lund University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/EkholmCodes/novel-eit-lth-typst"
+
+[lambda."0.1.1"]
+url = "https://packages.typst.org/preview/lambda-0.1.1.tar.gz"
+hash = "sha256-xOdRZ8EYnrL0lKyFfWEAAHt0t4umM4O9JuLCy/wgm2E="
+typstDeps = [
+    "abbr_0_3_1",
+]
+description = "A clean two-column scientific thesis and article template with an optional cover page, title block, abstract, and table of contents"
+license = [
+    "MIT",
+]
+
 [lambda."0.1.0"]
 url = "https://packages.typst.org/preview/lambda-0.1.0.tar.gz"
 hash = "sha256-jBcn3HIFsa8b3YVMGW1OZntkYkk8q0z6Znv0OmPbik8="
@@ -24840,6 +27085,18 @@ license = [
     "MIT",
 ]
 
+[lambda-notes."0.1.1"]
+url = "https://packages.typst.org/preview/lambda-notes-0.1.1.tar.gz"
+hash = "sha256-IZf9XuEWYHFzMAGrD9xxd4heXiwFxSxbqEEsRb2E9DA="
+typstDeps = [
+    "algorithmic_1_0_7",
+]
+description = "Clean template for university computer science notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cecco25/lambda-notes"
+
 [lambda-notes."0.1.0"]
 url = "https://packages.typst.org/preview/lambda-notes-0.1.0.tar.gz"
 hash = "sha256-l1XfczX5GgOCNd2lFnIuvPSg5a9v7EGswLHEFs+C6sY="
@@ -25118,6 +27375,36 @@ license = [
 ]
 homepage = "https://github.com/jorgexbeta/latexlike-report.git"
 
+[latexy-book."0.0.4"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.4.tar.gz"
+hash = "sha256-uDBgpupqRIOvt4fDejw/mX45/rEL9Swpb6UNBG2cBQg="
+typstDeps = []
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
+[latexy-book."0.0.3"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.3.tar.gz"
+hash = "sha256-EHfhHbUMdoH8KneCYeDSdQ1tPkxfDWLDANAZ7pxAh+g="
+typstDeps = []
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
+[latexy-book."0.0.2"]
+url = "https://packages.typst.org/preview/latexy-book-0.0.2.tar.gz"
+hash = "sha256-oYxNfAxS24+p5m4D6FjsqNxOooAMpB2YPNdJUTbbkpQ="
+typstDeps = []
+description = "A LaTeX-style book template: part/chapter/section structure, frontmatter/mainmatter/appendix/backmatter, theorem environments, subfigures, and citations"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/maobin-xu/latexy-book"
+
 [latexy-book."0.0.1"]
 url = "https://packages.typst.org/preview/latexy-book-0.0.1.tar.gz"
 hash = "sha256-BmDzuxryIFVOc4UweLOWuIo7jGEz2mPVxAyGX2TwYQ8="
@@ -25417,6 +27704,24 @@ license = [
 ]
 homepage = "https://github.com/LordBlacky/leonux"
 
+[letmeout."0.2.0"]
+url = "https://packages.typst.org/preview/letmeout-0.2.0.tar.gz"
+hash = "sha256-fL9qJgi7sb60JhyNzj/ga1mjUfAgAterPbXLI16t6z0="
+typstDeps = []
+description = "Bridges document layouts to HTML while preserving paged output"
+license = [
+    "MIT",
+]
+
+[letmeout."0.1.0"]
+url = "https://packages.typst.org/preview/letmeout-0.1.0.tar.gz"
+hash = "sha256-Q2WU6xv7Qq6N5INEs8LC7WlHYYiLn5bp4HBDb4c0+0A="
+typstDeps = []
+description = "Bridges document layouts to HTML while preserving paged output"
+license = [
+    "MIT",
+]
+
 [lets-go."0.1.0"]
 url = "https://packages.typst.org/preview/lets-go-0.1.0.tar.gz"
 hash = "sha256-j2s/szII6HdC5v2fU/GLIetLkm2+ftuT6EIP3Vy0u+Y="
@@ -25714,6 +28019,16 @@ license = [
     "MIT-0",
 ]
 
+[ling-handout."0.1.0"]
+url = "https://packages.typst.org/preview/ling-handout-0.1.0.tar.gz"
+hash = "sha256-uRshDwYSKCUshGaDpExCVBhVu+kiv292xdupm6XB7+8="
+typstDeps = []
+description = "Linguistics handouts with continuously numbered examples"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/tgj5/ling-handout"
+
 [lingotree."1.0.0"]
 url = "https://packages.typst.org/preview/lingotree-1.0.0.tar.gz"
 hash = "sha256-4y7QptYL3dM4Za4/Iv35X1Ofavyf0QC211a8gRaMHUU="
@@ -25926,6 +28241,36 @@ license = [
     "MIT",
 ]
 
+[longops."0.2.2"]
+url = "https://packages.typst.org/preview/longops-0.2.2.tar.gz"
+hash = "sha256-9JRLiU2jDdfsIrTR52ZBtYNcNqgKsFt7r9EwhhoCUwM="
+typstDeps = [
+    "cetz_0_4_2",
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
+[longops."0.2.1"]
+url = "https://packages.typst.org/preview/longops-0.2.1.tar.gz"
+hash = "sha256-5aT1H0+5eoa2qaPCrP3HKoHmP9wtC2ccSiy/pehxNJY="
+typstDeps = [
+    "cetz_0_4_2",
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
 [longops."0.2.0"]
 url = "https://packages.typst.org/preview/longops-0.2.0.tar.gz"
 hash = "sha256-AWVcdjJ1qfLmwRiWzU/Y0fjkArr1VkX12aSO+lIgXgU="
@@ -25968,6 +28313,26 @@ license = [
 ]
 homepage = "https://github.com/Akilon27/longops"
 
+[lookscanned."0.2.0"]
+url = "https://packages.typst.org/preview/lookscanned-0.2.0.tar.gz"
+hash = "sha256-1HntD3RNW9xRxpI8Yy/m2CKVmsl5U0prjIGYh89R/IA="
+typstDeps = []
+description = "Make documents look scanned, photocopied, faxed or typewritten, powered by WASM"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/kornstein/lookscanned"
+
+[lookscanned."0.1.0"]
+url = "https://packages.typst.org/preview/lookscanned-0.1.0.tar.gz"
+hash = "sha256-UmNA31xTNa4wdj9AdlwZcC0HgTsRmxDiRTjO8nmOrU8="
+typstDeps = []
+description = "Make documents look scanned, photocopied, faxed or typewritten, powered by WASM"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/kornstein/lookscanned"
+
 [loom."0.1.1"]
 url = "https://packages.typst.org/preview/loom-0.1.1.tar.gz"
 hash = "sha256-VW1jJF9OtFQ01ZERhZiVETEU+Dkx7mPWy8I/OLHPhJ8="
@@ -26028,6 +28393,81 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/lovelace"
 
+[ls3-uni-stuttgart-dissertation."0.1.1"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-dissertation-0.1.1.tar.gz"
+hash = "sha256-s87ZQcO6MGj9GzEsKFHdTAjmCsjZU4GNlwaJk7V60Ks="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Doctoral dissertation at LS3, University of Stuttgart, as A4 manuscript or A5 print"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
+[ls3-uni-stuttgart-dissertation."0.1.0"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-dissertation-0.1.0.tar.gz"
+hash = "sha256-9FoA4qOraHZbtK/IEEWpp2Kmn69Pjf8BUs2Xwd69uoM="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Doctoral dissertation at LS3, University of Stuttgart, as A4 manuscript or A5 print"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
+[ls3-uni-stuttgart-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-thesis-0.1.2.tar.gz"
+hash = "sha256-djUZx6nN7WUUGDgdLtYzj6aWTHAMWqISzDJydmlz5Jw="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Bachelor's or master's thesis at LS3, University of Stuttgart"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
+[ls3-uni-stuttgart-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-thesis-0.1.1.tar.gz"
+hash = "sha256-I4ac+0sSjALrStu7GdkzZLg2y4BE2ErS44UCstaUtYE="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Bachelor's or master's thesis at LS3, University of Stuttgart"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
+[ls3-uni-stuttgart-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ls3-uni-stuttgart-thesis-0.1.0.tar.gz"
+hash = "sha256-+8QnMMcIMFvUaG2e0k44BM2lQaiEwd8aaPGIIo5qK3M="
+typstDeps = [
+    "abbr_0_3_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Bachelor's or master's thesis at LS3, University of Stuttgart"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/LS3-university-of-stuttgart/ls3-typst-templates-public"
+
 [lucide."0.1.0"]
 url = "https://packages.typst.org/preview/lucide-0.1.0.tar.gz"
 hash = "sha256-Fs1wvkkDr6iYZrwOFcJI+J/vEv05SqM8e5YgdGqPez8="
@@ -26277,6 +28717,16 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-book-style."1.0.1"]
+url = "https://packages.typst.org/preview/malos-book-style-1.0.1.tar.gz"
+hash = "sha256-1CHsGAb1iek5ErVTMSt2o/tf95wPeXg6lIOA0XfT3p8="
+typstDeps = []
+description = "A book template based on Malo's Presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-book-style"
+
 [malos-book-style."1.0.0"]
 url = "https://packages.typst.org/preview/malos-book-style-1.0.0.tar.gz"
 hash = "sha256-zvDIJuhtHJOhQleTEyO01/AV/zdt+4oKz7nObjI2e44="
@@ -26683,6 +29133,16 @@ license = [
 ]
 homepage = "https://github.com/senaalem/ISMIN_reports_template"
 
+[maquette."0.2.0"]
+url = "https://packages.typst.org/preview/maquette-0.2.0.tar.gz"
+hash = "sha256-HAQBjVIJG8dARb9YHOJxSDjy4MlKoHhVqcc6JSaJCUs="
+typstDeps = []
+description = "Render 3D models (PLY, STL, OBJ) as SVG or PNG images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette"
+
 [maquette."0.1.3"]
 url = "https://packages.typst.org/preview/maquette-0.1.3.tar.gz"
 hash = "sha256-clDkF011l2KyOGnuaWCi3p4cGHlZktiLkkC18XKCDJw="
@@ -26722,6 +29182,26 @@ license = [
     "MIT",
 ]
 
+[maquette-gltf."0.1.0"]
+url = "https://packages.typst.org/preview/maquette-gltf-0.1.0.tar.gz"
+hash = "sha256-+ePHHWo7YeNEcGFEJLLBxTmaFWpS6pZxLTElRSyI3dY="
+typstDeps = []
+description = "Render glTF 2.0 assets (.gltf / .glb) as raster images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette/tree/master/crates/maquette-gltf"
+
+[maquette-scad."0.1.0"]
+url = "https://packages.typst.org/preview/maquette-scad-0.1.0.tar.gz"
+hash = "sha256-dgtp542cnQOTOv5lVyyWZ8zUyJu7XhiwLw7fj+V+3Ds="
+typstDeps = []
+description = "Render OpenSCAD (.scad) models"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/bernsteining/maquette/tree/master/crates/maquette-scad"
+
 [marge."0.1.0"]
 url = "https://packages.typst.org/preview/marge-0.1.0.tar.gz"
 hash = "sha256-Vasq7cVjsSXn4xoqTN0gly+i5bZZV6bxOAjFVqkaQ2E="
@@ -26862,6 +29342,26 @@ license = [
 ]
 homepage = "https://github.com/krisjdev/university-of-lincoln-thesis"
 
+[marius-dhbw-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/marius-dhbw-thesis-0.3.0.tar.gz"
+hash = "sha256-V/xETsnvCKvSINtq6uUI5x740RIMy5AtBlzQkf1opRw="
+typstDeps = []
+description = "A configurable template for academic theses at DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mariusschermann/marius-dhbw-thesis"
+
+[marius-dhbw-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/marius-dhbw-thesis-0.2.0.tar.gz"
+hash = "sha256-h44gI7uNUGZSyFF/0dXkUx4FUAn2U434MJRMjLvkSBM="
+typstDeps = []
+description = "A configurable template for academic theses at DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mariusschermann/marius-dhbw-thesis"
+
 [marius-dhbw-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/marius-dhbw-thesis-0.1.0.tar.gz"
 hash = "sha256-cwcV7kRhyqYupKUzLkz3hMDGGIyBz7J1ubAGcN+TSRg="
@@ -26908,6 +29408,27 @@ license = [
 ]
 homepage = "https://github.com/cskeeters/typst-markly"
 
+[master-piece-ntnu."0.3.1"]
+url = "https://packages.typst.org/preview/master-piece-ntnu-0.3.1.tar.gz"
+hash = "sha256-efS4PS6ToG7Kv4sJxTgKTodytiXNNLC9WFWqFBSb0Mw="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_1",
+    "equate_0_3_3",
+    "glossarium_0_5_10",
+    "headcount_0_1_1",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+    "tiptoe_0_4_0",
+    "valkyrie_0_2_2",
+]
+description = "Unofficial thesis template for NTNU"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/Th3o4oR/master-piece-ntnu"
+
 [master-piece-ntnu."0.3.0"]
 url = "https://packages.typst.org/preview/master-piece-ntnu-0.3.0.tar.gz"
 hash = "sha256-9uJWPuYQM+d+EfuHShrFyapr6ZKIwt3o9uFx1NbkhnI="
@@ -26929,6 +29450,18 @@ license = [
 ]
 homepage = "https://github.com/Th3o4oR/master-piece-ntnu"
 
+[mastermind."0.3.0"]
+url = "https://packages.typst.org/preview/mastermind-0.3.0.tar.gz"
+hash = "sha256-2kl0KQAFFqjgiC4wio+qdlLB7bX2X3bafpnI0bvTCc0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw UML class diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/zani.manuel328/mastermind"
+
 [mastermind."0.2.1"]
 url = "https://packages.typst.org/preview/mastermind-0.2.1.tar.gz"
 hash = "sha256-O/89T5un7WSCHkFZ+6It9I6yj70wx2YxCFmxmCjhIcI="
@@ -27042,6 +29575,34 @@ license = [
 ]
 homepage = "https://github.com/OptimisticPeach/matset"
 
+[may."0.1.4"]
+url = "https://packages.typst.org/preview/may-0.1.4.tar.gz"
+hash = "sha256-wE8u9sqyo6MJ5iS2GcFxVgApHNIr1MYC/sKlGUJJosk="
+typstDeps = [
+    "physica_0_9_8",
+    "touying_0_8_0",
+    "wrap-it_0_1_1",
+]
+description = "A simple and elegant document template for multiple daily tasks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carlos-Mero/may"
+
+[may."0.1.3"]
+url = "https://packages.typst.org/preview/may-0.1.3.tar.gz"
+hash = "sha256-nWeOOwxR6td06voX4qZPDTpyg4JB79pXSfA2GM/cJsE="
+typstDeps = [
+    "physica_0_9_8",
+    "touying_0_8_0",
+    "wrap-it_0_1_1",
+]
+description = "A simple and elegant document template for multiple daily tasks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carlos-Mero/may"
+
 [may."0.1.2"]
 url = "https://packages.typst.org/preview/may-0.1.2.tar.gz"
 hash = "sha256-MSHRR3jBjQ36KDpQ6FRT2s47RZHcOIFnlgQPWD+PDmc="
@@ -27229,6 +29790,26 @@ license = [
 ]
 homepage = "https://github.com/1zumiSagiri/mcx"
 
+[meander."0.4.6"]
+url = "https://packages.typst.org/preview/meander-0.4.6.tar.gz"
+hash = "sha256-lPOQoWPKLvJO1Dp+gnbvRQ6IViprJY2psRbZiUn704w="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
+[meander."0.4.5"]
+url = "https://packages.typst.org/preview/meander-0.4.5.tar.gz"
+hash = "sha256-6cUJi8n2Xeb5hGGDMlg3uo4ix+NLYW+WbAwXge50nwc="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
 [meander."0.4.4"]
 url = "https://packages.typst.org/preview/meander-0.4.4.tar.gz"
 hash = "sha256-AhHfssbVmLbX/74YwMRCJaIiJtjOtiaQVxg11czUDYo="
@@ -27417,6 +29998,16 @@ license = [
 ]
 homepage = "https://git.filmroellchen.eu/filmroellchen/medieval-resume"
 
+[meliora."0.1.0"]
+url = "https://packages.typst.org/preview/meliora-0.1.0.tar.gz"
+hash = "sha256-lKLSkE4ZDhklMaop8s3KdIWqYOgJm/YkpazoQ6v8bjo="
+typstDeps = []
+description = "Student essays in MLA style"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/haydn/meliora"
+
 [melt."0.2.0"]
 url = "https://packages.typst.org/preview/melt-0.2.0.tar.gz"
 hash = "sha256-xoC5D0zz4H05+B6UXIyCBgrp7O5vyU13mNYT6y6Qe7o="
@@ -27481,6 +30072,18 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/mephistypsteles"
 
+[meppp."0.2.3"]
+url = "https://packages.typst.org/preview/meppp-0.2.3.tar.gz"
+hash = "sha256-iaDNZxSUpQ60ELnllClXNY9gV9V9HACwdRFMZOPGrpI="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "Template for modern physics experiment reports at the Physics School of PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/meppp"
+
 [meppp."0.2.2"]
 url = "https://packages.typst.org/preview/meppp-0.2.2.tar.gz"
 hash = "sha256-h0oBRPVrcxz9ByQUnNmAOVpBuZYvbvia2s7D1KuP2YM="
@@ -27566,6 +30169,39 @@ license = [
 ]
 homepage = "https://github.com/davidculemann/typst-templates"
 
+[merman."0.6.0"]
+url = "https://packages.typst.org/preview/merman-0.6.0.tar.gz"
+hash = "sha256-5YAdBchA9yBHlPgESRxsJklYUU5lM1dyRJHp36pt01c="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
+[merman."0.5.0"]
+url = "https://packages.typst.org/preview/merman-0.5.0.tar.gz"
+hash = "sha256-Sl7tVTSincgheBiJAxv4vhKngVId1rNZI+nRLgeEQ/4="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
+[merman."0.4.0"]
+url = "https://packages.typst.org/preview/merman-0.4.0.tar.gz"
+hash = "sha256-OMAskUEpK2UssmwsGJP/4YJg/7e018tnekiYB5XMqfA="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
 [merman."0.3.0"]
 url = "https://packages.typst.org/preview/merman-0.3.0.tar.gz"
 hash = "sha256-RQy8fyAPGgmtP+SCPv5w5j8no3dxKciUYqlyXTnw6h4="
@@ -27659,6 +30295,18 @@ license = [
 ]
 homepage = "https://github.com/digiefel/mesa"
 
+[meshpad."0.1.2"]
+url = "https://packages.typst.org/preview/meshpad-0.1.2.tar.gz"
+hash = "sha256-AaNa1rO+HBrEMWqZW7HRoxAhRjwOLKyMfqu39lzHCJM="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Configurable grid backgrounds for printable worksheets: square, ruled and dot grids, with darker major lines every N steps, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/meshpad"
+
 [meshpad."0.1.1"]
 url = "https://packages.typst.org/preview/meshpad-0.1.1.tar.gz"
 hash = "sha256-UJQGPYU8xSF0aSYDrpNrJPeUYxrWNh7NDHwBOCCTzCM="
@@ -27881,6 +30529,27 @@ license = [
     "MIT-0",
 ]
 
+[michem."0.1.0"]
+url = "https://packages.typst.org/preview/michem-0.1.0.tar.gz"
+hash = "sha256-uCitlMQAdvEV0UqBb5c7idRNDYTxdiSyQEVH17Fs41k="
+typstDeps = []
+description = "Chemical structures and reaction diagrams powered by Chitin"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/chitin-dev/michem"
+
+[milanovic-resume."1.0.0"]
+url = "https://packages.typst.org/preview/milanovic-resume-1.0.0.tar.gz"
+hash = "sha256-SLMsOOFP3miK4EI1mvOBoNG403XCfCt8wKE+fWHkZvQ="
+typstDeps = []
+description = "One-page, single-column resume that parsers read in order"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/milanm/Milanovic-Resume"
+
 [min-article."0.1.0"]
 url = "https://packages.typst.org/preview/min-article-0.1.0.tar.gz"
 hash = "sha256-vjjyAb39oC44sHWT3lBVw8G+V/cEaaaxSXssBYJeQmo="
@@ -28605,6 +31274,16 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/mino"
 
+[minutely."0.1.0"]
+url = "https://packages.typst.org/preview/minutely-0.1.0.tar.gz"
+hash = "sha256-qJ3P9K9BFJ9izCIintWUWUsXqON47GQcu/k2kkGLbSE="
+typstDeps = []
+description = "Meeting minutes and agendas: formalia, votes, proposals, amendments, responsibility tags and next-meeting blocks. Danish and English"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simo899t/minutely"
+
 [mise-en-place."0.1.0"]
 url = "https://packages.typst.org/preview/mise-en-place-0.1.0.tar.gz"
 hash = "sha256-hVMcu6uzQFCQoC42rh4FIoMm9gRBUJB7zXgOkXp8m3k="
@@ -28717,6 +31396,32 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/mitex"
 
+[mkuipers-ulusofona."0.3.3"]
+url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.3.3.tar.gz"
+hash = "sha256-IvBfeXos9sO5FglaTEVQLBCenX+oMyyKh4ATxJYfgq8="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "fletcher_0_5_8",
+]
+description = "Thesis, dissertation, or lab report at Universidade Lusófona"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MartijnKuipers/typst-ulusofona"
+
+[mkuipers-ulusofona."0.3.0"]
+url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.3.0.tar.gz"
+hash = "sha256-3yPF6bHG48t68FM4neYDL2jeMkFWTeCMFdoRoHs4PWA="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "fletcher_0_5_8",
+]
+description = "Thesis, dissertation, or lab report at Universidade Lusófona"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MartijnKuipers/typst-ulusofona"
+
 [mkuipers-ulusofona."0.1.0"]
 url = "https://packages.typst.org/preview/mkuipers-ulusofona-0.1.0.tar.gz"
 hash = "sha256-86STUsFnaprzy+cc1i7XKjGJdsq3pSzA019/0DeVpfI="
@@ -28770,6 +31475,15 @@ license = [
 ]
 homepage = "https://github.com/HSGamer/typst-mmdr"
 
+[mms-templates."0.1.0"]
+url = "https://packages.typst.org/preview/mms-templates-0.1.0.tar.gz"
+hash = "sha256-caEQ+/vCWS+d0PYzRVCKVjb9LHtsGOFZYxXZBln2DbM="
+typstDeps = []
+description = "A set of technical templates for Monash Motorsport"
+license = [
+    "MIT",
+]
+
 [modern-acad-cv."0.1.5"]
 url = "https://packages.typst.org/preview/modern-acad-cv-0.1.5.tar.gz"
 hash = "sha256-DXEVA2NnyNOD/mQKSVDudK7dYY9KWygDMoNK1I6hGVA="
@@ -28902,6 +31616,20 @@ license = [
 ]
 homepage = "https://github.com/mosrat/modern-bnu-thesis"
 
+[modern-buaa-thesis."0.4.1"]
+url = "https://packages.typst.org/preview/modern-buaa-thesis-0.4.1.tar.gz"
+hash = "sha256-0hAKX9GtyDHq+LG3BH+TKSRVYBo54kUfYiILKKN5kyI="
+typstDeps = [
+    "cuti_0_3_0",
+    "gb7714-bilingual_0_2_3",
+    "subpar_0_2_2",
+]
+description = "A modern thesis template for BUAA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wangjq4214/buaa-thesis"
+
 [modern-buaa-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-buaa-thesis-0.4.0.tar.gz"
 hash = "sha256-nINPSMaf/3NIAci+k31BngJc+UDhY/iv6zpJzn4cQs4="
@@ -29787,6 +32515,50 @@ license = [
 ]
 homepage = "https://github.com/bulgogipedas/modern-jakarta-cv"
 
+[modern-jnu-lab-report."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jnu-lab-report-0.1.0.tar.gz"
+hash = "sha256-3V6NBX1LqZROkPLpDGBQTsYqJeh3Wbkh2eHzsaQw6c4="
+typstDeps = []
+description = "Jinan University undergraduate lab report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lencelg/modern-jnu-lab-report"
+
+[modern-jnu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jnu-thesis-0.1.0.tar.gz"
+hash = "sha256-1kZecwCm5W36ym/p9sMzd4oSHRcjJFZY8lop19SSR6w="
+typstDeps = []
+description = "Undergraduate thesis and research report for Jinan University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/lencelg/typst4JnuBachelor"
+
+[modern-jsu-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-jsu-thesis-0.1.1.tar.gz"
+hash = "sha256-LnxzBRPgDc/p4WuYRbubNnBtBO4ZvQYbB9MVHACn5l0="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "江苏大学学位论文模板（Jiangsu University Thesis Template）"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/han0126/modern-jsu-thesis"
+
+[modern-jsu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jsu-thesis-0.1.0.tar.gz"
+hash = "sha256-m2IzlognF30+CqD49/TcUAb9eZLvg2OQif5gUuuGA70="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "江苏大学学位论文模板（Jiangsu University Thesis Template）"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/han0126/modern-jsu-thesis"
+
 [modern-mailmerge."0.1.0"]
 url = "https://packages.typst.org/preview/modern-mailmerge-0.1.0.tar.gz"
 hash = "sha256-DkLoPAZ4hk16MJi1/gv+mD2ED4tXnhxrKsEPElpDHGM="
@@ -29988,6 +32760,19 @@ license = [
 ]
 homepage = "https://github.com/1195343015/modern-npu-thesis"
 
+[modern-nudt-slides."0.1.0"]
+url = "https://packages.typst.org/preview/modern-nudt-slides-0.1.0.tar.gz"
+hash = "sha256-n5gSbc6KW9bDBkFht9FPMqiHLkU1UlbnQgcQHiKF0jI="
+typstDeps = [
+    "touying_0_8_0",
+    "touying-simpl-nudt_0_1_0",
+]
+description = "NUDT-style slides for research talks and group meetings"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lane0218/modern-nudt-slides"
+
 [modern-ovgu-fma-polylux."1.0.0"]
 url = "https://packages.typst.org/preview/modern-ovgu-fma-polylux-1.0.0.tar.gz"
 hash = "sha256-fUXLgeIVGYWXFntGeblVh3TuUw10qZ7Sa3DsG25e9rw="
@@ -30246,6 +33031,25 @@ license = [
 ]
 homepage = "https://github.com/SergeyGorchakov/russian-phd-thesis-template-typst"
 
+[modern-scut-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/modern-scut-thesis-0.1.2.tar.gz"
+hash = "sha256-ut5ADIM5mDkY/a+Nw5ZnIrRllQVyqv6L+Jvj8ePSvBM="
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
 [modern-scut-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/modern-scut-thesis-0.1.1.tar.gz"
 hash = "sha256-LjatVvfMMEPbctiC8vmLk1CvuXqu3+DQAE7QO0bkNmM="
@@ -30425,6 +33229,32 @@ license = [
 ]
 homepage = "https://github.com/StellarLane/modern-sjtu-report"
 
+[modern-sjtu-thesis."0.6.2"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.2.tar.gz"
+hash = "sha256-+WMBVjfW3HQCKkqsGpzw77kHZVeezMa/8VVHWoUBKNI="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "lilaq_0_6_0",
+    "lovelace_0_3_1",
+    "numbly_0_1_0",
+    "quan_0_2_2",
+    "suiji_0_5_1",
+    "theorion_0_6_0",
+    "unichar_0_4_1",
+    "unify_0_8_1",
+    "wordometer_0_1_6",
+]
+description = "上海交通大学学位论文模板。Shanghai Jiao Tong University Thesis Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sjtug/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.6.1"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.1.tar.gz"
 hash = "sha256-SQdXqSrT7FAXicwPnfy/m7KHJuBRlnBItJBmzK9XEl0="
@@ -31315,6 +34145,57 @@ license = [
 ]
 homepage = "https://github.com/ttOwwA/ts-upc-thesis-typst"
 
+[modern-usp-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-usp-thesis-0.2.0.tar.gz"
+hash = "sha256-kbohczyRYOuOfZTEF++GvkfgVAVK/8RRAjqsQbqTuwk="
+typstDeps = [
+    "ctheorems_2_0_0",
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+    "unify_0_8_1",
+]
+description = "Theses and dissertations at the University of São Paulo"
+license = [
+    "MIT",
+    "MIT-0",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/andrader/usp-thesis-typst-template"
+
+[modern-usp-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-usp-thesis-0.1.1.tar.gz"
+hash = "sha256-mskSBeK6icUrV5U4k6Lk1y4VmR5848fxYNdvOEzZaYw="
+typstDeps = [
+    "ctheorems_2_0_0",
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+    "unify_0_8_1",
+]
+description = "Theses and dissertations at the University of São Paulo"
+license = [
+    "MIT",
+    "MIT-0",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/andrader/usp-thesis-typst-template"
+
+[modern-usp-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-usp-thesis-0.1.0.tar.gz"
+hash = "sha256-rh0AQHyhwDq486dZhMvveXWpDTO4xvofScSbK44ozDo="
+typstDeps = [
+    "ctheorems_2_0_0",
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+    "unify_0_8_1",
+]
+description = "Theses and dissertations at the University of São Paulo"
+license = [
+    "MIT",
+    "MIT-0",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/andrader/usp-thesis-typst-template"
+
 [modern-ustc-proposal."0.0.1"]
 url = "https://packages.typst.org/preview/modern-ustc-proposal-0.0.1.tar.gz"
 hash = "sha256-T8Ww9uol1majaqFX1maCoEyakAse5lOX74dagYyihWU="
@@ -31329,6 +34210,20 @@ license = [
 ]
 homepage = "https://github.com/ustctug/modern-ustc-proposal"
 
+[modern-whs-assignment."0.5.0"]
+url = "https://packages.typst.org/preview/modern-whs-assignment-0.5.0.tar.gz"
+hash = "sha256-19wC9cJsraHmNGJ3nd9Un5MBLaVypZBj5plV43GGHd8="
+typstDeps = [
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_10",
+]
+description = "Assignment template for Westfälische Hochschule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex289/whs-typst-templates"
+
 [modern-whs-assignment."0.4.0"]
 url = "https://packages.typst.org/preview/modern-whs-assignment-0.4.0.tar.gz"
 hash = "sha256-MOQNjrl9Fo3vU2szWT5TfniKciDqBiQXh3S8fsrGY90="
@@ -31397,6 +34292,20 @@ license = [
 ]
 homepage = "https://github.com/alex289/whs-typst-templates"
 
+[modern-whs-thesis."0.6.0"]
+url = "https://packages.typst.org/preview/modern-whs-thesis-0.6.0.tar.gz"
+hash = "sha256-su3pvvhIw55gnfp9FBoYCmmoi+lBU7uryHgqHbzuYng="
+typstDeps = [
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_10",
+]
+description = "Thesis template for Westfälische Hochschule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex289/whs-typst-templates"
+
 [modern-whs-thesis."0.5.0"]
 url = "https://packages.typst.org/preview/modern-whs-thesis-0.5.0.tar.gz"
 hash = "sha256-Scc2z8xxDdpnu/m0wfI/iVEUEIcL1yjSyCdRtCV6baA="
@@ -31511,6 +34420,16 @@ license = [
 ]
 homepage = "https://github.com/Timmycheng/wku-thesis"
 
+[modern-xdu-thesis."0.3.1"]
+url = "https://packages.typst.org/preview/modern-xdu-thesis-0.3.1.tar.gz"
+hash = "sha256-cCiZg1LnB6vsfHGQJZOMjC9o8R3qvu6TfdJiPa4Ntnc="
+typstDeps = []
+description = "Xidian University thesis, proposal, interim, and course report templates. 西安电子科技大学本科、硕士、博士学位论文及开题、中期、课程实验报告模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CoderJackZhu/modern-xdu-thesis"
+
 [modern-xdu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-xdu-thesis-0.1.0.tar.gz"
 hash = "sha256-U+T2sfqTerGiBh2+wPJ+c/570KteNqIJSw3kcVFyXOg="
@@ -31602,6 +34521,24 @@ license = [
 ]
 homepage = "https://github.com/Woodman3/modern-ysu-thesis"
 
+[modern-zhaw-thesis."0.5.0"]
+url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.5.0.tar.gz"
+hash = "sha256-9O2YB2CDm0CMrYpYczmEit5nDmzdinrUdFHLJeQhWtQ="
+typstDeps = [
+    "biceps_0_0_1",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_3_0",
+    "glossy_0_9_2",
+    "tieflang_0_1_0",
+]
+description = "Comprehensive template for ZHAW academic works (theses, exercises, reports...), adapted from the official branding and guidelines"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
+
 [modern-zhaw-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.4.0.tar.gz"
 hash = "sha256-fLxRlgVQy1Z58VRV6DOm30TdlE4VIoQ5aKGZn/A4vbc="
@@ -31692,6 +34629,18 @@ license = [
 ]
 homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
 
+[moderner-cv."0.2.2"]
+url = "https://packages.typst.org/preview/moderner-cv-0.2.2.tar.gz"
+hash = "sha256-z2SSneNp6AoU5KXzCaarS3L3yKsyra4QPFnhuhmQLWY="
+typstDeps = [
+    "fontawesome_0_6_2",
+]
+description = "A resume template based on the moderncv LaTeX package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pavelzw/moderner-cv"
+
 [moderner-cv."0.2.1"]
 url = "https://packages.typst.org/preview/moderner-cv-0.2.1.tar.gz"
 hash = "sha256-znF0GdFXh7MjSW0VQHhl7+rduQHTigKEAkdRe2NV/80="
@@ -31752,6 +34701,15 @@ license = [
 ]
 homepage = "https://github.com/pavelzw/moderner-cv"
 
+[modernpro-coverletter."1.0.3"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.3.tar.gz"
+hash = "sha256-sfBiEyxt+D5/P2fFFPH8mE4o1vKucAo2jvzCIl4YgUU="
+typstDeps = []
+description = "A clean, modern cover letter and statement template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-coverletter."1.0.2"]
 url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.2.tar.gz"
 hash = "sha256-NqigM5hjtOacUexjGIakoaLS+30PcIXt0LjKaPtHQlA="
@@ -31871,6 +34829,15 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/typst-coverletter"
 
+[modernpro-cv."2.1.2"]
+url = "https://packages.typst.org/preview/modernpro-cv-2.1.2.tar.gz"
+hash = "sha256-EeYscdL8o2lVpkF7cA3DfmuUvFjmXXfTUIq4ojfrnqg="
+typstDeps = []
+description = "A clean, modern CV template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-cv."2.1.1"]
 url = "https://packages.typst.org/preview/modernpro-cv-2.1.1.tar.gz"
 hash = "sha256-ZMv64sV/3PDku9iXid0SYle/JOrKEcHkJCvd5Iyv8U8="
@@ -32121,6 +35088,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[molfig."0.1.6"]
+url = "https://packages.typst.org/preview/molfig-0.1.6.tar.gz"
+hash = "sha256-l2mEZMGjgAMK9FhjdffL4I4Yf8PdJStPmdlZesLJesc="
+typstDeps = [
+    "maquette_0_2_0",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
 [molfig."0.1.5"]
 url = "https://packages.typst.org/preview/molfig-0.1.5.tar.gz"
 hash = "sha256-kq09NgZqq+EsjEGtjxzCWv6bv2+UVwYnajCnDRwV7Ds="
@@ -32225,6 +35204,16 @@ license = [
 ]
 homepage = "https://github.com/harshkaso/monofolio"
 
+[monthweave."0.1.0"]
+url = "https://packages.typst.org/preview/monthweave-0.1.0.tar.gz"
+hash = "sha256-ElWVE+RSVx6/7RD7UyYh/vJThWXF/aYLJp1eTCQmGCI="
+typstDeps = []
+description = "Build printable month and year calendar layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mateopedersen/monthweave"
+
 [moodular."0.1.0"]
 url = "https://packages.typst.org/preview/moodular-0.1.0.tar.gz"
 hash = "sha256-DdYByRv7l7idU6PCXSjmfwr/yVlZYn/U8yvLIE1Q470="
@@ -32239,6 +35228,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-moodular"
 
+[mosaic."0.0.2"]
+url = "https://packages.typst.org/preview/mosaic-0.0.2.tar.gz"
+hash = "sha256-MCoKNa5CFD8o7wV7Z77PRDIE/doMZ/uJvFcKihUPxgw="
+typstDeps = []
+description = "Build slide decks with themes, layouts, and components"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vincentarelbundock/mosaic"
+
 [mosaic."0.0.1"]
 url = "https://packages.typst.org/preview/mosaic-0.0.1.tar.gz"
 hash = "sha256-wkRVjD3tJNXoUM9EdZZR5fg9hbV3Ia2GgwOPMg6e3PE="
@@ -32289,6 +35288,23 @@ license = [
 ]
 homepage = "https://github.com/dogeystamp/mousse-notes"
 
+[moustaches."0.1.3"]
+url = "https://packages.typst.org/preview/moustaches-0.1.3.tar.gz"
+hash = "sha256-hpRlRDP/D8wulLb4bWtdbs/AzyDNL7L3VXNrtIaQPsM="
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
 [moustaches."0.1.2"]
 url = "https://packages.typst.org/preview/moustaches-0.1.2.tar.gz"
 hash = "sha256-WvNghzAeM5W5fxcK8A0IfWSCzmm/DRn6fs0egnAlPz8="
@@ -32350,6 +35366,20 @@ license = [
 ]
 homepage = "https://github.com/MrBogomips/mrbogo-cv"
 
+[mtret."0.2.0"]
+url = "https://packages.typst.org/preview/mtret-0.2.0.tar.gz"
+hash = "sha256-YMRAECUVwresXsj6JFRe1TBeLp9rJ7bF4LS+I1LtbeM="
+typstDeps = [
+    "cjk-unbreak_0_2_3",
+    "codly_2_0_0",
+]
+description = "Modular Typst REport sTyle for ja students"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/hinshiba/MTReT"
+
 [mtret."0.1.0"]
 url = "https://packages.typst.org/preview/mtret-0.1.0.tar.gz"
 hash = "sha256-ENlVrYOxeSGOwSLAyOxuafbkX4X5mxOh88ZNM74pJgs="
@@ -32364,6 +35394,39 @@ license = [
 ]
 homepage = "https://github.com/hinshiba/MTReT"
 
+[mtt-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/mtt-thesis-0.1.1.tar.gz"
+hash = "sha256-5zBZBT6x/Nes9UwpR8JNPxzd6ujZ46j1/TGdwBEUnos="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_4_2",
+    "codly_2_0_0",
+    "dashy-todo_0_1_3",
+    "gentle-clues_1_3_1",
+]
+description = "Modular thesis template with configurable front matter and document sections"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/janjoch/typst-modular-thesis-template"
+
+[mtt-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/mtt-thesis-0.1.0.tar.gz"
+hash = "sha256-v7UZRQ5C9hcIX5qIkWERcCnRGIQuIxltXWn+u8NAatQ="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_4_2",
+    "codly_2_0_0",
+    "dashy-todo_0_1_3",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+]
+description = "Modular thesis template with configurable front matter and document sections"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/janjoch/typst-modular-thesis-template"
+
 [muchpdf."0.1.2"]
 url = "https://packages.typst.org/preview/muchpdf-0.1.2.tar.gz"
 hash = "sha256-5cOmp2fjbC21WgIlLhzI+ruldourhMHoDXjQ8pNgCoc="
@@ -32500,6 +35563,30 @@ license = [
 ]
 homepage = "https://github.com/naam11/na-arabox"
 
+[na-courbe."0.1.0"]
+url = "https://packages.typst.org/preview/na-courbe-0.1.0.tar.gz"
+hash = "sha256-Eh1tc/cDaKI8nn1eWEVUJdJGfHk20XlN6tj9qI5z568="
+typstDeps = [
+    "cetz_0_5_3",
+    "cetz-plot_0_1_4",
+]
+description = "Function plotting on top of CeTZ: millimetre graph paper, free label placement, piecewise functions, areas, tangents and trigonometric axes"
+license = [
+    "MIT",
+]
+
+[na-examen."0.1.0"]
+url = "https://packages.typst.org/preview/na-examen-0.1.0.tar.gz"
+hash = "sha256-5w7ffSnPGxB5rbniKRRSIrzYOyk01QCeRYNQ8/mtClE="
+typstDeps = [
+    "na-examen_1_1_0",
+    "tiaoma_0_4_0",
+]
+description = "Exam and assignment layout for Arabic (RTL) and Latin (LTR) with barcode header and auto-numbered exercises"
+license = [
+    "MIT",
+]
+
 [nabcv."0.1.0"]
 url = "https://packages.typst.org/preview/nabcv-0.1.0.tar.gz"
 hash = "sha256-1emo1I238TwYLfzSK5WJpGc6x0N55LuhadYSuZLqqNI="
@@ -32766,6 +35853,21 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-book."0.1.0"]
+url = "https://packages.typst.org/preview/neat-book-0.1.0.tar.gz"
+hash = "sha256-G+O/cWkVZWm4WSHCDYtHQlvPnldAXNdyFgzS8BBuJqA="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "theorion_0_6_0",
+]
+description = "Elegant multilingual books with framed theorems"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xiong-ZH-zq/neat-book"
+
 [neat-cv."1.2.0"]
 url = "https://packages.typst.org/preview/neat-cv-1.2.0.tar.gz"
 hash = "sha256-MHUVLi5duTeGJjC/Ur8D1sjU6Y60nHrDDIDnOkOEYYM="
@@ -33091,6 +36193,16 @@ license = [
     "MIT",
 ]
 
+[newt."0.1.0"]
+url = "https://packages.typst.org/preview/newt-0.1.0.tar.gz"
+hash = "sha256-xRUjC2sWxAc4dQhKScWclFlnaqOHNnA0cQG9Uf2tVnQ="
+typstDeps = []
+description = "Simple number and unit typesetting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kanagrou/newt"
+
 [nexus-tools."0.3.0"]
 url = "https://packages.typst.org/preview/nexus-tools-0.3.0.tar.gz"
 hash = "sha256-LC+4IEAfTwkBcyIjRft3ix8qKHgm/WAMAdItsziMZ2o="
@@ -33121,6 +36233,16 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/nexus-tools"
 
+[nibart."0.3.0"]
+url = "https://packages.typst.org/preview/nibart-0.3.0.tar.gz"
+hash = "sha256-lPFtzb3vZ+Voo9fOYzuepGDWzMFrC2WqEDyD4h8S3U8="
+typstDeps = []
+description = "Calligraphy and ornament: Hobby paths, broad/pointed/variable pens, knots and Celtic interlace, calligraphic braces, path surgery (Rust/WASM plugin"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/nibart"
+
 [nidaros-ntnu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/nidaros-ntnu-thesis-0.1.0.tar.gz"
 hash = "sha256-90fy/E1JclyGdfcSIJ0/MjCrlVN/Uq/SufuCn1XVjvY="
@@ -33259,6 +36381,60 @@ license = [
 ]
 homepage = "https://github.com/eiglss/nomos"
 
+[non-boring-notes."0.3.1"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.3.1.tar.gz"
+hash = "sha256-5XorPn5YsdzWYkl+OQ+gHYwN45pVtJ1812S6hFR8aoM="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_2_0_0",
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
+[non-boring-notes."0.3.0"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.3.0.tar.gz"
+hash = "sha256-QdT1CfgGNJMP8DmaaXXcCOIWiKYz5mA70vf8YA0a6Ac="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_2_0_0",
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
+[non-boring-notes."0.2.0"]
+url = "https://packages.typst.org/preview/non-boring-notes-0.2.0.tar.gz"
+hash = "sha256-rdsIpSP9BMSKrsjjMeUI/hO57m+I0RuaonTDC1V/sp0="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_2_0_0",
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
 [non-boring-notes."0.1.1"]
 url = "https://packages.typst.org/preview/non-boring-notes-0.1.1.tar.gz"
 hash = "sha256-/7W/fV8C5L8LErQ+9Zpqm3ZYSME60jZ428AAHBewNKo="
@@ -33831,6 +37007,19 @@ license = [
 ]
 homepage = "https://github.com/flaribbit/numbly"
 
+[numera."0.1.0"]
+url = "https://packages.typst.org/preview/numera-0.1.0.tar.gz"
+hash = "sha256-u1L/hVVfGxfUyMAi2DR1W4m8mJ1k1T+T2Ic6xAxCZrM="
+typstDeps = [
+    "equate_0_3_3",
+    "tidy_0_4_3",
+]
+description = "Per-chapter figure and equation numbering, subfigure numbering, numbering functions that can render differently for references, equate package compatibility"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/mohe2015/numera"
+
 [numera."0.0.1"]
 url = "https://packages.typst.org/preview/numera-0.0.1.tar.gz"
 hash = "sha256-B48n1jj65weykBAPBSmqmkqs6CguV3ZapB1HwpWJS7U="
@@ -34128,6 +37317,30 @@ license = [
 ]
 homepage = "https://github.com/atzlt/obelisk-template"
 
+[obelisk-estudos."0.1.0"]
+url = "https://packages.typst.org/preview/obelisk-estudos-0.1.0.tar.gz"
+hash = "sha256-IAaoixArq3KPjeJ2hQdeGZGcDg8YK/CkriGiLgc7Ovk="
+typstDeps = [
+    "hydra_0_6_3",
+]
+description = "A Portuguese-language study template based on Obelisk, extended with notes and reflection tools for non-STEM subjects and public-exam preparation"
+license = [
+    "MIT",
+]
+
+[obsidius."0.2.0"]
+url = "https://packages.typst.org/preview/obsidius-0.2.0.tar.gz"
+hash = "sha256-gqNnjp4YcWFbUTLIRkXbtyI2TNAddA4Pe2NLQ7gehk0="
+typstDeps = [
+    "cheq_0_2_2",
+    "cheq_0_4_0",
+]
+description = "Modern template for study notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/l0drex/obsidius"
+
 [obsidius."0.1.1"]
 url = "https://packages.typst.org/preview/obsidius-0.1.1.tar.gz"
 hash = "sha256-+kc5cNaQMYbvMlnk7uROWS4bDMkHEiCPQsWOlzjJqXA="
@@ -34173,6 +37386,16 @@ license = [
 ]
 homepage = "https://github.com/0x6b/typst-octique"
 
+[october."1.1.0"]
+url = "https://packages.typst.org/preview/october-1.1.0.tar.gz"
+hash = "sha256-QzJnNPvyDiGO9uTNwr3LrxFo3UYhVmM6AfQArxPksHw="
+typstDeps = []
+description = "Simple printable year calendar"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/extua/october"
+
 [october."1.0.1"]
 url = "https://packages.typst.org/preview/october-1.0.1.tar.gz"
 hash = "sha256-K8QcZf0V39rDdc/7qPe8oJHC5AnwiwhxDSlKUkus810="
@@ -34214,6 +37437,16 @@ license = [
 ]
 homepage = "https://github.com/huanhe4096/packages"
 
+[oicana."0.2.1"]
+url = "https://packages.typst.org/preview/oicana-0.2.1.tar.gz"
+hash = "sha256-Xw4pma5jlWq28MkgU6TVofUdzefmc8LTA5OlEs/Fets="
+typstDeps = []
+description = "Generate PDFs from your app's data in any language"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oicana/oicana"
+
 [oicana."0.2.0"]
 url = "https://packages.typst.org/preview/oicana-0.2.0.tar.gz"
 hash = "sha256-06pjHFvmRc3Gr23cZJu7hT47UbKTXay2lw9bEjFdSCk="
@@ -34421,6 +37654,16 @@ license = [
 ]
 homepage = "https://github.com/flavio20002/typst-orange-template"
 
+[orchid."0.2.0"]
+url = "https://packages.typst.org/preview/orchid-0.2.0.tar.gz"
+hash = "sha256-6dC5BmgGqST8uAOBBhBq7Ya4CTmE7k81wGvc/nsywvw="
+typstDeps = []
+description = "ORCID identifier tooling inspired from the LaTeX package ORCID link"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jassielof/typst-packages"
+
 [orchid."0.1.0"]
 url = "https://packages.typst.org/preview/orchid-0.1.0.tar.gz"
 hash = "sha256-5dq9z9KL8EPbj03aOhQEIRNQ+OLKVNHqSMn7vt1WjmE="
@@ -34575,6 +37818,16 @@ license = [
 ]
 homepage = "https://codeberg.org/thuiop/ornamentalyst"
 
+[ose-pic."0.1.3"]
+url = "https://packages.typst.org/preview/ose-pic-0.1.3.tar.gz"
+hash = "sha256-awMGg208+CFCFYiMoLLCHhM/Yu7dd1pWt6hhlCoUZKc="
+typstDeps = []
+description = "Per-page backgrounds and foregrounds"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/ose-pic-typst"
+
 [ose-pic."0.1.2"]
 url = "https://packages.typst.org/preview/ose-pic-0.1.2.tar.gz"
 hash = "sha256-fSpESjkmHggbvMRPF5h/Pe4+HpqXcZMDsEquD/2Hjfg="
@@ -34946,6 +38199,26 @@ license = [
 ]
 homepage = "https://github.com/tkrhsmt/palimset"
 
+[pandect-apa7."0.2.0"]
+url = "https://packages.typst.org/preview/pandect-apa7-0.2.0.tar.gz"
+hash = "sha256-qu26PU+V4Lp7dr2XtxBHydjZyeBWasz9l1cHTislsKw="
+typstDeps = []
+description = "APA 7th Edition paper for student and professional manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Row0902/pandect-apa7"
+
+[pandect-apa7."0.1.0"]
+url = "https://packages.typst.org/preview/pandect-apa7-0.1.0.tar.gz"
+hash = "sha256-yr2F7tCwUu+cH+O+04HS2rFmSYKlLrVTNxK032LCiMc="
+typstDeps = []
+description = "APA 7th Edition paper for student and professional manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Row0902/pandect-apa7"
+
 [pannotyp."0.0.1"]
 url = "https://packages.typst.org/preview/pannotyp-0.0.1.tar.gz"
 hash = "sha256-uYYkP+fsvpDcB5GG2ZoRxL7EzE7NG871mGUUP4GNhK4="
@@ -34958,6 +38231,18 @@ license = [
 ]
 homepage = "https://codeberg.org/voroskoi/PannoTyp"
 
+[para-lipics."0.1.4"]
+url = "https://packages.typst.org/preview/para-lipics-0.1.4.tar.gz"
+hash = "sha256-nzE1BfrPuTpTJ5l2nqjpgJWTF3i6+hVD1FqAL1COj0o="
+typstDeps = [
+    "ctheorems_2_0_0",
+]
+description = "A LIPIcs-style template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/para-lipics/para-lipics/"
+
 [para-lipics."0.1.3"]
 url = "https://packages.typst.org/preview/para-lipics-0.1.3.tar.gz"
 hash = "sha256-qZKebZ3G4X0SfON3w/yTQ4zj0fX1SBTtjK1q9RYpXW4="
@@ -35123,6 +38408,16 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[pardioid."0.1.0"]
+url = "https://packages.typst.org/preview/pardioid-0.1.0.tar.gz"
+hash = "sha256-4fNl/7FkyOtvvCSQbcWrSVdd+hvXAq+dUEN0ol7SM4M="
+typstDeps = []
+description = "Draw on canvas using parametric curves"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DevlinNul/pardioid"
+
 [pariman."0.2.3"]
 url = "https://packages.typst.org/preview/pariman-0.2.3.tar.gz"
 hash = "sha256-2+vRQTIyZasUYc7T1vhfL2IsjsMCLLa9BiuwgUquBig="
@@ -35370,6 +38665,18 @@ license = [
 ]
 homepage = "https://github.com/QuadnucYard/pavemat"
 
+[payqr-swiss."0.6.0"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.6.0.tar.gz"
+hash = "sha256-jwD2nE+O2x24oEvYAXn4cpN9QY649Awt5KkaXh9qfV4="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
 [payqr-swiss."0.5.0"]
 url = "https://packages.typst.org/preview/payqr-swiss-0.5.0.tar.gz"
 hash = "sha256-Qf2EBpJkmxob7HMPTSDkHT4O3soxFVUTxjWf+BxcwIU="
@@ -35683,6 +38990,19 @@ license = [
 ]
 homepage = "https://github.com/CrowdingFaun624/pedigrypst"
 
+[pelermaid."0.1.0"]
+url = "https://packages.typst.org/preview/pelermaid-0.1.0.tar.gz"
+hash = "sha256-hR8Shuzbkg1vpIpjtEhkQjnhuSgwgbjVlI+ItBrGiVY="
+typstDeps = [
+    "ctxjs_0_5_0",
+]
+description = "Render Mermaid diagrams with the Pele renderer"
+license = [
+    "MIT",
+    "ISC",
+]
+homepage = "https://github.com/mohamedamrnady/typst-pelermaid"
+
 [penpo."0.1.0"]
 url = "https://packages.typst.org/preview/penpo-0.1.0.tar.gz"
 hash = "sha256-vrlqER4diWEetWCGrv8nNigwfzIjVBHF8HqBDyekuQY="
@@ -35693,6 +39013,16 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/penpo.typ"
 
+[pepentation."0.3.0"]
+url = "https://packages.typst.org/preview/pepentation-0.3.0.tar.gz"
+hash = "sha256-P2PWbzvCrYWw188wZL4LgskX+AWxRhyWV9dFzl0ufX0="
+typstDeps = []
+description = "Convenient slides for your university's presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pepengu/pepentation"
+
 [pepentation."0.2.0"]
 url = "https://packages.typst.org/preview/pepentation-0.2.0.tar.gz"
 hash = "sha256-j0PODq2U1b1MlPY4DiLwq+sGj3BCbnpuIuSLU6YU0HA="
@@ -35713,6 +39043,19 @@ license = [
 ]
 homepage = "https://github.com/pepengu/pepentation"
 
+[pequi-ic-ufg."0.1.0"]
+url = "https://packages.typst.org/preview/pequi-ic-ufg-0.1.0.tar.gz"
+hash = "sha256-Tb2yETsMBmgChwc0qb77tcHXszWR9pgWXihJ2F6IxyI="
+typstDeps = [
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+]
+description = "Relatório final de Iniciação Científica (IC) da UFG (não oficial"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/BrianMath/pequi-ic-ufg"
+
 [percencode."0.1.0"]
 url = "https://packages.typst.org/preview/percencode-0.1.0.tar.gz"
 hash = "sha256-uMSxUuO2bjAWwr8SQ+8jQIA4J/F0TetNAHr/MUYeqIE="
@@ -35920,6 +39263,16 @@ license = [
 ]
 homepage = "https://github.com/lucaengelhard/perlit"
 
+[pesha."0.5.0"]
+url = "https://packages.typst.org/preview/pesha-0.5.0.tar.gz"
+hash = "sha256-+9JuAtDp8NMiiFln/CLHvuE77E0OPWY18xsGw1RJ5I0="
+typstDeps = []
+description = "A clean and minimal template for your résumé or CV"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/talal/pesha"
+
 [pesha."0.4.0"]
 url = "https://packages.typst.org/preview/pesha-0.4.0.tar.gz"
 hash = "sha256-IsYeDU+O7e4KSTl9+nWJiyRgki3QikYJdoDhZF3kYBQ="
@@ -36000,6 +39353,97 @@ license = [
 ]
 homepage = "https://github.com/jan-Kulpas/pg-thesis-unofficial"
 
+[phonokit."0.8.2"]
+url = "https://packages.typst.org/preview/phonokit-0.8.2.tar.gz"
+hash = "sha256-9+gSPf3wtLhOI6ZQV7RsJtYJVOIjNlOThXiAS+MhQas="
+typstDeps = [
+    "cetz_0_5_3",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.8.1"]
+url = "https://packages.typst.org/preview/phonokit-0.8.1.tar.gz"
+hash = "sha256-t8ypShIBmjCjxO80BD5JAsSyZb4xtjocGbnebRQHdSg="
+typstDeps = [
+    "cetz_0_5_3",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.8.0"]
+url = "https://packages.typst.org/preview/phonokit-0.8.0.tar.gz"
+hash = "sha256-FG/ZNo5XmSxhs10q6IWJJJb6xV99hzV21tBsoFIXbwk="
+typstDeps = [
+    "cetz_0_5_3",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.7.0"]
+url = "https://packages.typst.org/preview/phonokit-0.7.0.tar.gz"
+hash = "sha256-qU5zQGBi0tCv8WdPJaRYH1HouK25VqvaQfVOLgXFaXI="
+typstDeps = [
+    "cetz_0_5_3",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.6.1"]
+url = "https://packages.typst.org/preview/phonokit-0.6.1.tar.gz"
+hash = "sha256-+RPoX7vUE1FEJ7PWsQlcUFuUDmQ3LipvrigAeiHgROI="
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
+[phonokit."0.6.0"]
+url = "https://packages.typst.org/preview/phonokit-0.6.0.tar.gz"
+hash = "sha256-zpmtlhG0Ctt80DmEw6bOdLNnT5mNdwXLgJvdB5dV9sY="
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
+[phonokit."0.5.19"]
+url = "https://packages.typst.org/preview/phonokit-0.5.19.tar.gz"
+hash = "sha256-sIXGkVFtZmiBhVJSfrLs+kHFQBVzmz5epJ8CdF5C2IY="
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
 [phonokit."0.5.18"]
 url = "https://packages.typst.org/preview/phonokit-0.5.18.tar.gz"
 hash = "sha256-pjc8JxgNAA+9fsWAIERgW+gh8P3QsStYBHAb0AOH/dQ="
@@ -37205,6 +40649,32 @@ license = [
     "MIT",
 ]
 
+[polycv."0.2.1"]
+url = "https://packages.typst.org/preview/polycv-0.2.1.tar.gz"
+hash = "sha256-5+Xx/hVIwbbMa8j1zlCyF5l26cOhgWFQ3CewrczschQ="
+typstDeps = [
+    "fontawesome_0_6_2",
+    "jsonschemeyst_0_0_1",
+]
+description = "A data-driven, not-a-boring CV and cover-letter template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bbinet/polycv"
+
+[polycv."0.2.0"]
+url = "https://packages.typst.org/preview/polycv-0.2.0.tar.gz"
+hash = "sha256-mT19O2JruD0gwH5p7y8GKJ3v3Usf9HwPgCMTyJV27no="
+typstDeps = [
+    "fontawesome_0_6_2",
+    "jsonschemeyst_0_0_1",
+]
+description = "A data-driven, not-a-boring CV and cover-letter template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bbinet/polycv"
+
 [polycv."0.1.1"]
 url = "https://packages.typst.org/preview/polycv-0.1.1.tar.gz"
 hash = "sha256-r8MFS77jR9GYUT5OwmcEnFpThSXhJNWY3QMP9Rf3jxI="
@@ -37388,6 +40858,44 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.3.1"]
+url = "https://packages.typst.org/preview/presentate-0.3.1.tar.gz"
+hash = "sha256-T4QBLiXCtnXKx0fvexvjJBJ/bdw1x38n0xUZt7fHa3U="
+typstDeps = [
+    "navigator_0_1_8",
+    "oxifmt_1_0_0",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
+[presentate."0.3.0"]
+url = "https://packages.typst.org/preview/presentate-0.3.0.tar.gz"
+hash = "sha256-0MKELQYB/9M3uSIklps3NIMnqh0QOud3ehBmQjPxZbs="
+typstDeps = [
+    "navigator_0_1_8",
+    "oxifmt_1_0_0",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
+[presentate."0.2.7"]
+url = "https://packages.typst.org/preview/presentate-0.2.7.tar.gz"
+hash = "sha256-rN9ueKelkGaDLAJI958sYwXlB+TP/FMJ8bnl8zk1ZN4="
+typstDeps = [
+    "navigator_0_1_8",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [presentate."0.2.6"]
 url = "https://packages.typst.org/preview/presentate-0.2.6.tar.gz"
 hash = "sha256-cSE4OJZRBVgOuCFsX6ufkGfzoIP3rDyYGKEKepSeLek="
@@ -37474,6 +40982,16 @@ license = [
 ]
 homepage = "https://github.com/pacaunt/typst-presentate"
 
+[presio."0.3.0"]
+url = "https://packages.typst.org/preview/presio-0.3.0.tar.gz"
+hash = "sha256-YHPL+BkLXq+lalvNpvKHJ+/uHumdRknBQSV2vXbpuLg="
+typstDeps = []
+description = "Attach speaker notes, embedded media and HTML animations to PDF slides for presio.xyz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benedict-armstrong/presio-typst-package"
+
 [presio."0.2.3"]
 url = "https://packages.typst.org/preview/presio-0.2.3.tar.gz"
 hash = "sha256-2x0lSH6ELcVhLgRRpEl9Z/et/QvGe4mOa9ZVPODRgXk="
@@ -37524,6 +41042,17 @@ license = [
 ]
 homepage = "https://github.com/benedict-armstrong/presio-typst-package"
 
+[pretty-cuni-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/pretty-cuni-thesis-0.1.0.tar.gz"
+hash = "sha256-wsI2NVLxiUyrkDML66qI5QE/dVArUVnqx0GtPczr6HE="
+typstDeps = []
+description = "Unofficial bachelors thesis template for Faculty of Education, Charles University (Pedagogická fakulta Univerzita Karlova"
+license = [
+    "MIT-0",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/Need44/thesis-template-typst"
+
 [pretty-hdm-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/pretty-hdm-thesis-0.1.1.tar.gz"
 hash = "sha256-wIT0YhzFOSCivAxr5Aij6ihClOQF9BAbGF552F/N93M="
@@ -37548,6 +41077,36 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.12.1"]
+url = "https://packages.typst.org/preview/primaviz-0.12.1.tar.gz"
+hash = "sha256-lI5RaBA6eKGRpRAHw3SZRJnLiAAaRwykw3eP/vVpjK8="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.12.0"]
+url = "https://packages.typst.org/preview/primaviz-0.12.0.tar.gz"
+hash = "sha256-k6dUKmCnRHRTq6wyX0YuQBvhn5aEo0cwrGCl5xZGeUM="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.11.0"]
+url = "https://packages.typst.org/preview/primaviz-0.11.0.tar.gz"
+hash = "sha256-LBv1YJGodFJwrIimzJ3mhkgwWdX1827Yp/OQasTXC/k="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [primaviz."0.10.0"]
 url = "https://packages.typst.org/preview/primaviz-0.10.0.tar.gz"
 hash = "sha256-vaOFqXinnvPbiYtFC6tw1pwlTUzgTqub4YXXTIO4IlE="
@@ -37753,6 +41312,42 @@ license = [
     "MIT",
 ]
 
+[proflycee-minimal."0.1.0"]
+url = "https://packages.typst.org/preview/proflycee-minimal-0.1.0.tar.gz"
+hash = "sha256-D68N6O0EKJbhsrROhFRWgRN63N0JOA9p2EZFjTFuU6k="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "French high-school maths after ProfLycee: trigonometric circle, equations, sequences, NumWorks screens, arithmetic, probability"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/amjmeyer/proflycee-minimal"
+
+[profmaquette-minimal."0.3.0"]
+url = "https://packages.typst.org/preview/profmaquette-minimal-0.3.0.tar.gz"
+hash = "sha256-Fb9s/IhZoDVwlBD7rivVFthp36NiV8PMRboDVP+bzSk="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "Build exercise sheets with selectable solutions"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/amjmeyer/profmaquette-minimal"
+
+[profmaquette-minimal."0.2.0"]
+url = "https://packages.typst.org/preview/profmaquette-minimal-0.2.0.tar.gz"
+hash = "sha256-4C8Wy3EUgDos7jaiAUKtGWwz4/1z9HWPmfTUoZCGSDo="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "Build exercise sheets with selectable solutions"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/amjmeyer/profmaquette-minimal"
+
 [profmaquette-minimal."0.1.0"]
 url = "https://packages.typst.org/preview/profmaquette-minimal-0.1.0.tar.gz"
 hash = "sha256-tPAaf/cK8DsfRLpvBAk43Jj8+cKo1ADwJleVuwprcgs="
@@ -37777,6 +41372,32 @@ license = [
 ]
 homepage = "https://github.com/Jac-Zac/project-isi-zac.git"
 
+[prometeu-thesis."1.2.1"]
+url = "https://packages.typst.org/preview/prometeu-thesis-1.2.1.tar.gz"
+hash = "sha256-6awVADb6zHowB/+rGnys5pfHy62K0fn8HA4DkUwjUWc="
+typstDeps = [
+    "glossarium_0_5_10",
+    "in-dexter_0_7_2",
+]
+description = "Thesis template for University of Minho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chicoferreira/prometeu-thesis"
+
+[prometeu-thesis."1.2.0"]
+url = "https://packages.typst.org/preview/prometeu-thesis-1.2.0.tar.gz"
+hash = "sha256-0QjjE8+6nlupOrS62AZpyh6YqWdscwJyQDKuVvWaGvo="
+typstDeps = [
+    "glossarium_0_5_10",
+    "in-dexter_0_7_2",
+]
+description = "Thesis template for University of Minho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chicoferreira/prometeu-thesis"
+
 [prometeu-thesis."1.1.0"]
 url = "https://packages.typst.org/preview/prometeu-thesis-1.1.0.tar.gz"
 hash = "sha256-sYe1HT+b7MljkwC8SKld8hCipM13YuuNJDxLttzb1+A="
@@ -37961,6 +41582,18 @@ license = [
 ]
 homepage = "https://codeberg.org/olangella/proteograph"
 
+[proxim."0.2.1"]
+url = "https://packages.typst.org/preview/proxim-0.2.1.tar.gz"
+hash = "sha256-pg1GrLkhVHUG2Vl/Q9MZsA5ueQ3Y89ll4ucUW1q2d98="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Labeled rectangular nodes and routed edges for drawing block diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nils-TUD/typst-proxim"
+
 [proxim."0.2.0"]
 url = "https://packages.typst.org/preview/proxim-0.2.0.tar.gz"
 hash = "sha256-SvlyEDKDlfIDEz30FmlQXRH8NIIkhAcnD/PygivabNk="
@@ -38156,6 +41789,16 @@ license = [
     "MIT",
 ]
 
+[pzai-expose-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/pzai-expose-unofficial-0.1.0.tar.gz"
+hash = "sha256-EJEGJ9EXCNiJZflk3OPW/izdh+mdMVLXhNwCZPbvz40="
+typstDeps = []
+description = "Unofficial template for PHD expose for the Promotionszentrum Angewandte Informatik"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MedSim9906/pzai-expose-typst"
+
 [qcm."0.1.0"]
 url = "https://packages.typst.org/preview/qcm-0.1.0.tar.gz"
 hash = "sha256-shMmfVqt45WiVjiXyPmZTxuOrD2XyVODjV4VQcbYwWs="
@@ -38580,6 +42223,28 @@ license = [
 ]
 homepage = "https://github.com/gabdumal/quati_abnt"
 
+[quati-curriculum."0.1.0"]
+url = "https://packages.typst.org/preview/quati-curriculum-0.1.0.tar.gz"
+hash = "sha256-qIiW+izM5yh/rDBZUBQeiT/aPvsmSQWdiYuo73aqYDw="
+typstDeps = [
+    "iconify_0_5_3",
+]
+description = "Modern and colorful Curriculum Vitae, with icons"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gabdumal/quati_curriculum"
+
+[quest."0.3.0"]
+url = "https://packages.typst.org/preview/quest-0.3.0.tar.gz"
+hash = "sha256-KUYjXVBK/LWYN0/cIKLM+Y0DpBurilydK+gjsKyULws="
+typstDeps = []
+description = "Write compact quizzes and tests"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kevinlin1/quest"
+
 [quest."0.2.0"]
 url = "https://packages.typst.org/preview/quest-0.2.0.tar.gz"
 hash = "sha256-TMJqLaCC6mwmRtySX2ca0otiD38K5QGAMyz+XQTa2TU="
@@ -38814,6 +42479,18 @@ license = [
 ]
 homepage = "https://github.com/artomweb/Quick-Sip-Typst-Template"
 
+[quick-vertex."0.2.0"]
+url = "https://packages.typst.org/preview/quick-vertex-0.2.0.tar.gz"
+hash = "sha256-4+F+kdko0MxfdmQzPcPqvW1Q21wXWJ6O1h91ky4ArSY="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Feasible region plots for two-variable linear programming: bounded/unbounded regions, unique/multiple optima, level lines and gradient, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/quick-vertex"
+
 [quick-vertex."0.1.1"]
 url = "https://packages.typst.org/preview/quick-vertex-0.1.1.tar.gz"
 hash = "sha256-2cb53ekOcuUBzimSs+w/I60KrPXG1htgPwWtSe0jXJo="
@@ -38976,6 +42653,22 @@ license = [
 ]
 homepage = "https://github.com/h-jangra/quill-assignment"
 
+[quire."0.1.0"]
+url = "https://packages.typst.org/preview/quire-0.1.0.tar.gz"
+hash = "sha256-9RjG2JpkaRWL0A39hdEFagzPcg8Bd+SLpSeHOYIoP0s="
+typstDeps = [
+    "codly_1_3_0",
+    "hydra_0_6_3",
+    "num2words_0_2_0",
+    "theorion_0_6_0",
+]
+description = "Classical books, reports and articles in EB Garamond"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/mariovagomarzal/quire"
+
 [quizforge."0.1.0"]
 url = "https://packages.typst.org/preview/quizforge-0.1.0.tar.gz"
 hash = "sha256-xCoMQkXuekmb/IbDmf51B8CCO+y4Iik6yFuA3s7lUdU="
@@ -39024,6 +42717,26 @@ license = [
 ]
 homepage = "https://github.com/yusancky/railynx"
 
+[ransom."0.1.1"]
+url = "https://packages.typst.org/preview/ransom-0.1.1.tar.gz"
+hash = "sha256-ZrheVLtCuM6E6kLzg4OPmaLtDFFl7wqbUyy3AUhDwRE="
+typstDeps = []
+description = "Generate cut-out letters and ransom notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kianelbo/ransom"
+
+[ransom."0.1.0"]
+url = "https://packages.typst.org/preview/ransom-0.1.0.tar.gz"
+hash = "sha256-buIFFq7QCmjwrD91KVtBNqU6rIAET3UhYBogGjGXPT0="
+typstDeps = []
+description = "Generate cut-out letters and ransom notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kianelbo/ransom"
+
 [rasko-europass."1.0.0"]
 url = "https://packages.typst.org/preview/rasko-europass-1.0.0.tar.gz"
 hash = "sha256-V1xuONjjyIVWNzFSAtkgz4bI7gaFwL9YNqYxqkjksl4="
@@ -39064,6 +42777,34 @@ license = [
 ]
 homepage = "https://github.com/An-314/ratchet"
 
+[ratsch-bmim."0.5.1"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.5.1.tar.gz"
+hash = "sha256-c60UVDM8cgU+sWrqNLE5okK/bLI/V6pd4+FgijC3Lcw="
+typstDeps = [
+    "rustycure_0_2_0",
+    "theorion_0_6_0",
+    "touying_0_8_0",
+]
+description = "Template for articles/exams/exercises/flyers/labs/lectures/letters/posters/reports/slides/theses/workbooks by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
+[ratsch-bmim."0.5.0"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.5.0.tar.gz"
+hash = "sha256-SFw96YGYA6EaL6zWiaUuBiGFz66WWOSqISnTXEKTcsc="
+typstDeps = [
+    "rustycure_0_2_0",
+    "theorion_0_6_0",
+    "touying_0_8_0",
+]
+description = "Template for articles/exams/exercises/flyers/labs/lectures/letters/posters/reports/slides/theses/workbooks by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
 [ratsch-bmim."0.4.1"]
 url = "https://packages.typst.org/preview/ratsch-bmim-0.4.1.tar.gz"
 hash = "sha256-dHHFhbPUmgILO4M2lz9QwsbHCKjXjGeJ/Q3iWKZnrjQ="
@@ -39114,6 +42855,16 @@ license = [
 ]
 homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
 
+[readable-classic."0.1.0"]
+url = "https://packages.typst.org/preview/readable-classic-0.1.0.tar.gz"
+hash = "sha256-8vEjNqSA377Nso2ShTiNcy0hN3dZbSukaMTtNL3Uipc="
+typstDeps = []
+description = "Serif one-page resume with centered section headings"
+license = [
+    "MIT",
+    "MIT-0",
+]
+
 [ready-acm-dtu-ux."0.1.0"]
 url = "https://packages.typst.org/preview/ready-acm-dtu-ux-0.1.0.tar.gz"
 hash = "sha256-iBPQniPBZ3CAbBU8z8atUeLkTWuMyeYh68Fz7L6InT4="
@@ -39212,6 +42963,16 @@ license = [
 ]
 homepage = "https://github.com/sjfhsjfh/typst-relescope"
 
+[remetente."0.3.0"]
+url = "https://packages.typst.org/preview/remetente-0.3.0.tar.gz"
+hash = "sha256-iFmJq5e/HJtcBGdmqx+RqDWiybDpEQLXuOxVK/GCAXs="
+typstDeps = []
+description = "A professional letter template with a colored header band"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/remetente"
+
 [remetente."0.2.0"]
 url = "https://packages.typst.org/preview/remetente-0.2.0.tar.gz"
 hash = "sha256-jf+FCH2o7qb8sb9njUkIeh8TOX1fs+A6mCaAq0I8hCg="
@@ -39398,6 +43159,16 @@ license = [
 ]
 homepage = "https://github.com/xkevio/retrofit"
 
+[revisio."0.3.0"]
+url = "https://packages.typst.org/preview/revisio-0.3.0.tar.gz"
+hash = "sha256-SMGnjmqAQkE2cuyTk+LWHlsad78yBC3L1VuFO8gTMrw="
+typstDeps = []
+description = "Word-style review comments: hidden by default, shown as highlighted text with notes in a right-hand margin"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/p8094/typst-revisio"
+
 [revtyp."0.15.0"]
 url = "https://packages.typst.org/preview/revtyp-0.15.0.tar.gz"
 hash = "sha256-rtfQJrmE6pvbOQ6h/OgfKwNM/FRPdyRs1iEKlgeVGHE="
@@ -39697,6 +43468,36 @@ license = [
 ]
 homepage = "https://github.com/ThatOneCalculator/riesketcher"
 
+[riffle."0.2.1"]
+url = "https://packages.typst.org/preview/riffle-0.2.1.tar.gz"
+hash = "sha256-9BNSyuzKSi0eMTUiZRw1a7sur2GdCBALW8XsZNUbzJA="
+typstDeps = []
+description = "Reflow content into new margins in the middle of a page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sses7757/typst-riffle"
+
+[riffle."0.2.0"]
+url = "https://packages.typst.org/preview/riffle-0.2.0.tar.gz"
+hash = "sha256-l9B1Z+/PtXyPYPejEmB79Qhqu8W0mCR3C0xmfCph824="
+typstDeps = []
+description = "Reflow content into new margins in the middle of a page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sses7757/typst-riffle"
+
+[riffle."0.1.0"]
+url = "https://packages.typst.org/preview/riffle-0.1.0.tar.gz"
+hash = "sha256-VuVWnVZcrDZzfW5qKSMAFnW2A4BK9jaTBC23COceWh4="
+typstDeps = []
+description = "Reflow content into new margins in the middle of a page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sses7757/typst-riffle"
+
 [riichinator."0.1.1"]
 url = "https://packages.typst.org/preview/riichinator-0.1.1.tar.gz"
 hash = "sha256-+0oOqWaVxPv0pD8c2j1qxk1APKNxIDRkjl6+710HiG8="
@@ -39915,6 +43716,28 @@ license = [
 ]
 homepage = "https://github.com/typst-community/rowmantic"
 
+[rt-sched."0.0.2"]
+url = "https://packages.typst.org/preview/rt-sched-0.0.2.tar.gz"
+hash = "sha256-GZYqIyWSmO8SbcUrIljLjgdLNB8e4krwmT5BCAWoWHU="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Plot scheduling of real-time systems"
+license = [
+    "LGPL-3.0-or-later",
+]
+
+[rt-sched."0.0.1"]
+url = "https://packages.typst.org/preview/rt-sched-0.0.1.tar.gz"
+hash = "sha256-pJ8llnxhzPyf6LTBdY9QORtgzVMMMe+nuHzvq38VcVQ="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Plot scheduling of real-time systems"
+license = [
+    "LGPL-3.0-or-later",
+]
+
 [rubber-article."0.5.2"]
 url = "https://packages.typst.org/preview/rubber-article-0.5.2.tar.gz"
 hash = "sha256-lRU05qWeqwFD9kK1ROwnwBwbvsRy1Tv7pc+vcfc1+8E="
@@ -40175,6 +43998,40 @@ license = [
 ]
 homepage = "https://github.com/Shumpei-Tanaka/typst-s6t5-page-bordering"
 
+[saar-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/saar-thesis-0.2.0.tar.gz"
+hash = "sha256-Svd7o0dp/Dh7uQuuq0vCiJDrUzNUWHzehwiKppvfbrg="
+typstDeps = []
+description = "Thesis template for Saarland University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alanssitis/saar-thesis"
+
+[saar-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/saar-thesis-0.1.1.tar.gz"
+hash = "sha256-cvjLUPgh9Av2q7c1tikOUHiLgWkafRfUSEXiv8FHtOE="
+typstDeps = [
+    "pergamon_0_8_0",
+]
+description = "Thesis template for Saarland University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alanssitis/saar-thesis"
+
+[saar-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/saar-thesis-0.1.0.tar.gz"
+hash = "sha256-/yxIrQatkxv/edvIQSSTlU0YvekwkKvYhM4utTC1YQk="
+typstDeps = [
+    "pergamon_0_8_0",
+]
+description = "Thesis template for Saarland University"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alanssitis/saar-thesis"
+
 [salsa-dip."0.1.0"]
 url = "https://packages.typst.org/preview/salsa-dip-0.1.0.tar.gz"
 hash = "sha256-C2uA6nTd5wCYZf1dzjOqQt0nfHzjs8GePLOs4LEwlQE="
@@ -40185,6 +44042,48 @@ license = [
 ]
 homepage = "https://gitlab.com/ashplasek/salsa-dip"
 
+[sang-math."1.1.2"]
+url = "https://packages.typst.org/preview/sang-math-1.1.2.tar.gz"
+hash = "sha256-cTBAiO66ceaNvRkuQwUAIjQnLYevvis3W0P1Edifwag="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_3",
+    "touying_0_8_0",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT hình học CeTZ, thư viện phiếu OMR và lớp kiểu chữ toán chuẩn LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.1.1"]
+url = "https://packages.typst.org/preview/sang-math-1.1.1.tar.gz"
+hash = "sha256-s/37/GK8Z4mT3s9NYHzWLZx2GT/E2PDyeVO0AOagy74="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_2",
+    "touying_0_8_0",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT hình học CeTZ, thư viện phiếu OMR và lớp kiểu chữ toán chuẩn LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
+[sang-math."1.1.0"]
+url = "https://packages.typst.org/preview/sang-math-1.1.0.tar.gz"
+hash = "sha256-zZ3gpJsEQcNtNvXLEiUWB/8MB0sDkyj4/FFMH9DOFVM="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_2",
+    "touying_0_8_0",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT và hình học CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
 [sang-math."1.0.6"]
 url = "https://packages.typst.org/preview/sang-math-1.0.6.tar.gz"
 hash = "sha256-PXpXNKByRFJEcEE/lduD3BCUZvzh9oXl/AgAda1+hVE="
@@ -40347,6 +44246,31 @@ license = [
 ]
 homepage = "https://github.com/pacaunt/sanor"
 
+[sapling."0.1.0"]
+url = "https://packages.typst.org/preview/sapling-0.1.0.tar.gz"
+hash = "sha256-TPbRRSgyMoTe5glpTvKRwJZShFaW/BcjV6pMYOQ8Vt8="
+typstDeps = []
+description = "Draw binary trees, AVL trees, heaps, treaps and B-trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/revo2123/sapling"
+
+[satz."0.2.0"]
+url = "https://packages.typst.org/preview/satz-0.2.0.tar.gz"
+hash = "sha256-srTdq2FjnEmUbOSnpSPr8sycHvnoeFBTHDtWr00I6JI="
+typstDeps = [
+    "cades_0_3_1",
+    "cheq_0_4_0",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+]
+description = "A unified document class for everyday documents — letters, invoices, reports, journals, and grant proposals. Inspired by KOMA-Script"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kylekahraman/satz"
+
 [satz."0.1.1"]
 url = "https://packages.typst.org/preview/satz-0.1.1.tar.gz"
 hash = "sha256-tD1rObceo+L+aA9lghMCcMfHDkakFAaiUDuqTDN9mno="
@@ -40405,6 +44329,18 @@ license = [
 ]
 homepage = "https://github.com/GiggleLiu/scenery"
 
+[scholarline-cv."0.1.0"]
+url = "https://packages.typst.org/preview/scholarline-cv-0.1.0.tar.gz"
+hash = "sha256-MXt3yBRJ+L995K6SaTmNTe6haNdKmBAwWnAA3Ui2/MA="
+typstDeps = []
+description = "Minimal, monochrome academic CV with plugins"
+license = [
+    "MIT",
+    "MIT-0",
+    "ISC",
+]
+homepage = "https://github.com/KevinHuge/scholarline-cv"
+
 [scholarly-epfl-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/scholarly-epfl-thesis-0.2.0.tar.gz"
 hash = "sha256-9TEz/jV7P1edbqYIlQoZ4581sK4UBQMpn3oZWlxtwxg="
@@ -40455,6 +44391,36 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.26.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.26.0.tar.gz"
+hash = "sha256-tiY8f93YPweBINyVokRQJVHMizDiczj85dbJ8SYoD2o="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.25.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.25.0.tar.gz"
+hash = "sha256-Ta7xy2DxAcHxx+U4n09XCKXizs2ulx7EJfkgN054ncY="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.24.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.24.0.tar.gz"
+hash = "sha256-/aLnvirMdWC5TImEfp5/Zf8qo+szHeI1oEJVNXnXL88="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.23.1"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.23.1.tar.gz"
 hash = "sha256-bdDLrOa0fBQXzYDid/zP9xTiihquutL0V11rgkfLKNQ="
@@ -40926,6 +44892,20 @@ license = [
 ]
 homepage = "https://www.github.com/carlxw/screenplay-scripted"
 
+[scribbling-hm."0.1.12"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.12.tar.gz"
+hash = "sha256-F1eJIz+U2rTl4GiDqoAKMN5NlGMb9cEdhBnKqDup2WM="
+typstDeps = [
+    "datify_1_3_0",
+    "glossarium_0_5_10",
+    "zebraw_0_6_3",
+]
+description = "Unofficial thesis, report and paper template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.11"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.11.tar.gz"
 hash = "sha256-2UZ0/HOcK8ha0wAxPAjeuZJqH+lZocv68W0msz9Hstc="
@@ -41236,6 +45216,24 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-exp-report"
 
+[sdu-smpl-slides."0.1.0"]
+url = "https://packages.typst.org/preview/sdu-smpl-slides-0.1.0.tar.gz"
+hash = "sha256-V1xpyjlKJMvRQL3uf5G6s6mEitlZF+WlYkQEdjXbsW0="
+typstDeps = [
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gentle-clues_1_3_1",
+    "lovelace_0_3_1",
+    "pinit_0_2_2",
+    "touying_0_8_0",
+]
+description = "Touying slides with Shandong University styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xmdjy/sdu-touying-template"
+
 [sdu-touying-simpl."1.1.0"]
 url = "https://packages.typst.org/preview/sdu-touying-simpl-1.1.0.tar.gz"
 hash = "sha256-igfZhZaCmDdQrGmia11Y1o0hvo2xDEYxhFx3q3AuTGc="
@@ -41402,6 +45400,32 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
 
+[sdust."0.2.1"]
+url = "https://packages.typst.org/preview/sdust-0.2.1.tar.gz"
+hash = "sha256-1cJHBtgdZqODUkqLV15VeOXJi98v2vXrLzBe92j3CEI="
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
+[sdust."0.2.0"]
+url = "https://packages.typst.org/preview/sdust-0.2.0.tar.gz"
+hash = "sha256-PT6oR5sdclx1iI8usFzNpYsAi7Q3EmhU7NNQpON8keA="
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
 [sdust."0.1.0"]
 url = "https://packages.typst.org/preview/sdust-0.1.0.tar.gz"
 hash = "sha256-L32meDLfe349ixa/tCy/RSIoI1llW15iDdzEqslaBPw="
@@ -41504,6 +45528,32 @@ license = [
 ]
 homepage = "https://github.com/MLNW/typst-packages"
 
+[sepia-memo."0.4.1"]
+url = "https://packages.typst.org/preview/sepia-memo-0.4.1.tar.gz"
+hash = "sha256-CmXl6DGbA5dpzq469j76Chj6uvG13yVY+GTcvx51Kds="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "Research memos on aged paper, in English or Chinese"
+license = [
+    "CC-BY-SA-4.0",
+    "MIT-0",
+]
+homepage = "https://github.com/ChennoShen239/sepia-memo"
+
+[sepia-memo."0.3.0"]
+url = "https://packages.typst.org/preview/sepia-memo-0.3.0.tar.gz"
+hash = "sha256-ukNaQompsOs15TIkXjHjkqLIeeZya2B+ZJfQV72plIU="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "Research memos with cream paper, classical typography, and torn-paper emphasis blocks"
+license = [
+    "CC-BY-SA-4.0",
+    "MIT-0",
+]
+homepage = "https://github.com/ChennoShen239/sepia-memo"
+
 [sepia-memo."0.2.0"]
 url = "https://packages.typst.org/preview/sepia-memo-0.2.0.tar.gz"
 hash = "sha256-jjWsKTuqWO5GMHbh5vD2OprQdPlV+LjViY3QD2qygEw="
@@ -41577,6 +45627,16 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/sertyp"
 
+[setsuna."0.1.0"]
+url = "https://packages.typst.org/preview/setsuna-0.1.0.tar.gz"
+hash = "sha256-/BPnl3EqSu/WiMJa14tFRt4PGoNSNdK4cg1nqg2zJFY="
+typstDeps = []
+description = "Freeze a moment of style state"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-setsuna"
+
 [shadowed."0.4.0"]
 url = "https://packages.typst.org/preview/shadowed-0.4.0.tar.gz"
 hash = "sha256-p5BTT5g/lNerd3Kv8ahw4HI2GrLU09zB2T7RLHPB/44="
@@ -41723,6 +45783,31 @@ license = [
 ]
 homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
+[sheaffer-notes."0.1.1"]
+url = "https://packages.typst.org/preview/sheaffer-notes-0.1.1.tar.gz"
+hash = "sha256-ARiXlHjsXETMvdjR4z+bE8/O191HKqgHRlWOzLI3aGM="
+typstDeps = [
+    "commute_0_3_0",
+    "wrap-it_0_1_1",
+]
+description = "Print-friendly course notes with theorems and proofs"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/xegors/sheaffer"
+
+[sheaffer-notes."0.1.0"]
+url = "https://packages.typst.org/preview/sheaffer-notes-0.1.0.tar.gz"
+hash = "sha256-LUxUMNxSaitkSkLelruajmMRb3aNabKrcUncEUDmpYg="
+typstDeps = [
+    "wrap-it_0_1_1",
+]
+description = "Print-friendly course notes with theorems and proofs"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/xegors/sheaffer"
+
 [sheetstorm."0.5.1"]
 url = "https://packages.typst.org/preview/sheetstorm-0.5.1.tar.gz"
 hash = "sha256-3d1qePFO6T7eyg7AoFzx5epb7qFo8VS5J8+VqX1cXsI="
@@ -41981,6 +46066,26 @@ license = [
 ]
 homepage = "https://github.com/QzxTaqtaq/shit-typst-template"
 
+[shiyin-reader."0.2.0"]
+url = "https://packages.typst.org/preview/shiyin-reader-0.2.0.tar.gz"
+hash = "sha256-s1bFz6YQbDJTuuXJTCnjTTeulGkGGXbKUYD+jLyx2IM="
+typstDeps = []
+description = "Chinese poetry reader with pinyin, short notes, and multi-column pages"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-shiyin-reader"
+
+[shiyin-reader."0.1.0"]
+url = "https://packages.typst.org/preview/shiyin-reader-0.1.0.tar.gz"
+hash = "sha256-KifFdWNdo/BRNhqxYqt8bAqQWV4ffC/QsT0hDpClwd4="
+typstDeps = []
+description = "Chinese poetry reader with pinyin, short notes, and multi-column pages"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-shiyin-reader"
+
 [shokumu-keirekisho-ofa."0.1.0"]
 url = "https://packages.typst.org/preview/shokumu-keirekisho-ofa-0.1.0.tar.gz"
 hash = "sha256-Zqt8aK3D9AIH2n5nsr5m5UGlCV28/d14BD5guPMdFtg="
@@ -42132,6 +46237,18 @@ license = [
     "MIT",
 ]
 
+[shuimu-touying."0.5.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.5.0.tar.gz"
+hash = "sha256-tcIi6Et8VkhAQUcqzQOJZzBRJGFbWiEY2eODBZP9an8="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Beamer-style Touying slides in Tsinghua purple"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
 [shuimu-touying."0.4.1"]
 url = "https://packages.typst.org/preview/shuimu-touying-0.4.1.tar.gz"
 hash = "sha256-CT5feWSyZuIk57L8TDK0PsvRE4xgRA2ZV7aIJ8mowh8="
@@ -42699,6 +46816,16 @@ license = [
     "MIT",
 ]
 
+[simple-academic-cv."0.1.0"]
+url = "https://packages.typst.org/preview/simple-academic-cv-0.1.0.tar.gz"
+hash = "sha256-8wxyNOBfn1RzfxV9XJwWVBKRxkwbYDBpuW8UeK3QDKk="
+typstDeps = []
+description = "Simple (academic) CV"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/banana-bred/simple-academic-cv"
+
 [simple-bupt-report."0.1.1"]
 url = "https://packages.typst.org/preview/simple-bupt-report-0.1.1.tar.gz"
 hash = "sha256-BaR7WO5wwLjd6PlihGms1W9r/OKNs3zUqHzrg4FyZWk="
@@ -42731,6 +46858,28 @@ license = [
 ]
 homepage = "https://github.com/stanlrt/typst-simple-cheatsheet"
 
+[simple-cornell-notes."0.1.0"]
+url = "https://packages.typst.org/preview/simple-cornell-notes-0.1.0.tar.gz"
+hash = "sha256-ReUZzB7vvD45EoLKPBE88Hu6T5MBcKGNb9yOcmJqgD0="
+typstDeps = []
+description = "Customizable Cornell Notes for typed or handwriten notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kn0kh/simple-cornell-notes"
+
+[simple-cs."1.0.1"]
+url = "https://packages.typst.org/preview/simple-cs-1.0.1.tar.gz"
+hash = "sha256-8gt1qcanR3uLjvaVqUA6fwp7py98x/Lf/8n9JvVEZVo="
+typstDeps = [
+    "hydra_0_6_3",
+]
+description = "A template for Ecole CentraleSupelec"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/unplanned/simple-cs"
+
 [simple-csp."0.1.0"]
 url = "https://packages.typst.org/preview/simple-csp-0.1.0.tar.gz"
 hash = "sha256-kVZAnvbemJv6rVM+0+yTMNVVixgghXXaGmO7EA12lzM="
@@ -42741,6 +46890,26 @@ license = [
 ]
 homepage = "https://github.com/DaraMac/simple-csp"
 
+[simple-ctu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/simple-ctu-thesis-0.1.0.tar.gz"
+hash = "sha256-FdZ67fbHL8VCb48/0CLt+jRJUn0Io1TfXKohqjjucLU="
+typstDeps = []
+description = "Thesis and reports at CTU in Prague"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Petr-Chalupa/Typst-CTU-Thesis"
+
+[simple-cv."0.1.0"]
+url = "https://packages.typst.org/preview/simple-cv-0.1.0.tar.gz"
+hash = "sha256-/dDXR/GaEdG2zPxeW/AnOt8spTEw6ZN0195WVvxkb7g="
+typstDeps = []
+description = "A simple curriculum vitae"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yuanlx27/simple-cv"
+
 [simple-cvut-report."0.2.0"]
 url = "https://packages.typst.org/preview/simple-cvut-report-0.2.0.tar.gz"
 hash = "sha256-kmtCoNO2j8pEXAk1wNaCwZzyNlh/aQbqZLVaugw5zDo="
@@ -42838,6 +47007,23 @@ license = [
 ]
 homepage = "https://gitlab.inria.fr/soliman/inria-touying-theme"
 
+[simple-ntnu-report."0.1.3"]
+url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.3.tar.gz"
+hash = "sha256-26IdXDsomRzNAnlFvIoVnnAjbcXvL/u67QXlfBXYz08="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "icu-datetime_0_2_2",
+    "swank-tex_0_1_0",
+    "zero_0_7_1",
+]
+description = "Shorter academic reports at NTNU in Trondheim"
+license = [
+    "AGPL-3.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/torsteinnh/simple-ntnu-report"
+
 [simple-ntnu-report."0.1.2"]
 url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.2.tar.gz"
 hash = "sha256-iUu2XA/Yr9ioElNlOHxoTKr+VjvVWlYrDq5wBOOmvag="
@@ -42897,6 +47083,18 @@ license = [
 ]
 homepage = "https://github.com/Easecond/nwu-academic-year-paper"
 
+[simple-plot."1.1.1"]
+url = "https://packages.typst.org/preview/simple-plot-1.1.1.tar.gz"
+hash = "sha256-YxiDG/AJSWx1d1QBZdy+Eo9te9c2hZAcyJDdU6weKHQ="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Simple, pgfplots-like function plotting for math and science"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
 [simple-plot."1.1.0"]
 url = "https://packages.typst.org/preview/simple-plot-1.1.0.tar.gz"
 hash = "sha256-N+JCurbL2LU9p7FzmEVPoxvQkSp/WvGBBsUQVPfo660="
@@ -43154,6 +47352,19 @@ license = [
 ]
 homepage = "https://github.com/soliprem/unibo-thesis-template"
 
+[simple-unimi-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/simple-unimi-thesis-0.2.0.tar.gz"
+hash = "sha256-K3HNP6tGzupdHFhlwAOO0nxtbQpUHe/urfGojgSSonU="
+typstDeps = [
+    "touying_0_8_0",
+    "zebraw_0_6_3",
+]
+description = "Unofficial thesis and presentation template for the University of Milan"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/Template-Tesi-UniMi"
+
 [simple-unimi-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/simple-unimi-thesis-0.1.1.tar.gz"
 hash = "sha256-h0CcR+clENTBbDKKv0EsWQ8AAEnWpp+mBurEv2IxRgU="
@@ -43263,6 +47474,19 @@ license = [
     "MIT",
 ]
 
+[simply-ysu-touying."0.2.0"]
+url = "https://packages.typst.org/preview/simply-ysu-touying-0.2.0.tar.gz"
+hash = "sha256-a4uB04pPyyrTrhBam5g5bbmwPGw58UQM7nWyOZ+TNOU="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Yanshan University defense-style slides for Touying, with speaker notes"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bahayonghang/simply-ysu-touying"
+
 [simply-ysu-touying."0.1.0"]
 url = "https://packages.typst.org/preview/simply-ysu-touying-0.1.0.tar.gz"
 hash = "sha256-5fNP2RDAhfya/kryEYPin5Og/zwgZAz6Jgy27cuSJjE="
@@ -43317,6 +47541,17 @@ license = [
 ]
 homepage = "https://github.com/towoe/slate-geometry"
 
+[sleek-cvut-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/sleek-cvut-thesis-0.1.0.tar.gz"
+hash = "sha256-JA63Ah6fo5dl74ANGAWJrRuyPdNLUCcFdu9CkYN8It4="
+typstDeps = []
+description = "Unofficial thesis layout for ČVUT (CTU in Prague"
+license = [
+    "MIT-0",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/firu11/sleek-cvut-thesis"
+
 [sleek-university-assignment."0.1.0"]
 url = "https://packages.typst.org/preview/sleek-university-assignment-0.1.0.tar.gz"
 hash = "sha256-yxbLt/VNoK/CgiW5DDlT5yksV4loWoKdLXQ7BFMwlCg="
@@ -43388,6 +47623,37 @@ license = [
 ]
 homepage = "https://github.com/Lukinhasram/slr8"
 
+[slydekit."0.5.2"]
+url = "https://packages.typst.org/preview/slydekit-0.5.2.tar.gz"
+hash = "sha256-bhx51/Qu5DyqIJ9SzeFtxQeIue9H2UqmMZcfudaqGK8="
+typstDeps = [
+    "cetz_0_5_3",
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
+[slydekit."0.5.1"]
+url = "https://packages.typst.org/preview/slydekit-0.5.1.tar.gz"
+hash = "sha256-j7DcpjQrAMsqfoNpLxT47WC6IminpG5/2By+ujc64uY="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "lilaq_0_6_0",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
 [slydekit."0.5.0"]
 url = "https://packages.typst.org/preview/slydekit-0.5.0.tar.gz"
 hash = "sha256-VIfNaLwvXlA/i6jiYWmcDyvg+jREXmfAPUpu8nWKyD8="
@@ -43535,6 +47801,19 @@ license = [
     "MIT",
 ]
 
+[smartaref."0.1.2"]
+url = "https://packages.typst.org/preview/smartaref-0.1.2.tar.gz"
+hash = "sha256-jp6UwbHwJhku7MfQlt9WzAPHW5XE1/kiTxyQssAtHZE="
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
 [smartaref."0.1.1"]
 url = "https://packages.typst.org/preview/smartaref-0.1.1.tar.gz"
 hash = "sha256-Kzl88M3eBtwpam/brXlHhscu7pvad7W19hH6Tn+CA48="
@@ -43772,6 +48051,54 @@ license = [
 ]
 homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
 
+[solveng."3.0.0"]
+url = "https://packages.typst.org/preview/solveng-3.0.0.tar.gz"
+hash = "sha256-lgk9KN3nwydxbVy3n8W/Mna5Dxy/3NuHv0iMPSQUe8M="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Calculate the math you write, with units and every step shown"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BierDav/solveng"
+
+[solveng."2.0.0"]
+url = "https://packages.typst.org/preview/solveng-2.0.0.tar.gz"
+hash = "sha256-0lGkORsBkgbi0wGCMGS/g9nYwacDiotoo9k5g5vAW2U="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Calculate the math you write, with units and every step shown"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BierDav/solveng"
+
+[solveng."1.0.0"]
+url = "https://packages.typst.org/preview/solveng-1.0.0.tar.gz"
+hash = "sha256-dNjUyX0j3NEn39D3qhUcV4zXoEVtpgyxAioEINHuaWs="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Calculate the math you write, with units and every step shown"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BierDav/solveng"
+
+[solveng."0.1.0"]
+url = "https://packages.typst.org/preview/solveng-0.1.0.tar.gz"
+hash = "sha256-FcUE6J4+Eanf1bhhVSQgpzMc3Y8hXT3IPAoJ2A91GGc="
+typstDeps = [
+    "simple-plot_1_1_0",
+]
+description = "Calculate the math you write, with units and every step shown"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BierDav/solveng"
+
 [solving-physics."0.1.0"]
 url = "https://packages.typst.org/preview/solving-physics-0.1.0.tar.gz"
 hash = "sha256-aioIHCKBnf8BBlYvO1UtrQ27o1/oCEvRieY1I29V3Sg="
@@ -43998,6 +48325,32 @@ license = [
 ]
 homepage = "https://github.com/YouXam/soviet-matrix"
 
+[spbu-theses-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/spbu-theses-unofficial-0.1.0.tar.gz"
+hash = "sha256-+dPN5UY/s33JgGIielXleIzPs6vZgcpBbpiciOCabJA="
+typstDeps = [
+    "acrostiche_0_7_0",
+]
+description = "Research report (НИР) and thesis at Saint Petersburg State University, formatted per GOST 7.32-2017"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Pepengu/spbu-theses-unofficial"
+
+[specsnip."0.1.0"]
+url = "https://packages.typst.org/preview/specsnip-0.1.0.tar.gz"
+hash = "sha256-sL3OTCjJWkNJXzEGYKtia/SbfJLC61NdRqD/YBXtyZ0="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "tidy_0_4_3",
+]
+description = "A package to query C code and headers using Tree-Sitter"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/specsnip"
+
 [spicky."0.1.0"]
 url = "https://packages.typst.org/preview/spicky-0.1.0.tar.gz"
 hash = "sha256-BnQ2WpntyXtlDrFAySi9P0XgqVUbesAovrOVM8m1S94="
@@ -44078,6 +48431,18 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-spreet-package"
 
+[sprig."0.8.0"]
+url = "https://packages.typst.org/preview/sprig-0.8.0.tar.gz"
+hash = "sha256-34Lf4Pe0JSPgbW3ewfm0MlFH+seU3CfyZC8Yyhcqd6Q="
+typstDeps = [
+    "nibart_0_3_0",
+]
+description = "Content-sized mind maps in six layouts with custom shapes and text bounds"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/sprig"
+
 [sprig."0.1.0"]
 url = "https://packages.typst.org/preview/sprig-0.1.0.tar.gz"
 hash = "sha256-yZ4+je1yET26cvnGIhFekgOBXyUopgsG+Cb4gjiO0H8="
@@ -44107,6 +48472,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/springer-spaniel"
 
+[sprintf."0.1.1"]
+url = "https://packages.typst.org/preview/sprintf-0.1.1.tar.gz"
+hash = "sha256-uoq5pOC6HJfJiMJ5lVRj5J8eR9XG0cxWnxWLI2xK064="
+typstDeps = []
+description = "`%`-style (printf) str format"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nimtypst/sprintf"
+
 [sprintf."0.1.0"]
 url = "https://packages.typst.org/preview/sprintf-0.1.0.tar.gz"
 hash = "sha256-9heRg++Qq76cp3LR02bL05M8XFU03hyGDw47mLa6k/4="
@@ -44263,6 +48638,20 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-stack-pointer"
 
+[stacked."0.2.0"]
+url = "https://packages.typst.org/preview/stacked-0.2.0.tar.gz"
+hash = "sha256-kJXR0dvWO2KfxySZbaAbEo6PU1YJ3mqL8lgNmNBPj4I="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "tidy_0_4_3",
+]
+description = "Stacked cubes and dices,\nsolids sections and nets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/stacked"
+
 [stacked."0.1.0"]
 url = "https://packages.typst.org/preview/stacked-0.1.0.tar.gz"
 hash = "sha256-ZuDpFBxVGt7khgWVogMJiWYe4z8oiR/2mQFkwf8mDIs="
@@ -44277,6 +48666,16 @@ license = [
 ]
 homepage = "https://github.com/Akilon27/stacked"
 
+[stagehand."0.2.0"]
+url = "https://packages.typst.org/preview/stagehand-0.2.0.tar.gz"
+hash = "sha256-vN70j+HW3mL/n25axUAf+xpmtfrRyQYfjIxY5Wf2awg="
+typstDeps = []
+description = "Easily create beautiful stageplays"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aarquelle/stagehand"
+
 [stagehand."0.1.0"]
 url = "https://packages.typst.org/preview/stagehand-0.1.0.tar.gz"
 hash = "sha256-gKT0JP+yAYFaBmt8b5wfAjQ0gyQB0NbCmXAcz3Yn+UQ="
@@ -44287,6 +48686,16 @@ license = [
 ]
 homepage = "https://github.com/aarquelle/stagehand"
 
+[stair-division."0.1.1"]
+url = "https://packages.typst.org/preview/stair-division-0.1.1.tar.gz"
+hash = "sha256-O0h5cbmU6X4VPmyDeYw/mNfUYANzSKfNGMXKx+AADUc="
+typstDeps = []
+description = "Synthetic division (Ruffini's rule) tableaux: the three-row division box and the stacked factorization staircase. Computes the arithmetic and draws it, no dependencies"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/stair-division"
+
 [stair-division."0.1.0"]
 url = "https://packages.typst.org/preview/stair-division-0.1.0.tar.gz"
 hash = "sha256-NLRbRLajPf0M2kBFRRdmSH0GyQHpPtBqLwalBQUErVs="
@@ -44297,6 +48706,48 @@ license = [
 ]
 homepage = "https://github.com/13Stokes31/ruffini"
 
+[starchy-junia."0.3.1"]
+url = "https://packages.typst.org/preview/starchy-junia-0.3.1.tar.gz"
+hash = "sha256-spJ0QAyt/X0Dm98nQ1j2abLI3THKHiVqY/aM19Qo43E="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "echarm_0_4_0",
+    "fletcher_0_5_8",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "timeliney_0_4_0",
+    "zap_0_6_0",
+]
+description = "Reports following JUNIA's writing charter"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
+[starchy-junia."0.3.0"]
+url = "https://packages.typst.org/preview/starchy-junia-0.3.0.tar.gz"
+hash = "sha256-FnQv6OAkOeV06NYuBpENJa2/5HraO25fxxssgx+ZBrI="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_2_0_0",
+    "codly-languages_0_1_10",
+    "echarm_0_4_0",
+    "fletcher_0_5_8",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "timeliney_0_4_0",
+    "zap_0_6_0",
+]
+description = "Reports following JUNIA's writing charter"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
 [starchy-junia."0.2.1"]
 url = "https://packages.typst.org/preview/starchy-junia-0.2.1.tar.gz"
 hash = "sha256-sO5CLuoDnf4UzupiH+zm4ksTcaSfiSFlTMyxnCOKJ6o="
@@ -44366,6 +48817,16 @@ license = [
 ]
 homepage = "https://codeberg.org/MathYeiv/starchy-junia"
 
+[stargazing."0.1.0"]
+url = "https://packages.typst.org/preview/stargazing-0.1.0.tar.gz"
+hash = "sha256-AlDaYDbNriwTIwiMYFoajAnzESeku87cir87i3gF3DI="
+typstDeps = []
+description = "Typeset regression tables from model results"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Orpheus-21/stargazing"
+
 [starry-ulfg."0.2.0"]
 url = "https://packages.typst.org/preview/starry-ulfg-0.2.0.tar.gz"
 hash = "sha256-8526Y+PnNM2eRYEpkO/0w+TfxuZOgMUEoa4H4AATH+4="
@@ -44525,6 +48986,16 @@ license = [
 ]
 homepage = "https://github.com/Riley719/typst-statementsp"
 
+[statutely."0.1.0"]
+url = "https://packages.typst.org/preview/statutely-0.1.0.tar.gz"
+hash = "sha256-ngtqqs2zlibLU29NbCkZxYqRssc4TCxXKn8CcxKevjs="
+typstDeps = []
+description = "Statutes/bylaws (vedtægter) with § numbering, sub-clauses and auto-numbered paragraphs. Danish and English"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simo899t/statutely"
+
 [staunton."2.0.0"]
 url = "https://packages.typst.org/preview/staunton-2.0.0.tar.gz"
 hash = "sha256-OVTknjIgjO5uOlMCPh46CWog5dMhHqS5AzFm4AqsOO0="
@@ -45660,6 +50131,16 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-symbolx"
 
+[synapse."0.1.2"]
+url = "https://packages.typst.org/preview/synapse-0.1.2.tar.gz"
+hash = "sha256-+nGVZvCeF2zl3lxJUWB5MbfgA1/5z9EQImCUwtLGW8I="
+typstDeps = []
+description = "Synapse is a package offering an easy way to have every reference of a concept linked to its introduction throughout a document. This is heavily inspired by the knowledge package for LaTeX, but with a more idiomatic API"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/synapse"
+
 [synapse."0.1.1"]
 url = "https://packages.typst.org/preview/synapse-0.1.1.tar.gz"
 hash = "sha256-rsCdkTTLjjg6mOQx2NHDnszYr3zI2c+AG05vxyD/Rgk="
@@ -45680,6 +50161,52 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/synapse"
 
+[syndicate."0.1.0"]
+url = "https://packages.typst.org/preview/syndicate-0.1.0.tar.gz"
+hash = "sha256-Go2iA0UjFYrr1hBOSxKgS2t7ZgzQ6T4En+5RPSFTs8g="
+typstDeps = []
+description = "Encode XML and generate Atom feeds, RSS feeds and sitemaps"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bfeitknecht/syndicate"
+
+[synkit."0.2.1"]
+url = "https://packages.typst.org/preview/synkit-0.2.1.tar.gz"
+hash = "sha256-bVwQyHuXDO/319n8rXn3zCoq2eGtsJiWayZY+JoTAYs="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
+[synkit."0.2.0"]
+url = "https://packages.typst.org/preview/synkit-0.2.0.tar.gz"
+hash = "sha256-NrtDVwxtGkoS4U59Gz0Mok92aBNJHhdQF0ILjm8lQbM="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
+[synkit."0.1.1"]
+url = "https://packages.typst.org/preview/synkit-0.1.1.tar.gz"
+hash = "sha256-5JcSuMhyZ8vsgTB8Rp1kFbOxkY8mWslsEJXQX0IpzBw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
 [synkit."0.1.0"]
 url = "https://packages.typst.org/preview/synkit-0.1.0.tar.gz"
 hash = "sha256-8wOslIT+Y9KEQ7TbMYwdbIQ+HFkqcaiVt7e/F+xmSdQ="
@@ -46274,6 +50801,26 @@ license = [
     "MIT-0",
 ]
 
+[taskize."0.2.12"]
+url = "https://packages.typst.org/preview/taskize-0.2.12.tar.gz"
+hash = "sha256-5aPyqRNkUwLhVY2sMGVQhH9VI/Ne/yY07Oj8S+G5drc="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
+[taskize."0.2.11"]
+url = "https://packages.typst.org/preview/taskize-0.2.11.tar.gz"
+hash = "sha256-DwYcKAJtQGoxLe66DHkH9siTbRgeuWtZzGOv8Kzvmz8="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
 [taskize."0.2.10"]
 url = "https://packages.typst.org/preview/taskize-0.2.10.tar.gz"
 hash = "sha256-sorkQzFfDGiBWKte+jKZ01QXFESVZTK9XcZKGOO4tXs="
@@ -46786,6 +51333,28 @@ license = [
 ]
 homepage = "https://github.com/Vertsineu/typst-tdtr"
 
+[tech-focused-resume."0.1.2"]
+url = "https://packages.typst.org/preview/tech-focused-resume-0.1.2.tar.gz"
+hash = "sha256-Z9NMiT+SVwFEs/p9prMPGDpUuNzOe16hG2frYVA7lzk="
+typstDeps = []
+description = "Modular, ATS-friendly résumé for software developers"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/guilhermefigueira/tech-focused-resume-template"
+
+[tech-focused-resume."0.1.1"]
+url = "https://packages.typst.org/preview/tech-focused-resume-0.1.1.tar.gz"
+hash = "sha256-4mqE+tPST+UYb+hL0Ua8HGTwC1mjDhrj2Njrxu8vkng="
+typstDeps = []
+description = "Modular, ATS-friendly résumé for software developers"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/guilhermefigueira/tech-focused-resume-template"
+
 [teig."0.1.0"]
 url = "https://packages.typst.org/preview/teig-0.1.0.tar.gz"
 hash = "sha256-taQzGgt/CzFCPSHRBlOKWfSmIKcyMQKk4pseIw2iMTY="
@@ -47243,6 +51812,16 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-diploma-thesis"
 
+[thaibreak."0.2.0"]
+url = "https://packages.typst.org/preview/thaibreak-0.2.0.tar.gz"
+hash = "sha256-hSo5eyYLqAivZ76OlpBEiXPwnoT/Nl4GfmOFnQyEgUY="
+typstDeps = []
+description = "Natural Thai word segmentation and line breaking using dictionary trie"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/kamthorn/thai-break"
+
 [thaibreak."0.1.0"]
 url = "https://packages.typst.org/preview/thaibreak-0.1.0.tar.gz"
 hash = "sha256-w5tBr2xY3AjjEtXNsY3Raz48fppbIXcsf7G7gKW5BDA="
@@ -47273,6 +51852,26 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoframe."0.4.5"]
+url = "https://packages.typst.org/preview/theoframe-0.4.5.tar.gz"
+hash = "sha256-xHqjLveyzbjjJ0cHR2gGNwW36+JuoJG/ulk3k9NiuZU="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/theoframe"
+
+[theoframe."0.4.2"]
+url = "https://packages.typst.org/preview/theoframe-0.4.2.tar.gz"
+hash = "sha256-l+yjDlcEJwpNHBSCzyvqGotPd+4vckSojdnbviK7dIQ="
+typstDeps = []
+description = "A theorem environment package developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/theoframe"
+
 [theoframe."0.4.1"]
 url = "https://packages.typst.org/preview/theoframe-0.4.1.tar.gz"
 hash = "sha256-1S05Ynkmrosb9zTtLlTvczMfTmtcjGa/l8RLjFJqP1M="
@@ -47524,6 +52123,16 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-theorion"
 
+[thesis-simple-uofg."0.1.0"]
+url = "https://packages.typst.org/preview/thesis-simple-uofg-0.1.0.tar.gz"
+hash = "sha256-BQaIyHKGCbo5lguRMimPfrCLsqex34xYkghxDXiRMys="
+typstDeps = []
+description = "Simple PhD thesis template for the University of Glasgow"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/surobaki/thesis-simple-uofg-typst"
+
 [thesist."1.1.0"]
 url = "https://packages.typst.org/preview/thesist-1.1.0.tar.gz"
 hash = "sha256-axYyGm3H3KRVU+Htyvq8OBmWzbiazkPN/32MThP33Ts="
@@ -47680,6 +52289,78 @@ license = [
 ]
 homepage = "https://git.th-wildau.de/cabe7261/typst-thwildau-thesis"
 
+[thyme."0.1.3"]
+url = "https://packages.typst.org/preview/thyme-0.1.3.tar.gz"
+hash = "sha256-9vE75s+m9Va0J3p7Q5JjvulRhJg4EjBASJrz5ux/jjU="
+typstDeps = [
+    "cheq_0_4_0",
+    "marge_0_1_0",
+    "showybox_2_0_4",
+    "syndicate_0_1_0",
+    "tablem_0_3_0",
+    "zebraw_0_6_3",
+]
+description = "Build static sites and blogs from plain markup"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bfeitknecht/thyme"
+
+[thyme."0.1.2"]
+url = "https://packages.typst.org/preview/thyme-0.1.2.tar.gz"
+hash = "sha256-OfcJb5nQEVZjpvr2b6HZzeMmIGsoJfe592lElmqPYRw="
+typstDeps = [
+    "cheq_0_4_0",
+    "marge_0_1_0",
+    "showybox_2_0_4",
+    "syndicate_0_1_0",
+    "tablem_0_3_0",
+    "zebraw_0_6_3",
+]
+description = "Build static sites and blogs from plain markup"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bfeitknecht/thyme"
+
+[thyme."0.1.1"]
+url = "https://packages.typst.org/preview/thyme-0.1.1.tar.gz"
+hash = "sha256-L3aP8F0SuFcrcPO1QvQxzguRsILvQDr66LCqSaoZg7w="
+typstDeps = [
+    "cheq_0_4_0",
+    "marge_0_1_0",
+    "showybox_2_0_4",
+    "syndicate_0_1_0",
+    "tablem_0_3_0",
+    "zebraw_0_6_3",
+]
+description = "Build static sites and blogs from plain markup"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bfeitknecht/thyme"
+
+[thyme."0.1.0"]
+url = "https://packages.typst.org/preview/thyme-0.1.0.tar.gz"
+hash = "sha256-DvbKe3/nr56bvVAAALbRrgnZ4/POfNz+L5rXmATGL/0="
+typstDeps = [
+    "cheq_0_4_0",
+    "marge_0_1_0",
+    "showybox_2_0_4",
+    "syndicate_0_1_0",
+    "tablem_0_3_0",
+    "zebraw_0_6_3",
+]
+description = "Build static sites and blogs from plain markup"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bfeitknecht/thyme"
+
 [tiago."0.1.0"]
 url = "https://packages.typst.org/preview/tiago-0.1.0.tar.gz"
 hash = "sha256-6O4OFTacDz3o3G/tkrkREgMZ7ktIqge4XjJyQzVIVHU="
@@ -47690,6 +52371,17 @@ license = [
 ]
 homepage = "https://github.com/OverflowCat/tiago"
 
+[tiaoma."0.4.0"]
+url = "https://packages.typst.org/preview/tiaoma-0.4.0.tar.gz"
+hash = "sha256-q8y1vdMQBrHxMfjayvgemfEYf/wGLw4ORXAvfMcsaV0="
+typstDeps = []
+description = "Barcode and QRCode generator using Zint"
+license = [
+    "MIT",
+    "BSD-3-Clause",
+]
+homepage = "https://github.com/Enter-tainer/zint-wasi"
+
 [tiaoma."0.3.0"]
 url = "https://packages.typst.org/preview/tiaoma-0.3.0.tar.gz"
 hash = "sha256-xhVlYXBXisOzx2/R+fPNtCwEY/QoQXt071Q3m+qUHms="
@@ -47816,6 +52508,18 @@ license = [
     "MIT",
 ]
 
+[tidymind."0.3.0"]
+url = "https://packages.typst.org/preview/tidymind-0.3.0.tar.gz"
+hash = "sha256-uM/AWIsP9LhRJOFj8ybggH80luUHFjltCDx39XeY2WI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw tidy horizontal mind maps with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pierryangelo/tidymind"
+
 [tidymind."0.2.0"]
 url = "https://packages.typst.org/preview/tidymind-0.2.0.tar.gz"
 hash = "sha256-3gHSPRSc96hGMI/PSVHfws1Ph+EJGyczW5jTWlupXkk="
@@ -48069,6 +52773,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.4.0"]
+url = "https://packages.typst.org/preview/timble-1.4.0.tar.gz"
+hash = "sha256-FI8HbVP1rK+5v+Dc6pzOb853gBLnU5RjMnBlBANxxQ8="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timble."1.3.0"]
 url = "https://packages.typst.org/preview/timble-1.3.0.tar.gz"
 hash = "sha256-TFouSrj/zdmpIO/MVStBks9qQRPirmkrO/AigAqsn6s="
@@ -48298,6 +53012,17 @@ license = [
 ]
 homepage = "https://gitlab.com/SolidTux/titleize"
 
+[tl-modern-report."0.1.0"]
+url = "https://packages.typst.org/preview/tl-modern-report-0.1.0.tar.gz"
+hash = "sha256-I3urRm8lVl9kSlF2cNrFqF2NE+fwkTQkYAFxIA0a0V4="
+typstDeps = [
+    "icu-datetime_0_2_2",
+]
+description = "Clean and modern document style built for the TactileLibrary® Research Center"
+license = [
+    "MIT",
+]
+
 [tlacuache-thesis-fc-unam."0.1.2"]
 url = "https://packages.typst.org/preview/tlacuache-thesis-fc-unam-0.1.2.tar.gz"
 hash = "sha256-/ykgKoHTmgAT1jSsaBV9ewCHfnxQwz5aBN/tMiZn2qM="
@@ -49100,6 +53825,18 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-ambrosia."0.1.0"]
+url = "https://packages.typst.org/preview/touying-ambrosia-0.1.0.tar.gz"
+hash = "sha256-vO4w7Y4X6LeGNNEOh6nOf9wCwANwAu7iWCosWh9tpsA="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "Touying slides with configurable layouts and color palettes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/touying-ambrosia"
+
 [touying-aqua."0.8.0"]
 url = "https://packages.typst.org/preview/touying-aqua-0.8.0.tar.gz"
 hash = "sha256-vz5dVhedccoD0Ge4rkZpm9bQ3wdcAAdPDCiLsQYZJqk="
@@ -49532,6 +54269,18 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_FLOW"
 
+[touying-greyc-ambrosia."0.2.0"]
+url = "https://packages.typst.org/preview/touying-greyc-ambrosia-0.2.0.tar.gz"
+hash = "sha256-ya1Z/BKRrETKZX3gxqZpbdZa0r9EUEoYMIuJX/aIlds="
+typstDeps = [
+    "touying-ambrosia_0_1_0",
+]
+description = "Unofficial GREYC slides with configurable Touying layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/touying-greyc-ambrosia"
+
 [touying-greyc-ambrosia."0.1.0"]
 url = "https://packages.typst.org/preview/touying-greyc-ambrosia-0.1.0.tar.gz"
 hash = "sha256-5EFYOMxzJJdwiUatoK+/PNJ8HIeKnQ3QXZfazItExK4="
@@ -49618,6 +54367,19 @@ license = [
 ]
 homepage = "https://codeberg.org/songwupei/touying-matcha"
 
+[touying-nasapunk."0.1.0"]
+url = "https://packages.typst.org/preview/touying-nasapunk-0.1.0.tar.gz"
+hash = "sha256-CR+/s9rrhqeXKdjFFioSaq1qHzcmi1lslKQ0U/TtDco="
+typstDeps = [
+    "touying_0_8_0",
+]
+description = "An aerospace mission-briefing slide theme for Touying"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/KKKZOZ/touying-nasapunk"
+
 [touying-ppt-hustvn."0.1.0"]
 url = "https://packages.typst.org/preview/touying-ppt-hustvn-0.1.0.tar.gz"
 hash = "sha256-GoTSBixslKUMrn24VT3g/galjwOPKzBAkrJ1ImhyF+A="
@@ -49703,6 +54465,18 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_USTC_CS"
 
+[touying-quarto-clean."0.2.1"]
+url = "https://packages.typst.org/preview/touying-quarto-clean-0.2.1.tar.gz"
+hash = "sha256-bCReQFwhIIWUTdBoeUnFTOxAkkEQ14XI1Q87LEM2/Yo="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A Clean Slide Theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
+
 [touying-quarto-clean."0.2.0"]
 url = "https://packages.typst.org/preview/touying-quarto-clean-0.2.0.tar.gz"
 hash = "sha256-c2sv8cVsQgog9NaPJoTBwdySt70VVsVzPcIhe1p1LQE="
@@ -50156,6 +54930,35 @@ license = [
 ]
 homepage = "https://github.com/thy0s/touying-simpres"
 
+[touying-ufac-unofficial."0.3.0"]
+url = "https://packages.typst.org/preview/touying-ufac-unofficial-0.3.0.tar.gz"
+hash = "sha256-L4HEaWd5Es7lEoNPuhGtffEVVNc+YwCRMB3jiQTf95U="
+typstDeps = [
+    "iconify_0_5_3",
+    "touying_0_7_4",
+]
+description = "Slides for the Federal University of Acre (UFAC): lectures, coursework and thesis defenses"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/lucaslrodri/touying-ufac-unofficial"
+
+[touying-ufac-unofficial."0.2.0"]
+url = "https://packages.typst.org/preview/touying-ufac-unofficial-0.2.0.tar.gz"
+hash = "sha256-VboomdkxWMbAKhcMuWxFKGgAOs6MHg/qryMkZ8zcDEM="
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
 [touying-ufac-unofficial."0.1.0"]
 url = "https://packages.typst.org/preview/touying-ufac-unofficial-0.1.0.tar.gz"
 hash = "sha256-xj2Cf2ZuUECWb5PXh9+0zYX3geHjt56xcm/vSLFQp7o="
@@ -50853,6 +55656,27 @@ license = [
 ]
 homepage = "https://github.com/jakoblistabarth/tud-corporate-design-slides-typst"
 
+[tudelft-presentation-novanext."0.1.0"]
+url = "https://packages.typst.org/preview/tudelft-presentation-novanext-0.1.0.tar.gz"
+hash = "sha256-LV9znthhrpDINoHRDf7AZkiAJTNQ4PGJh7kVPsOngXQ="
+typstDeps = [
+    "cades_0_3_1",
+    "cetz_0_5_3",
+    "cetz-plot_0_1_4",
+    "fletcher_0_5_8",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "merman_0_5_0",
+    "polylux_0_4_0",
+    "tudelft-tools-novanext_0_1_0",
+    "unify_0_8_1",
+]
+description = "A presentation template following the TU Delft corporate style"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/novanext/tudelft-thesis-typst"
+
 [tudelft-prime-presentation."0.1.3"]
 url = "https://packages.typst.org/preview/tudelft-prime-presentation-0.1.3.tar.gz"
 hash = "sha256-/hXoqKqLvEh/bXaoUQbBVaaeeCXijRz8u1b/4Uh/TrU="
@@ -50883,6 +55707,40 @@ license = [
 ]
 homepage = "https://gitlab.tudelft.nl/prime/primeslides/template"
 
+[tudelft-thesis-novanext."0.1.0"]
+url = "https://packages.typst.org/preview/tudelft-thesis-novanext-0.1.0.tar.gz"
+hash = "sha256-lhLhU42QVqLUsFypx3j+FHDmguK/ne3fPHJe/OUNOQk="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_5_3",
+    "drafting_0_2_2",
+    "droplet_0_3_1",
+    "elembic_1_1_1",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "nomos_0_1_0",
+    "sanity_0_2_0",
+    "tudelft-tools-novanext_0_1_0",
+    "unify_0_8_1",
+]
+description = "A thesis template following the TU Delft corporate style"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/novanext/tudelft-thesis-typst/"
+
+[tudelft-tools-novanext."0.1.0"]
+url = "https://packages.typst.org/preview/tudelft-tools-novanext-0.1.0.tar.gz"
+hash = "sha256-k6v92rlGH4ztqzRbxerQYD8CO9Mk/vC+4rx5Awvcd98="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "A tools template following the TU Delft corporate style"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/novanext/tudelft-thesis-typst/"
+
 [tufte-memo."0.1.2"]
 url = "https://packages.typst.org/preview/tufte-memo-0.1.2.tar.gz"
 hash = "sha256-T98auoYpzMsAf+zDNxaYYIFkUI3WcZ/mMzMW6cAU/Fs="
@@ -51130,6 +55988,30 @@ license = [
 ]
 homepage = "https://github.com/santiagonar1/tum-tastic-thesis"
 
+[turbocharged-dhbw."0.2.1"]
+url = "https://packages.typst.org/preview/turbocharged-dhbw-0.2.1.tar.gz"
+hash = "sha256-Mb62vDKL1dnYngBcWRX8xtnIphwHrYZyP2B4w0jODek="
+typstDeps = [
+    "acrostiche_0_7_0",
+]
+description = "Practical reports and theses at DHBW (unofficial"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Rudi-Regentonne/turbocharged-dhbw"
+
+[turbocharged-dhbw."0.2.0"]
+url = "https://packages.typst.org/preview/turbocharged-dhbw-0.2.0.tar.gz"
+hash = "sha256-+fucTNWUS/Dr35Lu70uW8ekn1n1dJ3IM7oyadWes8Ag="
+typstDeps = [
+    "acrostiche_0_7_0",
+]
+description = "Practical reports and theses at DHBW (unofficial"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Rudi-Regentonne/turbocharged-dhbw"
+
 [tutor."0.8.0"]
 url = "https://packages.typst.org/preview/tutor-0.8.0.tar.gz"
 hash = "sha256-M/t2Z/i2mYdeLX/K9LUBbf8DUg4KcjsE6PS1wWEHGDo="
@@ -51314,6 +56196,46 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typarium"
 
+[typart."0.3.0"]
+url = "https://packages.typst.org/preview/typart-0.3.0.tar.gz"
+hash = "sha256-2oVJPdR5qXjPQgozNuRkgjlyEnUnCUgFk9U/7xXnSjg="
+typstDeps = []
+description = "Fast SmartArt-style diagrams, flowcharts and paper figures that fit their container"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
+[typart."0.2.2"]
+url = "https://packages.typst.org/preview/typart-0.2.2.tar.gz"
+hash = "sha256-W25Go1g3krZEkWDwUyLdIGMmo7ggCQtYHKty3klHORQ="
+typstDeps = []
+description = "Fast SmartArt-style diagrams and flowcharts"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
+[typart."0.2.1"]
+url = "https://packages.typst.org/preview/typart-0.2.1.tar.gz"
+hash = "sha256-cKLa6/PnW8tAGOkjLyd/WTb7x1MZLib2ILeYxcOgngA="
+typstDeps = []
+description = "Fast SmartArt-style diagrams and flowcharts"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
+[typart."0.2.0"]
+url = "https://packages.typst.org/preview/typart-0.2.0.tar.gz"
+hash = "sha256-4m+tQAjeaKivzrzr9kDMKTV9i1TLBhGaFuvc1gOa4I4="
+typstDeps = []
+description = "Fast SmartArt-style diagrams and flowcharts"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
 [typart."0.1.1"]
 url = "https://packages.typst.org/preview/typart-0.1.1.tar.gz"
 hash = "sha256-4D4XiDhTjPgvWvjoDYrdfMZxvVG5xhJMspvOOUrnxaw="
@@ -51388,6 +56310,18 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typed-dsa."0.7.0"]
+url = "https://packages.typst.org/preview/typed-dsa-0.7.0.tar.gz"
+hash = "sha256-uMrQ+RQcYF+isjhpbdtv63iDFceEzZQ4xtp1VLAuVx4="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declarative data-structure and algorithm diagrams with operation transitions and teaching traces"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-dsa"
+
 [typed-dsa."0.6.0"]
 url = "https://packages.typst.org/preview/typed-dsa-0.6.0.tar.gz"
 hash = "sha256-J0psZztIH/dFt8O02EFixHCWCmjsPA47Ct5DndVxSFE="
@@ -51484,6 +56418,30 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-dsa"
 
+[typed-physics."0.3.0"]
+url = "https://packages.typst.org/preview/typed-physics-0.3.0.tar.gz"
+hash = "sha256-6C7EWgb435SqFHXgLdjf4FIogyL6Egu57woSkdLdvuI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declare mechanics and DC circuit systems and derive consistent physics diagrams and mechanics solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-physics"
+
+[typed-physics."0.2.0"]
+url = "https://packages.typst.org/preview/typed-physics-0.2.0.tar.gz"
+hash = "sha256-z48Nhxazh1FphfKsT1JmJ/RXiEiN/z/rgn4Lrdml4uw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Declare mechanics and DC circuit systems and derive consistent physics diagrams and mechanics solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-physics"
+
 [typed-physics."0.1.1"]
 url = "https://packages.typst.org/preview/typed-physics-0.1.1.tar.gz"
 hash = "sha256-UmOKpRLrRd5KnaflE2c0YNJNpFCTP6LF4naKAJ54AtE="
@@ -51508,6 +56466,45 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-physics"
 
+[typed-scores."0.7.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.7.0.tar.gz"
+hash = "sha256-DC9vt3yLocdxHVW08tu9cMgnSYWqMP6S3T7Z2ZIdUvg="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "Engrave western music notation from compact note text, powered by a Rust parser and Bravura glyphs"
+license = [
+    "MIT",
+    "OFL-1.1",
+]
+homepage = "https://github.com/GeronimoCastano/typed-scores"
+
+[typed-scores."0.6.1"]
+url = "https://packages.typst.org/preview/typed-scores-0.6.1.tar.gz"
+hash = "sha256-MvCF4TQUh9y6Oioo7IFa7Uedu0LpurBjiVDsESVABio="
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
+[typed-scores."0.6.0"]
+url = "https://packages.typst.org/preview/typed-scores-0.6.0.tar.gz"
+hash = "sha256-uEnROx4n9c7uqV80II1/uSScBPGAuE4K6BrjXfsy+4k="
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
 [typed-scores."0.5.1"]
 url = "https://packages.typst.org/preview/typed-scores-0.5.1.tar.gz"
 hash = "sha256-DlRbwI90foP5Uw2jLpCboeV4o/fxReO+MiMrQvhHfX4="
@@ -51586,6 +56583,45 @@ license = [
 ]
 homepage = "https://github.com/GeronimoCastano/typed-scores"
 
+[typed-smiles."0.14.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.14.0.tar.gz"
+hash = "sha256-AlGY6B041mnPduiNUJvS45B8rb7zlEvC0Yb+unz8M6k="
+typstDeps = [
+    "cetz_0_5_3",
+    "chemformula_0_1_3",
+]
+description = "Render SMILES strings as molecular diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-smiles"
+
+[typed-smiles."0.13.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.13.0.tar.gz"
+hash = "sha256-E/HEKmv6i40jCf8Csz8pCi0sZCXdRiZ3OXxrPNBobSc="
+typstDeps = [
+    "cetz_0_5_2",
+    "chemformula_0_1_3",
+]
+description = "Render SMILES strings as molecular diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-smiles"
+
+[typed-smiles."0.12.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.12.0.tar.gz"
+hash = "sha256-r55X4Ufa0UNY+/evbOXko/30e4f4ZDVzs+aHtgi+wkU="
+typstDeps = [
+    "cetz_0_5_2",
+    "chemformula_0_1_3",
+]
+description = "Render SMILES strings as molecular diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GeronimoCastano/typed-smiles"
+
 [typed-smiles."0.11.0"]
 url = "https://packages.typst.org/preview/typed-smiles-0.11.0.tar.gz"
 hash = "sha256-XfDl/AwLhyw0iWG5MntzPpUql/Kir0HGXqOI/BXZlos="
@@ -51874,6 +56910,36 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typixel"
 
+[typo-stp."0.2.0"]
+url = "https://packages.typst.org/preview/typo-stp-0.2.0.tar.gz"
+hash = "sha256-SM53+0IO5EWTx5Ch7r+HIA/mCuhXV+kla109gymFYG4="
+typstDeps = []
+description = "Unofficial template for BSUIR documents enterprise standard [https://www.bsuir.by/m/12_100229_1_185586.pdf"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yakush-A/typstp"
+
+[typo-stp."0.1.1"]
+url = "https://packages.typst.org/preview/typo-stp-0.1.1.tar.gz"
+hash = "sha256-ahwb+dmG6/sHSpTCVHGAats8TjySOuRBnLVtmLjBxHY="
+typstDeps = []
+description = "Unofficial template for BSUIR documents enterprise standard"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yakush-A/typstp"
+
+[typo-stp."0.1.0"]
+url = "https://packages.typst.org/preview/typo-stp-0.1.0.tar.gz"
+hash = "sha256-9+y/borgJxbQAe6qKec38J2NV1i//zj65BC5Zv8ovCg="
+typstDeps = []
+description = "Unofficial template for BSUIR documents enterprise standard [https://www.bsuir.by/m/12_100229_1_185586.pdf"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yakush-A/typstp"
+
 [typograph."0.3.0"]
 url = "https://packages.typst.org/preview/typograph-0.3.0.tar.gz"
 hash = "sha256-iXbojzeqb77a2fWBXIIXK5vZk8aGKwk1Z7Z1NLvo8Js="
@@ -52297,6 +57363,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-iso-7010"
 
+[typslides."1.4.0"]
+url = "https://packages.typst.org/preview/typslides-1.4.0.tar.gz"
+hash = "sha256-dsjsTx46cIxKYCBcZ0KvqrFE7IEPTK0KMX0I0wtuxI8="
+typstDeps = []
+description = "Minimalistic slides"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/manjavacas/typslides"
+
 [typslides."1.3.4"]
 url = "https://packages.typst.org/preview/typslides-1.3.4.tar.gz"
 hash = "sha256-cCfNzFnFHiKjaSo56Z96gEOMzZbU5y4YKTrOqypp6uU="
@@ -52427,6 +57503,16 @@ license = [
 ]
 homepage = "https://github.com/jrossi/typst-wasm-sqlite"
 
+[typstage."0.3.0"]
+url = "https://packages.typst.org/preview/typstage-0.3.0.tar.gz"
+hash = "sha256-ygL6cfZtaXrHVP9B/D4ukJfl6oBmHjro3p/sd/ct9zo="
+typstDeps = []
+description = "Animated HTML talks and a PDF handout from one source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/typstage"
+
 [typstage."0.2.0"]
 url = "https://packages.typst.org/preview/typstage-0.2.0.tar.gz"
 hash = "sha256-2ocLPyhlwrn39vzymIVqfg1byQsFjzgX4EV/XbTZT10="
@@ -52537,6 +57623,28 @@ license = [
 ]
 homepage = "https://github.com/patrick-kidger/typsy"
 
+[typtorial."0.1.0"]
+url = "https://packages.typst.org/preview/typtorial-0.1.0.tar.gz"
+hash = "sha256-QEwaGjUUjvkEn79vVJKuh6/at5yr4bF+2k0st41+Ca0="
+typstDeps = []
+description = "Step-by-step code tutorials with automatic diff highlighting"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/ionas-dev/typtorial"
+
+[typwire."0.2.0"]
+url = "https://packages.typst.org/preview/typwire-0.2.0.tar.gz"
+hash = "sha256-dA9vWTPZ8p1qiAZwqTC0/1JtvJX8oeRoLwd/oVfUz60="
+typstDeps = []
+description = "Typed data exchange for Typst plugins"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/T1mVo/typwire"
+
 [typwire."0.1.0"]
 url = "https://packages.typst.org/preview/typwire-0.1.0.tar.gz"
 hash = "sha256-Vcr+z7f6qMCL+IrbtSSRtNVtii/BaMkF93Eo9YskUGg="
@@ -52663,6 +57771,16 @@ license = [
 ]
 homepage = "https://github.com/angelonazzaro/typxidian"
 
+[tysty."0.1.0"]
+url = "https://packages.typst.org/preview/tysty-0.1.0.tar.gz"
+hash = "sha256-9DLwqiQo9BshqxtSzc3kA4pto8B9i1Wa4vEyUHxjRR4="
+typstDeps = []
+description = "Organize and publish linked notes as documents or websites"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/mujiu555/tysty"
+
 [u3tudo."0.2.0"]
 url = "https://packages.typst.org/preview/u3tudo-0.2.0.tar.gz"
 hash = "sha256-zsxM9Z2i7TJSGYylBIEB0c8EFqLQ0P63zL7FWgbvYvE="
@@ -52718,6 +57836,16 @@ license = [
 ]
 homepage = "https://github.com/ShapeLayer/ucpc-solutions__typst"
 
+[ucph-lehmann-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ucph-lehmann-thesis-0.1.0.tar.gz"
+hash = "sha256-7wf5gxEHmD6/Mr3yjDxfXXbVZfo597lxzk6Bw95LhDw="
+typstDeps = []
+description = "Thesis template for the University of Copenhagen"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jorgenhost/ucph-lehmann-thesis"
+
 [ucph-nielsine-touying."0.1.3"]
 url = "https://packages.typst.org/preview/ucph-nielsine-touying-0.1.3.tar.gz"
 hash = "sha256-rq9j2T/CZ8dG0kKw+gbZbzffeHY2msVScC94JD8hpiE="
@@ -52835,6 +57963,18 @@ license = [
 ]
 homepage = "https://github.com/ironupiwada/unofficial-ukw-thesis"
 
+[ultraw."0.0.1"]
+url = "https://packages.typst.org/preview/ultraw-0.0.1.tar.gz"
+hash = "sha256-3kEgIHQHolcGrPve+H+fMtrX3bNFXw3wc+3Of4q+1I4="
+typstDeps = [
+    "octique_0_1_1",
+]
+description = "Customizable code blocks, diffs and pseudo code"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JulesViennotFranca/ultraw"
+
 [umbra."0.1.1"]
 url = "https://packages.typst.org/preview/umbra-0.1.1.tar.gz"
 hash = "sha256-jWwsmOcVIPdlYkTHHCkViz4NqPM8KjqfHnQUQZxgiPQ="
@@ -52859,6 +57999,45 @@ license = [
 ]
 homepage = "https://github.com/davystrong/umbra"
 
+[underhell."1.1.2"]
+url = "https://packages.typst.org/preview/underhell-1.1.2.tar.gz"
+hash = "sha256-ClMz6omqWzNkJPvoTVibbXaAU7kXbIEJMP1Uh082j+k="
+typstDeps = [
+    "cmarker_0_1_10",
+    "mitex_0_2_7",
+]
+description = "用于创建架空世界内容的文档模板,包括冒险、属性方块、法术卡、世界设定文档。A template for building worldbuilding content: adventures, stat blocks, spell cards, and setting documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kych-net/UHTemp"
+
+[underhell."1.1.1"]
+url = "https://packages.typst.org/preview/underhell-1.1.1.tar.gz"
+hash = "sha256-hcZ1U2DuovvHZyePs7VSApHzh8KqhpyJp4LTC9pSHuk="
+typstDeps = [
+    "cmarker_0_1_10",
+    "mitex_0_2_7",
+]
+description = "用于创建架空世界内容的文档模板,包括冒险、属性方块、法术卡、世界设定文档。A template for building worldbuilding content: adventures, stat blocks, spell cards, and setting documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kych-net/UHTemp"
+
+[underhell."1.0.0"]
+url = "https://packages.typst.org/preview/underhell-1.0.0.tar.gz"
+hash = "sha256-3DpSL1SoWoIC3B0BN4PL3t4SIxXGQcFLxp4n3Ur8jtc="
+typstDeps = [
+    "cmarker_0_1_10",
+    "mitex_0_2_7",
+]
+description = "用于创建架空世界内容的文档模板,包括冒险、属性方块、法术卡、世界设定文档。A template for building worldbuilding content: adventures, stat blocks, spell cards, and setting documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kych-net/UHTemp"
+
 [underhell."0.3.1"]
 url = "https://packages.typst.org/preview/underhell-0.3.1.tar.gz"
 hash = "sha256-QtGIYoigNiTNEyk17Iz1eI1JwKKSlp5XNb9KL0AF3aQ="
@@ -53205,6 +58384,16 @@ license = [
 ]
 homepage = "https://github.com/sjfhsjfh/unilab"
 
+[unimola."0.1.0"]
+url = "https://packages.typst.org/preview/unimola-0.1.0.tar.gz"
+hash = "sha256-ImA6ujD8Jf0Dzhs4u6DBNr2zjC0yyhlzeJNhPAbO2Z8="
+typstDeps = []
+description = "Render PlantUML diagrams natively as SVG"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/RepolloDev/unimola"
+
 [universal-cau-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/universal-cau-thesis-0.1.0.tar.gz"
 hash = "sha256-kpHesQt7AQ9+DuEOA2czb0A5Fmot6m6KZiM9LHcOlLg="
@@ -53705,6 +58894,62 @@ license = [
 ]
 homepage = "https://github.com/cseas002/kth-thesis-proposal"
 
+[unofficial-lnu-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-lnu-thesis-0.1.1.tar.gz"
+hash = "sha256-PxEuF3zWQPIZyjnCRxL6n8hxjyGIM+p05a75k2Ij/2E="
+typstDeps = []
+description = "Unofficial essay and thesis template for Linnaeus University (LNU"
+license = [
+    "MIT-0",
+]
+
+[unofficial-lnu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-lnu-thesis-0.1.0.tar.gz"
+hash = "sha256-8gxsICwXJEQyUzZSwsbPBerzha/2URrli+RUOPTzEFk="
+typstDeps = []
+description = "Unofficial essay and thesis template for Linnaeus University (LNU"
+license = [
+    "MIT-0",
+]
+
+[unofficial-monash-report."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-monash-report-0.1.0.tar.gz"
+hash = "sha256-8LyIib01kTeD+z5S9n3xuiH0Q0m+OtXtiGnCYubexnU="
+typstDeps = []
+description = "Monash-inspired academic assignments and STEM reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Eryc123Y/unofficial-monash-report"
+
+[unofficial-monash-touying."1.1.0"]
+url = "https://packages.typst.org/preview/unofficial-monash-touying-1.1.0.tar.gz"
+hash = "sha256-W6YOs4D6NKvE1Lop8+Xm4WmG2ciALwoRbtszT8Ovg1g="
+typstDeps = [
+    "frame-it_2_1_0",
+    "touying_0_8_0",
+    "zebraw_0_6_3",
+]
+description = "Monash-inspired academic slides for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Eryc123Y/unofficial-monash-slides-typst.git"
+
+[unofficial-monash-touying."1.0.0"]
+url = "https://packages.typst.org/preview/unofficial-monash-touying-1.0.0.tar.gz"
+hash = "sha256-XWsLnvREQE1iKi7h9ku0NRrSVCmb5X4qhm2yqVJRTDg="
+typstDeps = [
+    "frame-it_2_1_0",
+    "touying_0_8_0",
+    "zebraw_0_6_3",
+]
+description = "Monash-inspired academic slides for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Eryc123Y/unofficial-monash-slides-typst.git"
+
 [unofficial-monash-touying."0.1.2"]
 url = "https://packages.typst.org/preview/unofficial-monash-touying-0.1.2.tar.gz"
 hash = "sha256-PiDIl1mZpyxvjZ2nTqo8GwEESpyE2urfJWkpl7fST+I="
@@ -53750,6 +58995,19 @@ license = [
 ]
 homepage = "https://github.com/Eryc123Y/unofficial-monash-slides-typst"
 
+[unofficial-oe-nik-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-oe-nik-thesis-0.1.1.tar.gz"
+hash = "sha256-7TAJdJeLcWM6PDBrvI1TFYrsOxPrEKrlw19PGEraAw8="
+typstDeps = [
+    "glossarium_0_5_10",
+    "wordometer_0_1_6",
+]
+description = "Thesis at Óbuda University's Faculty of Informatics (NIK"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/gepbird/unofficial-oe-nik-thesis"
+
 [unofficial-ouc-bachelor-thesis."0.3.1"]
 url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.3.1.tar.gz"
 hash = "sha256-hQ4zMduq1GOaD0Jes6rzkxfpDqe2jkMb0aynriK99wU="
@@ -54359,6 +59617,22 @@ license = [
 ]
 homepage = "https://codeberg.org/Kuchenmampfer/upb-corporate-design-slides"
 
+[upsa-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/upsa-thesis-0.1.0.tar.gz"
+hash = "sha256-vQ04w2rf9WxdyaTHf83TiVvo0ti3Zin90euqbEyO5uM="
+typstDeps = [
+    "butterick-resume_0_1_2",
+    "cetz_0_5_3",
+    "mitex_0_2_7",
+    "versatile-apa_7_2_0",
+    "wordometer_0_1_6",
+]
+description = "Documentos de grado de la UPSA, Bolivia"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/FAI-UPSA/thesis-template"
+
 [upsetter."0.1.0"]
 url = "https://packages.typst.org/preview/upsetter-0.1.0.tar.gz"
 hash = "sha256-PndFbjLaL22xt187EGvYOBqaRRERYHr5iABhQlFsyLU="
@@ -54669,6 +59943,31 @@ license = [
 ]
 homepage = "https://github.com/uwni/uwnibook-color"
 
+[v-exam."0.1.0"]
+url = "https://packages.typst.org/preview/v-exam-0.1.0.tar.gz"
+hash = "sha256-FJ2nzfoHmZ3joyVOhLbXAfIKvdLCFQ2/9WpQ8U6LVHI="
+typstDeps = [
+    "cetz_0_5_2",
+    "rustycure_0_2_0",
+]
+description = "A toolkit for composing exercises and shuffling multiple-choice or essay exams following Vietnamese MOET standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KieuQuangVu-NCP/v-exam"
+
+[v-utils."0.4.0"]
+url = "https://packages.typst.org/preview/v-utils-0.4.0.tar.gz"
+hash = "sha256-WY9ec4NdVSAfi2syv0Yy7fCDrInvGLiF272Ml8MG4N0="
+typstDeps = [
+    "quick-maths_0_2_1",
+]
+description = "Math note presets: shorthands, heading labels, markdown sugar, HTML export for paper templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/valeratrades/typ_utils"
+
 [valkyrie."0.2.2"]
 url = "https://packages.typst.org/preview/valkyrie-0.2.2.tar.gz"
 hash = "sha256-9FTVR2mbrCMIrsraUrx8m8U1OwMKzIlvK9ule3cQHLk="
@@ -54771,6 +60070,18 @@ license = [
 ]
 homepage = "https://git.ortolo.eu/typst-varioref.git/"
 
+[vartable."0.2.5"]
+url = "https://packages.typst.org/preview/vartable-0.2.5.tar.gz"
+hash = "sha256-iDzJZsuCDoUmXPrBS9rByhBRsYovbk8eiYapdxzW4hs="
+typstDeps = [
+    "cetz_0_5_3",
+]
+description = "A simple package to make variation table"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Le-foucheur/Typst-VarTable"
+
 [vartable."0.2.4"]
 url = "https://packages.typst.org/preview/vartable-0.2.4.tar.gz"
 hash = "sha256-a8oIka2nsN1bULicxgBlEJ9WHBDCqJEtGQLUPwxtnlk="
@@ -55049,6 +60360,16 @@ license = [
 ]
 homepage = "https://github.com/switchlex/verseatile"
 
+[vhdl-parse."0.2.0"]
+url = "https://packages.typst.org/preview/vhdl-parse-0.2.0.tar.gz"
+hash = "sha256-ytJEunxWOWoBydv+I9oqOxVs15M3lFtWyRJqDkTPHlQ="
+typstDeps = []
+description = "Parse a VHDL file and extract data from it"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/daixiwen/typst-vhdl-parse"
+
 [vhdl-parse."0.1.0"]
 url = "https://packages.typst.org/preview/vhdl-parse-0.1.0.tar.gz"
 hash = "sha256-xeqlMGPoWGFMKG4EfhNYRO9LHRPYL9+JhHjHI0oyv/4="
@@ -55195,6 +60516,19 @@ license = [
 ]
 homepage = "https://github.com/sasetz/fiit_template"
 
+[visillos-excelencia."0.3.0"]
+url = "https://packages.typst.org/preview/visillos-excelencia-0.3.0.tar.gz"
+hash = "sha256-95evlQLlenvKyhYMpHpIWECPa/1DNnBh0JHmg5yGHks="
+typstDeps = [
+    "lilaq_0_6_0",
+    "wordometer_0_1_6",
+]
+description = "Unofficial template for Excellence Baccalaureate projects at IES Carmen Martín Gaite (Spain) // Plantilla para los proyectos del Bachillerato de Excelencia del IES Carmen Martín Gaite"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/visillos-excelencia"
+
 [visillos-excelencia."0.2.0"]
 url = "https://packages.typst.org/preview/visillos-excelencia-0.2.0.tar.gz"
 hash = "sha256-LsdhT6OfAb7veWp6AB6HoZQhG3BDJ7PU+qmjNZ8cmNk="
@@ -55277,6 +60611,16 @@ license = [
 ]
 homepage = "https://github.com/loicfontaine/vivid-cv"
 
+[vlna."0.4.1"]
+url = "https://packages.typst.org/preview/vlna-0.4.1.tar.gz"
+hash = "sha256-v9sqvumPyYaduNHywAPNC+M/o73GVoaTDPemibo3CRo="
+typstDeps = []
+description = "Czech non-breaking spaces (vlna): short words, titles before/after a name and common abbreviations — with jump-to-source preserved"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/iamanro/typst-vlna"
+
 [vlna."0.4.0"]
 url = "https://packages.typst.org/preview/vlna-0.4.0.tar.gz"
 hash = "sha256-B4OtrgZgqiLTkPyM1ebO0Ccfg7ix82nn0gprAMY3O4k="
@@ -55719,6 +61063,16 @@ license = [
 ]
 homepage = "https://github.com/MicDZ/typst-wordc"
 
+[wordometer."0.1.6"]
+url = "https://packages.typst.org/preview/wordometer-0.1.6.tar.gz"
+hash = "sha256-+lh7dA6fUZyeTVZuU8sZZDOlWbzo7+Q+4NIX8z37Uts="
+typstDeps = []
+description = "Word counts and document statistics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jollywatt/typst-wordometer"
+
 [wordometer."0.1.5"]
 url = "https://packages.typst.org/preview/wordometer-0.1.5.tar.gz"
 hash = "sha256-8641l2B26RMq4aNzNnFHjJeTzqH0JD/utjOHnn81RS8="
@@ -55945,6 +61299,17 @@ license = [
 ]
 homepage = "https://codeberg.org/loutr/typst-xarrow/"
 
+[xemelgo-etse."0.1.0"]
+url = "https://packages.typst.org/preview/xemelgo-etse-0.1.0.tar.gz"
+hash = "sha256-F6CXEb95OYQSek9KuWlrnBhQflivbkkZkK2i/jpNapc="
+typstDeps = []
+description = "Unofficial TFG report for Computer Engineering at ETSE-USC"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/hugoocoto/xemelgo-etse"
+
 [xmdjy-simple-report-template."0.1.0"]
 url = "https://packages.typst.org/preview/xmdjy-simple-report-template-0.1.0.tar.gz"
 hash = "sha256-WZPAzUI04rYC8NcHffM6dnBOxYmPHq/K8QYovm7YNQM="
@@ -55987,6 +61352,19 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/xodec"
 
+[xwysyy."0.5.0"]
+url = "https://packages.typst.org/preview/xwysyy-0.5.0.tar.gz"
+hash = "sha256-hS1m6GukHCoolqVdKvlSLO2OdFd2fups25klOoO9DMI="
+typstDeps = [
+    "physica_0_9_8",
+    "touying_0_8_0",
+]
+description = "Create academic slides with touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xwysyy/xwysyy-typst"
+
 [xwysyy."0.4.0"]
 url = "https://packages.typst.org/preview/xwysyy-0.4.0.tar.gz"
 hash = "sha256-qsVr3/A2CbB6yq+AdrMPjR0+zljZuyL/iwB4IcQN1V4="
@@ -56106,6 +61484,18 @@ license = [
 ]
 homepage = "https://github.com/barafael/yaaacv-typst"
 
+[yaes."0.1.0"]
+url = "https://packages.typst.org/preview/yaes-0.1.0.tar.gz"
+hash = "sha256-oQXyR4dzSalQZg9R08rcGeNSNGZmGaEzEQcK0tn8GMw="
+typstDeps = [
+    "i-figured_0_2_4",
+]
+description = "Exercise sheets for university teaching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daalsat42/yaes"
+
 [yagenda."0.1.0"]
 url = "https://packages.typst.org/preview/yagenda-0.1.0.tar.gz"
 hash = "sha256-DqfJMlm2fX+mObaf5e+MSPj6xj70yhNLK3X3S/T7inI="
@@ -56167,6 +61557,16 @@ license = [
 ]
 homepage = "https://github.com/0warning0error/typst-yats"
 
+[yemianfengge."0.1.1"]
+url = "https://packages.typst.org/preview/yemianfengge-0.1.1.tar.gz"
+hash = "sha256-pNBPp+V/t+ajwsTgpDNogetPBFyNNP2CumkfMOa+FAI="
+typstDeps = []
+description = "Page style management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-pagestyle"
+
 [yemianfengge."0.1.0"]
 url = "https://packages.typst.org/preview/yemianfengge-0.1.0.tar.gz"
 hash = "sha256-UwzwwaW0aoWdAX9NeiaieeBs1nfPn8dZoXMYAOeMwAY="
@@ -56220,6 +61620,18 @@ license = [
 ]
 homepage = "https://github.com/visika/yuan-resume"
 
+[yuhina."0.1.0"]
+url = "https://packages.typst.org/preview/yuhina-0.1.0.tar.gz"
+hash = "sha256-8gWsrm4rOVyBrtLvCA4ZiSlBGkaIov4ycQXBNJZoQ6Y="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "Typeset Traditional Chinese documents for Taiwan"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zhenhuang-tw/yuhina"
+
 [yuuko-report."0.1.0"]
 url = "https://packages.typst.org/preview/yuuko-report-0.1.0.tar.gz"
 hash = "sha256-UVaV06VCg0ql1eDCjb/2gp1gU+oOjt/0FCSKmJY7flE="
@@ -56583,6 +61995,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.5.2"]
+url = "https://packages.typst.org/preview/zen-zine-0.5.2.tar.gz"
+hash = "sha256-CC7HKBcJATBfQBmiNi9PcQZ5O7YxvkBowNRYxPiKv6k="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/tomeichlersmith/zen-zine"
+
 [zen-zine."0.5.1"]
 url = "https://packages.typst.org/preview/zen-zine-0.5.1.tar.gz"
 hash = "sha256-RM2D7vrfdT1y2LkuZFKBnVvyZcDKSnE4hzetCQnARdM="
@@ -56783,6 +62205,19 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/zero"
 
+[zero-calc."0.7.1"]
+url = "https://packages.typst.org/preview/zero-calc-0.7.1.tar.gz"
+hash = "sha256-aSlHGtZJieKqZIQo8F66UGeyC0rtd0Cu5z3kIkziC+k="
+typstDeps = [
+    "parsely_0_1_1",
+    "zero_0_7_1",
+]
+description = "Calculate and display operations with _Zero_ quantities and numbers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ants-Aare/zero-calc"
+
 [zero-calc."0.7.0"]
 url = "https://packages.typst.org/preview/zero-calc-0.7.0.tar.gz"
 hash = "sha256-jS28wS4n1/SdN5Nvh0SkSGaNohviy+mN2q08wdJhA+Q="
@@ -56796,6 +62231,43 @@ license = [
 ]
 homepage = "https://github.com/Ants-Aare/zero-calc"
 
+[zettyp."0.1.0"]
+url = "https://packages.typst.org/preview/zettyp-0.1.0.tar.gz"
+hash = "sha256-Ii2PtDfUaoVfCc0jj7whPps5daSmfL8EHcznuHp7ugc="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "A Typst-native Zettelkasten note system"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/project-zettypst/zettypst"
+
+[zettyp-core."0.1.0"]
+url = "https://packages.typst.org/preview/zettyp-core-0.1.0.tar.gz"
+hash = "sha256-xke3/mH/pUR4z8o4dALNY8W6mQBmxlDp1wQWfmpdPfM="
+typstDeps = [
+    "zettyp-lsp_0_1_0",
+]
+description = "Model knowledge graphs with source-anchored states"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Project-ZetTypst/ZetTypst"
+
+[zettyp-lsp."0.1.0"]
+url = "https://packages.typst.org/preview/zettyp-lsp-0.1.0.tar.gz"
+hash = "sha256-2B0WjpbbF7DtKo+jVKB3svAQzyGZ5zmdD7XXF7ccses="
+typstDeps = [
+    "zettyp-core_0_1_0",
+]
+description = "Declare source-backed LSP results through Typst announcements"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Project-ZetTypst/ZetTypst"
+
 [zh-format."0.1.1"]
 url = "https://packages.typst.org/preview/zh-format-0.1.1.tar.gz"
 hash = "sha256-1rGB3HSof1ag1a/84ALOvyArFZiiJVvcnWdfj/jGW1s="
