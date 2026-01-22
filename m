From: "Allemand Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-01-22
Date: Thu, 22 Jan 2026 15:01:42 +0000
Message-ID: <482705.patch.84629d13e0a2@nixpkgs.nixlore.dev>
In-Reply-To: <482705@nixpkgs.nixlore.dev>
References: <482705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482705/commits/84629d13e0a2bef45993e0b37d2de3df93b39e68
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match the Typst Universe as of 2026-01-22, at commit 06998f03971f4299b75c28d0a56303595732eee5.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages Data source: typst/packages@06998f0.
- Nixpkgs Upstream reference: NixOS/nixpkgs@a36b8c6
---
 .../typst/typst-packages-from-universe.toml   | 2547 +++++++++++++++++
 1 file changed, 2547 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index f9daabe8b788..579635e87f8f 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -250,6 +250,16 @@ license = [
 ]
 homepage = "https://github.com/eltos/accelerated-jacow/"
 
+[acorn-resume."0.1.0"]
+url = "https://packages.typst.org/preview/acorn-resume-0.1.0.tar.gz"
+hash = "sha256-8Yp5+3nlFshLMwTZ0AMx7C+VnTha6uIbsLNuqZHIdh4="
+typstDeps = []
+description = "A clean, minimal resume template with flexible, customizable sections"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ruchita1010/acorn-resume"
+
 [acrostiche."0.7.0"]
 url = "https://packages.typst.org/preview/acrostiche-0.7.0.tar.gz"
 hash = "sha256-YQ6KGNc/v75uMJhG4y2ioV95tuuVG4CgUNtUaTEqPIQ="
@@ -494,6 +504,16 @@ license = [
 ]
 homepage = "https://github.com/tristanduncombe/aero-navigator"
 
+[agregyst."1.0.0"]
+url = "https://packages.typst.org/preview/agregyst-1.0.0.tar.gz"
+hash = "sha256-d6j8erbKAk1MBJBiYr2yodfWca9EAcfBN2h0UdaKA2s="
+typstDeps = []
+description = "Two-column agrégation lesson with summary at the end"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pauladam94/agregyst"
+
 [agregyst."0.1.0"]
 url = "https://packages.typst.org/preview/agregyst-0.1.0.tar.gz"
 hash = "sha256-ejVmOx40ozuzVXhUf6nvnHm6Gg0be+RYT1uuMx7dNk0="
@@ -686,6 +706,16 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/alchemist"
 
+[alexandria."0.2.2"]
+url = "https://packages.typst.org/preview/alexandria-0.2.2.tar.gz"
+hash = "sha256-clsmCK//tcdWUeEOqQl+yyDdRONN6JWF23ZaUeOg5IM="
+typstDeps = []
+description = "Use multiple bibliographies in a single Typst document "
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SillyFreak/typst-alexandria"
+
 [alexandria."0.2.1"]
 url = "https://packages.typst.org/preview/alexandria-0.2.1.tar.gz"
 hash = "sha256-bK+GyrEE0VXiKARCEy2oFEMkp6TTfQhQ+scM5i7+a8A="
@@ -959,6 +989,16 @@ license = [
     "MPL-2.0",
 ]
 
+[ampelmark."0.1.2"]
+url = "https://packages.typst.org/preview/ampelmark-0.1.2.tar.gz"
+hash = "sha256-sGRU05hVOsouMyz5w5GxWcWgb+JfpMxTOqZcAALyIfE="
+typstDeps = []
+description = "Create Traffic Light Protocol (TLP) markings (v2.0"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/teismar/typst-ampelmark"
+
 [amsterdammetje-article."0.1.1"]
 url = "https://packages.typst.org/preview/amsterdammetje-article-0.1.1.tar.gz"
 hash = "sha256-q+shUXY1t9GuJOd6UaDWgqN4eDEQUZgVfpwixTWKxlg="
@@ -1241,6 +1281,18 @@ license = [
 ]
 homepage = "https://github.com/mrwunderbar666/typst-apa7ish"
 
+[ape."0.4.3"]
+url = "https://packages.typst.org/preview/ape-0.4.3.tar.gz"
+hash = "sha256-sDv/w4jA2DkFDR912c+8Kc/Zd80nKE5JJiVRfsJBiyY="
+typstDeps = [
+    "cetz_0_3_2",
+    "cetz-plot_0_1_1",
+]
+description = "Stop monkeying around with your layouts! Get sophisticated with Ape for Typst"
+license = [
+    "MIT",
+]
+
 [ape."0.4.2"]
 url = "https://packages.typst.org/preview/ape-0.4.2.tar.gz"
 hash = "sha256-sYXxxZStirvbGrkGtF7QalmHsU1O1sioudRi2ZlhxDY="
@@ -1453,6 +1505,16 @@ license = [
 ]
 homepage = "https://github.com/Coders-Compass/articulate-coderscompass"
 
+[ascii-ipa."2.1.0"]
+url = "https://packages.typst.org/preview/ascii-ipa-2.1.0.tar.gz"
+hash = "sha256-ilmjuzDaas9+ZrVil76moJ+NMFChwO0tB/fPRcMIDtE="
+typstDeps = []
+description = "Converter for ASCII representations of the International Phonetic Alphabet (IPA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/imatpot/typst-ascii-ipa"
+
 [ascii-ipa."2.0.0"]
 url = "https://packages.typst.org/preview/ascii-ipa-2.0.0.tar.gz"
 hash = "sha256-E/ookDGdRJh0Ac29xnNV+AJVALUW/uM7MyztcFJlKdg="
@@ -1628,6 +1690,42 @@ license = [
 ]
 homepage = "https://github.com/euwbah/typst-packages/tree/auto-div"
 
+[auto-jrubby."0.3.3"]
+url = "https://packages.typst.org/preview/auto-jrubby-0.3.3.tar.gz"
+hash = "sha256-mlOAc+wPdeQsHojCG02q3tfB/JKNFGlLTnWFSF004rs="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic Ruby Generation"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/rice8y/auto-jrubby"
+
+[auto-jrubby."0.3.2"]
+url = "https://packages.typst.org/preview/auto-jrubby-0.3.2.tar.gz"
+hash = "sha256-xDMXWtMsU8a6dfAaMATClc4Ja/YYkQ8uhS1NaNNcXkk="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic Ruby Generation"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/rice8y/auto-jrubby"
+
+[auto-jrubby."0.3.1"]
+url = "https://packages.typst.org/preview/auto-jrubby-0.3.1.tar.gz"
+hash = "sha256-wIsn3Ooau9NRkGgbM6MdPIPMiblLlCMPHgvh/heLsJQ="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic Ruby Generation"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/rice8y/auto-jrubby"
+
 [auto-jrubby."0.3.0"]
 url = "https://packages.typst.org/preview/auto-jrubby-0.3.0.tar.gz"
 hash = "sha256-x4IWisLNoooIrSiBXj2OkPATwrgsY3GQIRybvpa4L1w="
@@ -1692,6 +1790,18 @@ license = [
 ]
 homepage = "https://github.com/3akev/autofletcher"
 
+[axiomst."0.2.0"]
+url = "https://packages.typst.org/preview/axiomst-0.2.0.tar.gz"
+hash = "sha256-ybl0v51WBzb5BZTq0F8FQX/as8Q+ET0bcInejK/OpqM="
+typstDeps = [
+    "showybox_2_0_4",
+]
+description = "Academic homework and presentation slides template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rezaarezvan/axiomst"
+
 [babble-bubbles."0.1.0"]
 url = "https://packages.typst.org/preview/babble-bubbles-0.1.0.tar.gz"
 hash = "sha256-orOm67ydNPmIangnUNiiHiPU6Y5ivQ4KEmCWkFdwdw0="
@@ -1847,6 +1957,18 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/bamdone-rebuttal"
 
+[bananote."0.1.1"]
+url = "https://packages.typst.org/preview/bananote-0.1.1.tar.gz"
+hash = "sha256-CPSpHjKFiZQ2COV/AVrwpuFU7ZXGemgHDwYdX3ZI1PU="
+typstDeps = [
+    "pergamon_0_6_0",
+]
+description = "Nice template for research notes with splashes of yellow"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coli-saar/bananote"
+
 [bananote."0.1.0"]
 url = "https://packages.typst.org/preview/bananote-0.1.0.tar.gz"
 hash = "sha256-8ktfRrHFLJVJNCRFhEWkJ4duxJIpmI4/huo+LSu/R8Q="
@@ -2068,6 +2190,18 @@ license = [
 ]
 homepage = "https://github.com/polylux-typ/basic"
 
+[basic-report."0.4.0"]
+url = "https://packages.typst.org/preview/basic-report-0.4.0.tar.gz"
+hash = "sha256-t37OUsuPiQNpr0u9C59j5ptUy7Q5yp6ClOB5Hnnxqlc="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "A simple template for reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/basic-report-typst-template"
+
 [basic-report."0.3.1"]
 url = "https://packages.typst.org/preview/basic-report-0.3.1.tar.gz"
 hash = "sha256-HXEA2FpnVTicdOSkCggH2i0JLx5ENxQCSaUhcCzEncs="
@@ -2276,6 +2410,18 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[beam."0.1.0"]
+url = "https://packages.typst.org/preview/beam-0.1.0.tar.gz"
+hash = "sha256-ny6DDQNq444lIxhiU2J0G2oC7aZ3BC18wUgRXSpjxo8="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package to draw optical setups with CeTZ"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/bendix4620/beam"
+
 [bean-upm."0.1.0"]
 url = "https://packages.typst.org/preview/bean-upm-0.1.0.tar.gz"
 hash = "sha256-WOhY8YuDqZELAz4+WDN6Ojltt7igcGYL9zw6mVdnc10="
@@ -2378,6 +2524,20 @@ license = [
     "Unlicense",
 ]
 
+[biz-report."0.3.1"]
+url = "https://packages.typst.org/preview/biz-report-0.3.1.tar.gz"
+hash = "sha256-67JoOqOlWPdyGYiRsVT+1o22vbRiU46ytcns0E0yp04="
+typstDeps = [
+    "droplet_0_3_1",
+    "fontawesome_0_6_0",
+    "wrap-it_0_1_1",
+]
+description = "Multi-chapter business report with table styling and optional dropcaps, infoboxes & author cutout"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/garethwebber/business-report"
+
 [biz-report."0.3.0"]
 url = "https://packages.typst.org/preview/biz-report-0.3.0.tar.gz"
 hash = "sha256-cqv1x75T/VFUVv1wkBVCqQHRiHTJ62jmkMjotByYPV4="
@@ -2511,6 +2671,28 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[board-n-pieces."0.9.0"]
+url = "https://packages.typst.org/preview/board-n-pieces-0.9.0.tar.gz"
+hash = "sha256-al0YD3QVzCTSLoDpNPKeRNhNIMzkKigDtenEuMKZVwQ="
+typstDeps = []
+description = "Display chessboards"
+license = [
+    "MIT",
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/MDLC01/board-n-pieces"
+
+[board-n-pieces."0.8.0"]
+url = "https://packages.typst.org/preview/board-n-pieces-0.8.0.tar.gz"
+hash = "sha256-HElewvVJSvFPrJD0rE9lkaRn8yJrdVSucqA/X9C6O/w="
+typstDeps = []
+description = "Display chessboards"
+license = [
+    "MIT",
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/MDLC01/board-n-pieces"
+
 [board-n-pieces."0.7.0"]
 url = "https://packages.typst.org/preview/board-n-pieces-0.7.0.tar.gz"
 hash = "sha256-7ji0N0Kp4MA/DLs26rGfEgNfZZQsQ+YjUmr8EgrQW3g="
@@ -2686,6 +2868,23 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."1.1.2"]
+url = "https://packages.typst.org/preview/bookly-1.1.2.tar.gz"
+hash = "sha256-RuU39gQB5p2TN3qK3THCRUfHAnigdxiCD+wRQ7ob5JU="
+typstDeps = [
+    "drafting_0_2_2",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/book_template"
+
 [bookly."1.1.1"]
 url = "https://packages.typst.org/preview/bookly-1.1.1.tar.gz"
 hash = "sha256-aNpYcc7iO+FEA6NKhDWpYqhSZFQ50dZy5ukbEZHpgFM="
@@ -2793,6 +2992,16 @@ license = [
 ]
 homepage = "https://github.com/bzindovic/typst-packages"
 
+[boxed-sheet."0.1.2"]
+url = "https://packages.typst.org/preview/boxed-sheet-0.1.2.tar.gz"
+hash = "sha256-xeb2CQ+zupfQ/rKYwjDuyczBucBibGaoo6dypoRI7ek="
+typstDeps = []
+description = "An automatically colored and well organised cheatsheet template for writing daily notes with colored bounding box and line titles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LZHMS/boxed-sheet.git"
+
 [boxed-sheet."0.1.1"]
 url = "https://packages.typst.org/preview/boxed-sheet-0.1.1.tar.gz"
 hash = "sha256-hWj8eSxZy+EvDFKUJuWvme9Js0D8ikXOWmw/PhxgcyI="
@@ -2813,6 +3022,16 @@ license = [
 ]
 homepage = "https://github.com/LZHMS/CheatSheet.git"
 
+[boxproof."0.1.0"]
+url = "https://packages.typst.org/preview/boxproof-0.1.0.tar.gz"
+hash = "sha256-eoZpcBNywFLtE4LDPtVz3cHdm0XHNVvaLd0FyZdgocs="
+typstDeps = []
+description = "Create boxed proofs for natural deduction"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xiaoshihou514/boxproof-typst"
+
 [boxr."0.1.0"]
 url = "https://packages.typst.org/preview/boxr-0.1.0.tar.gz"
 hash = "sha256-7/BI8so0a2VnjP99d7FR9SiMKN2MXrcH8gPX8UvV6Gg="
@@ -2833,6 +3052,16 @@ license = [
 ]
 homepage = "https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3bYXx6FurPtAURke7sUV8ktrtFNt"
 
+[briefs."0.2.0"]
+url = "https://packages.typst.org/preview/briefs-0.2.0.tar.gz"
+hash = "sha256-HjWI3xDSscORV+M81lWVk2HrxjMShFRdle7wCK45Y78="
+typstDeps = []
+description = "A simple Typst template for letters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tndrle/briefs"
+
 [briefs."0.1.0"]
 url = "https://packages.typst.org/preview/briefs-0.1.0.tar.gz"
 hash = "sha256-tPO3dxvDOWccaXLbwGr2rtVKMU5q8c00obGSiiAmG9A="
@@ -3051,6 +3280,16 @@ license = [
     "MIT",
 ]
 
+[butterick-resume."0.1.0"]
+url = "https://packages.typst.org/preview/butterick-resume-0.1.0.tar.gz"
+hash = "sha256-kVkA/v1r92saq8j7PRktybi0fzfMSzC2s3ATtdcrOSc="
+typstDeps = []
+description = "Résumé template based on Matthew Butterick's guide"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/jassielof/typst-templates"
+
 [bye-ubc."0.2.3"]
 url = "https://packages.typst.org/preview/bye-ubc-0.2.3.tar.gz"
 hash = "sha256-tFqwzWsS69SWdP9j5rnpB1fCIgzhoBh1FpPPrkNbkm4="
@@ -3280,6 +3519,18 @@ license = [
 ]
 homepage = "https://github.com/knuesel/callisto"
 
+[calmly-touying."0.1.0"]
+url = "https://packages.typst.org/preview/calmly-touying-0.1.0.tar.gz"
+hash = "sha256-Sb4Luq4dgsBGas3Na6y0DbbDdT+20eUxOSnSzIpXFok="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "A calm, modern presentation theme for Touying with Moloch-inspired design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/YHan228/calmly-touying"
+
 [canonical-nthu-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/canonical-nthu-thesis-0.2.0.tar.gz"
 hash = "sha256-W58iv2XIWSUmMSjNzrW8fV0ZwDvaGZ4StHM3kEmMUW4="
@@ -3932,6 +4183,16 @@ license = [
 ]
 homepage = "https://github.com/csimide/SEU-Typst-Template"
 
+[chef-cookbook."0.1.0"]
+url = "https://packages.typst.org/preview/chef-cookbook-0.1.0.tar.gz"
+hash = "sha256-nhxWDJZWq3FmrKXaR2KJhHhtZzK7Zy8+pXz5d5n15wQ="
+typstDeps = []
+description = "Create simple recipe collections and cookbooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Paulmue0/chef-cookbook"
+
 [chem-par."0.0.1"]
 url = "https://packages.typst.org/preview/chem-par-0.0.1.tar.gz"
 hash = "sha256-wcoZAnaDvGbhPjXFd/8kHVbHwWvMPv/YFjwc8Y7fpXI="
@@ -4109,6 +4370,16 @@ license = [
 ]
 homepage = "https://github.com/skyzh/chicv"
 
+[chomp."0.1.0"]
+url = "https://packages.typst.org/preview/chomp-0.1.0.tar.gz"
+hash = "sha256-wNy3ZZV0+ho1T8yyrL5BM/9NFIoJDioMWowz+73fUWk="
+typstDeps = []
+description = "Dynamically and efficiently truncate a string to make content fit constraints"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JeppeKlitgaard/chomp"
+
 [chordish."0.2.0"]
 url = "https://packages.typst.org/preview/chordish-0.2.0.tar.gz"
 hash = "sha256-s9uPjFDe86t68jLqTD6eXvzjmq3mAPDDkCosxVF1TPs="
@@ -4205,6 +4476,19 @@ license = [
 ]
 homepage = "https://github.com/ljgago/typst-chords"
 
+[chribel."1.1.1"]
+url = "https://packages.typst.org/preview/chribel-1.1.1.tar.gz"
+hash = "sha256-qMLveDMjyiLG1/lJ3vR+N4sdfcSCDx20hxKqAPPxJts="
+typstDeps = [
+    "chribel_1_0_0",
+    "tableau-icons_0_334_1",
+]
+description = "A compact summary template with custom callouts"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-chribel-template"
+
 [chribel."1.1.0"]
 url = "https://packages.typst.org/preview/chribel-1.1.0.tar.gz"
 hash = "sha256-w/DXHuHtAZJTRcGuYbHSE9ABXdALsWW3tCbURTjMVVw="
@@ -4381,6 +4665,16 @@ license = [
 ]
 homepage = "https://git.kb28.ch/HEL/circuiteria"
 
+[citegeist."0.2.1"]
+url = "https://packages.typst.org/preview/citegeist-0.2.1.tar.gz"
+hash = "sha256-xAx29cFRZ3vfLrJaBhWgz96n8Z18h0uOzhsLjvHdr6s="
+typstDeps = []
+description = "Makes a Bibtex bibliography available as a Typst dictionary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/typst-citegeist"
+
 [citegeist."0.2.0"]
 url = "https://packages.typst.org/preview/citegeist-0.2.0.tar.gz"
 hash = "sha256-4bvuLxM+h82wS/VroIksuwtC36nW2PRqvp23l7ny1uI="
@@ -4401,6 +4695,19 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[cjk-spacer."0.2.0"]
+url = "https://packages.typst.org/preview/cjk-spacer-0.2.0.tar.gz"
+hash = "sha256-6vZi4AOIBDBg/MtB4zlD8RtqMLR4HjEk4iicXPRhFtU="
+typstDeps = [
+    "cjk-unbreak_0_2_1",
+    "codly_1_3_0",
+]
+description = "Improves spacing between characters when typesetting Japanese (CJK characters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/cjk-spacer"
+
 [cjk-spacer."0.1.0"]
 url = "https://packages.typst.org/preview/cjk-spacer-0.1.0.tar.gz"
 hash = "sha256-0xr5kO5MgM+U/jlBtJL7aJFqvyDIj0CSxBN7tEP6hKY="
@@ -4414,6 +4721,18 @@ license = [
 ]
 homepage = "https://github.com/ryuryu-ymj/cjk-spacer"
 
+[cjk-unbreak."0.2.2"]
+url = "https://packages.typst.org/preview/cjk-unbreak-0.2.2.tar.gz"
+hash = "sha256-jL1o/hO1VWhbAsj6u3PcHmXooshYWRCy7w33HMqHjn4="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Remove spaces caused by line breaks around CJK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KZNS/cjk-unbreak"
+
 [cjk-unbreak."0.2.1"]
 url = "https://packages.typst.org/preview/cjk-unbreak-0.2.1.tar.gz"
 hash = "sha256-f20yye3QpWzyGCvruICJcLsKHjYwMAG2ruHWSD6hNLU="
@@ -4575,6 +4894,29 @@ license = [
 ]
 homepage = "https://github.com/tibirius24/classic-tud-math-thesis"
 
+[classicthesis."0.1.0"]
+url = "https://packages.typst.org/preview/classicthesis-0.1.0.tar.gz"
+hash = "sha256-vwH5aDnDDNlki6Sb2OISLRHYMJ7esRudfLB6WPwDJhA="
+typstDeps = []
+description = "Thesis inspired by André Miede's ClassicThesis style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/adwiteeymauriya/classicthesis-typst"
+
+[classy-german-invoice."0.3.2"]
+url = "https://packages.typst.org/preview/classy-german-invoice-0.3.2.tar.gz"
+hash = "sha256-bB+X+aQJNDjq8NZMPTZ7kedQzz2rr9LoBaKdAPoeElM="
+typstDeps = [
+    "cades_0_3_1",
+    "ibanator_0_1_0",
+]
+description = "Minimalistic invoice for germany based freelancers"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/erictapen/typst-invoice"
+
 [classy-german-invoice."0.3.1"]
 url = "https://packages.typst.org/preview/classy-german-invoice-0.3.1.tar.gz"
 hash = "sha256-y7DUXmWHEjlRK3YxECtgaGGVidaA88piuLNDcJg96Mo="
@@ -4662,6 +5004,38 @@ license = [
 ]
 homepage = "https://github.com/matisiekpl/agh-typst"
 
+[clean-cnam-template."1.5.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.5.0.tar.gz"
+hash = "sha256-fpReR0Q6bgtLtbGec8Tq6YNeoJH83kkS49BLT6oKV2U="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+    "linguify_0_4_2",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
+[clean-cnam-template."1.4.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.4.0.tar.gz"
+hash = "sha256-ynkv1jszFwCVWhD1c/SghM71/tWReLpduiuPYUaLEMo="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+    "linguify_0_4_2",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
 [clean-cnam-template."1.3.0"]
 url = "https://packages.typst.org/preview/clean-cnam-template-1.3.0.tar.gz"
 hash = "sha256-hhA+yv0R+EjrFO4gd7TYBE4vQlYpx4jZDCZ5b1piHsg="
@@ -5113,6 +5487,20 @@ license = [
 ]
 homepage = "https://github.com/sebaseb98/clean-math-thesis"
 
+[clean-othaw."0.3.3"]
+url = "https://packages.typst.org/preview/clean-othaw-0.3.3.tar.gz"
+hash = "sha256-jMXlZ+EAURo5bKFzxQMRRjoNoWSpH6dTxZLaOKhj9jQ="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_2",
+]
+description = "A typst template for OTH Amberg-Weiden"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/ruebe5w/clean-othaw"
+
 [clean-othaw."0.3.2"]
 url = "https://packages.typst.org/preview/clean-othaw-0.3.2.tar.gz"
 hash = "sha256-I1RlEI7D64UmbbhSXo0vvGksdprT/BTuOwJ77Pz43c0="
@@ -5139,6 +5527,18 @@ license = [
 ]
 homepage = "https://github.com/pvelayudhan/clean-uoft-thesis"
 
+[cleanified-hpi-research-proposal."0.2.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-research-proposal-0.2.0.tar.gz"
+hash = "sha256-F/DrtCtiQS756pZOTT3BeiywO3vkrapgMk8Q4bA2ywc="
+typstDeps = [
+    "biceps_0_0_1",
+]
+description = "Clean-Asthetic HPI Research Proposal"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.hpi.de/robert.richter/typst-research-proposal-template/"
+
 [cleanified-hpi-research-proposal."0.1.0"]
 url = "https://packages.typst.org/preview/cleanified-hpi-research-proposal-0.1.0.tar.gz"
 hash = "sha256-/n21OXWns8xee8gscLjsmZhshKZFuflY0XA+FgF+IPs="
@@ -5679,6 +6079,26 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[cogsci-conference."0.1.3"]
+url = "https://packages.typst.org/preview/cogsci-conference-0.1.3.tar.gz"
+hash = "sha256-RkoFkYw7UC7creLcDHXTsothre4ibhFLJX63vyTg53g="
+typstDeps = []
+description = "CogSci template for submissions to the Annual Conference of the Cognitive Science Society"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daeh/cogsci-typst-template"
+
+[cogsci-conference."0.1.2"]
+url = "https://packages.typst.org/preview/cogsci-conference-0.1.2.tar.gz"
+hash = "sha256-zwV4DLGD1MEnP4WjAy11GEMfnE37cQij7SJ7ZK6sG8g="
+typstDeps = []
+description = "CogSci template for submissions to the Annual Conference of the Cognitive Science Society"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daeh/cogsci-typst-template"
+
 [cogsci-conference."0.1.1"]
 url = "https://packages.typst.org/preview/cogsci-conference-0.1.1.tar.gz"
 hash = "sha256-8CplOeNbzzPsFsFIvGlnu8fZp8UTvjpuCHpbx4L0EAY="
@@ -5973,6 +6393,16 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/typst-consketcher"
 
+[coordy."0.1.0"]
+url = "https://packages.typst.org/preview/coordy-0.1.0.tar.gz"
+hash = "sha256-t0IDYptiuwA9SjvsOTJ//qIvC+rPZ5RbnLWWgg385+Y="
+typstDeps = []
+description = "Coordy displays a visual marker that you can move by typing ZQSD commands"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/E-Paroxysme/Typst_Visual"
+
 [covered-cs-thesis."0.1.5"]
 url = "https://packages.typst.org/preview/covered-cs-thesis-0.1.5.tar.gz"
 hash = "sha256-mNP3IN8ygS4lXfjUAArC40zztzaZQyHGfj4KcQkrBD8="
@@ -6837,6 +7267,16 @@ license = [
     "MIT-0",
 ]
 
+[debug-city."0.0.2"]
+url = "https://packages.typst.org/preview/debug-city-0.0.2.tar.gz"
+hash = "sha256-dqeJJ0KpYEgFIN1eJAwB/Z8UXxR4QcJOrl6tcOd5fj4="
+typstDeps = []
+description = "Debug bibliography entries by showing what CSL receives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/YDX-2147483647/typst-debug-city"
+
 [decasify."0.11.2"]
 url = "https://packages.typst.org/preview/decasify-0.11.2.tar.gz"
 hash = "sha256-g9eDNYechHYxpXb0GQCGTMbJ42pHDL0C9wtoUuQaX94="
@@ -7356,6 +7796,16 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/diagraph-layout.git"
 
+[diatypst."0.9.0"]
+url = "https://packages.typst.org/preview/diatypst-0.9.0.tar.gz"
+hash = "sha256-C/Q08KAdpcCiAf9ni32cFfQTKmjZlzR1a6pc3+SyzDk="
+typstDeps = []
+description = "easy slides in typst - sensible defaults, easy syntax, well styled"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/skriptum/Diatypst"
+
 [diatypst."0.8.0"]
 url = "https://packages.typst.org/preview/diatypst-0.8.0.tar.gz"
 hash = "sha256-vIysNePgWDTP8dpeaJUG5HjD/DbDp66z2Uv8mw3cQkE="
@@ -7685,6 +8135,16 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/dvdtyp"
 
+[easy-paper."0.2.0"]
+url = "https://packages.typst.org/preview/easy-paper-0.2.0.tar.gz"
+hash = "sha256-uAeLL2iiRZxrxVeG3nody+pqmC72Fh5uztUeFctji+M="
+typstDeps = []
+description = "A ready-to-use Typst template for Chinese papers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dawnfz-Lenfeng/easy-paper"
+
 [easy-pinyin."0.1.0"]
 url = "https://packages.typst.org/preview/easy-pinyin-0.1.0.tar.gz"
 hash = "sha256-25XJa5ovmFzwwzmBrdF24okyajCWdduT9sHf5c/krDw="
@@ -7927,6 +8387,28 @@ license = [
 ]
 homepage = "https://github.com/mewmew/efter-plugget"
 
+[ega-numbering."0.1.0"]
+url = "https://packages.typst.org/preview/ega-numbering-0.1.0.tar.gz"
+hash = "sha256-bQ4RoXRHHGvf94wW+2ILQ+nda8YFPOQlRFLQdDMNUvI="
+typstDeps = []
+description = "EGA style numbering"
+license = [
+    "MIT",
+]
+
+[eggs."0.4.0"]
+url = "https://packages.typst.org/preview/eggs-0.4.0.tar.gz"
+hash = "sha256-10xJndDSuGguXs45dvb4oqXBYwGi2E5ZKRnQZI7MDLA="
+typstDeps = [
+    "eggs_0_3_0",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.3.0"]
 url = "https://packages.typst.org/preview/eggs-0.3.0.tar.gz"
 hash = "sha256-ZuYoi0GEhgaSGwZAElTnZOcn8mJOScvollaCthXMBUY="
@@ -8062,6 +8544,32 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/elembic"
 
+[elsearticle."2.0.0"]
+url = "https://packages.typst.org/preview/elsearticle-2.0.0.tar.gz"
+hash = "sha256-5RPvIl+wEbE6b+Or7S9S9DxwBn+kwlCp07G5PDHT3bc="
+typstDeps = [
+    "equate_0_3_2",
+    "subpar_0_2_2",
+]
+description = "Conversion of the LaTeX elsearticle.cls"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/elsearticle"
+
+[elsearticle."1.1.1"]
+url = "https://packages.typst.org/preview/elsearticle-1.1.1.tar.gz"
+hash = "sha256-y188ySTBjstKjdjoKYVQpzDcwfwPtgw9ftV5KXpPYqQ="
+typstDeps = [
+    "equate_0_3_2",
+    "subpar_0_2_2",
+]
+description = "Conversion of the LaTeX elsearticle.cls"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/elsearticle"
+
 [elsearticle."1.1.0"]
 url = "https://packages.typst.org/preview/elsearticle-1.1.0.tar.gz"
 hash = "sha256-ITobj77nTaOqJwmOaMJiEEcqLzwUYPsiDowmav0jCZc="
@@ -8584,6 +9092,18 @@ license = [
     "Unlicense",
 ]
 
+[exercise-bank."0.2.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.2.0.tar.gz"
+hash = "sha256-zqy1AeIVMZAKjT8m858MRk+V4+63zE8ypMmbBeHsjxM="
+typstDeps = [
+    "g-exam_0_4_4",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/nathan-ed/typst-package-exercise-bank"
+
 [exercism."1.0.0"]
 url = "https://packages.typst.org/preview/exercism-1.0.0.tar.gz"
 hash = "sha256-mXdQ7mXg/oRbnUBh3k/dS4i3OoF6+XyhzcZ7KDUpen8="
@@ -8596,6 +9116,16 @@ license = [
 ]
 homepage = "https://github.com/mkorje/typst-exercism"
 
+[exm."0.1.0"]
+url = "https://packages.typst.org/preview/exm-0.1.0.tar.gz"
+hash = "sha256-5mWv8Zj3+TAO4wop3DnrTBSFBxNfQIJMGg2QhyoC5PU="
+typstDeps = []
+description = "Worksheet and exam template used by Data 8 at UC Berkeley"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/data-8/exm"
+
 [exmllent."0.1.0"]
 url = "https://packages.typst.org/preview/exmllent-0.1.0.tar.gz"
 hash = "sha256-9MCCdvY8ozy6LsYFq8dcskQydcrWE3wnsvZ8UAeLtWA="
@@ -8606,6 +9136,17 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-xml-table-parser"
 
+[exzellenz-tum-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/exzellenz-tum-thesis-0.2.0.tar.gz"
+hash = "sha256-ksyueegKQ3qEOo3XxGIZI24p5N8f92K4FufsCGJ75X4="
+typstDeps = [
+    "glossarium_0_5_9",
+]
+description = "Customizable template for a thesis at the TU Munich"
+license = [
+    "MIT-0",
+]
+
 [exzellenz-tum-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/exzellenz-tum-thesis-0.1.0.tar.gz"
 hash = "sha256-mHGSNkqvM8IzTKanFcPLybhaUn5+/bfe7nnN/Qha/4k="
@@ -8637,6 +9178,16 @@ license = [
 ]
 homepage = "https://github.com/the-mathing/ez-algo"
 
+[ez-today."2.1.0"]
+url = "https://packages.typst.org/preview/ez-today-2.1.0.tar.gz"
+hash = "sha256-PTYeIO1bSBjGeo8s2Ilp0q/ST4y2Jxu73zOLk6L8nwY="
+typstDeps = []
+description = "Simply displays the full current date"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CarloSchafflik12/typst-ez-today"
+
 [ez-today."2.0.0"]
 url = "https://packages.typst.org/preview/ez-today-2.0.0.tar.gz"
 hash = "sha256-mlyNvN+8IhMDO44XaPe34iYMBOQvMiRca5ogzrxht38="
@@ -8709,6 +9260,16 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
+[ezexam."0.2.8"]
+url = "https://packages.typst.org/preview/ezexam-0.2.8.tar.gz"
+hash = "sha256-w0dalByMG6rsVpSfFKSpXA9aHV6mmT4DkdjgTNygAUs="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh and also can make handouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [ezexam."0.2.7"]
 url = "https://packages.typst.org/preview/ezexam-0.2.7.tar.gz"
 hash = "sha256-H9BqMu4NNAkQ+s/1vKYjINpTcL8r3mHs9yVSuuzG74g="
@@ -8982,6 +9543,18 @@ license = [
 ]
 homepage = "https://github.com/leiserfg/fervojo"
 
+[fh-joanneum-iit-thesis."2.4.0"]
+url = "https://packages.typst.org/preview/fh-joanneum-iit-thesis-2.4.0.tar.gz"
+hash = "sha256-cc8rwRrNzEoU6t6JJSIDVUpvqzSI4C4yPm/IjJ0E/dc="
+typstDeps = [
+    "glossarium_0_5_10",
+]
+description = "BA or MA thesis at FH JOANNEUM"
+license = [
+    "MIT",
+]
+homepage = "https://git-iit.fh-joanneum.at/oss/thesis-template"
+
 [fh-joanneum-iit-thesis."2.3.0"]
 url = "https://packages.typst.org/preview/fh-joanneum-iit-thesis-2.3.0.tar.gz"
 hash = "sha256-CRQbAQpBxZxpkOlbZQxK7psZDoC/df58t150Y8B0r7o="
@@ -9099,6 +9672,16 @@ license = [
 ]
 homepage = "https://github.com/gauthamrmn/fibber"
 
+[fig-plucker."0.1.0"]
+url = "https://packages.typst.org/preview/fig-plucker-0.1.0.tar.gz"
+hash = "sha256-RhOEdnOB1oa4p9RC9vuW8j3Zxfl7k0q/uyoxLNZRXWQ="
+typstDeps = []
+description = "A utility for managing and exporting individual figures from a single file"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/itpyi/typst-plot"
+
 [fine-lncs."0.3.0"]
 url = "https://packages.typst.org/preview/fine-lncs-0.3.0.tar.gz"
 hash = "sha256-NCbv7zaGp/2ECEG41d9x1WbyGTplRSX4OttVtpEksx8="
@@ -9292,6 +9875,18 @@ license = [
 ]
 homepage = "https://github.com/samrenault/flagada"
 
+[flautomat."0.2.0"]
+url = "https://packages.typst.org/preview/flautomat-0.2.0.tar.gz"
+hash = "sha256-Hrp/YoS6QorcXL6CxMo4M8EN/sq29GrbYgNTkXMnSKs="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "Visualize abstract automata based on json input"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/Kuchenmampfer/flautomat"
+
 [flautomat."0.1.0"]
 url = "https://packages.typst.org/preview/flautomat-0.1.0.tar.gz"
 hash = "sha256-9ks3JA5cO4kvl8odrVdqEvzfbdr+AjHrTzWjbuDFo+4="
@@ -9634,6 +10229,30 @@ license = [
 ]
 homepage = "https://github.com/fexh10/flow-way"
 
+[flupke-headstamp."0.1.0"]
+url = "https://packages.typst.org/preview/flupke-headstamp-0.1.0.tar.gz"
+hash = "sha256-+mRrg9VUyfludsaXdZ4Gj+UrwpYSRotFDUV8d8lxZM8="
+typstDeps = []
+description = "Surface Git reflog metadata in documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/flol3622/git-trace"
+
+[flyingcircus."4.0.0"]
+url = "https://packages.typst.org/preview/flyingcircus-4.0.0.tar.gz"
+hash = "sha256-TJJ61CHcanZtaPvFfViiK1LXEeMdRPgGGF3HyfeFaks="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "cuti_0_4_0",
+]
+description = "For creating homebrew documents with the same fancy style as the Flying Circus book? Provides simple commands to generate a whole aircraft stat page, vehicle, or even ship"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tetragramm/flying-circus-typst-template"
+
 [flyingcircus."3.3.0"]
 url = "https://packages.typst.org/preview/flyingcircus-3.3.0.tar.gz"
 hash = "sha256-lOCr2yWHFdGlshaSRh67W+OAAu/6HPfl3j34V28eKc8="
@@ -9770,6 +10389,16 @@ license = [
 ]
 homepage = "https://github.com/duskmoon314/typst-fontawesome"
 
+[forensix."0.1.0"]
+url = "https://packages.typst.org/preview/forensix-0.1.0.tar.gz"
+hash = "sha256-LbB/F9zO7WMRHgjobPAdRMvR5xLs9Jc9B56nLyzAWAo="
+typstDeps = []
+description = "Render hex dumps, MACB timelines, IOC tables, and TTP references for forensics reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/teismar/typst-forensix"
+
 [formal."0.1.0"]
 url = "https://packages.typst.org/preview/formal-0.1.0.tar.gz"
 hash = "sha256-OaJGUsIntg35UNeq0qYlDnjlPxE4HoGeT8RpYpBi4o0="
@@ -9785,6 +10414,16 @@ license = [
 ]
 homepage = "https://github.com/vsheg/formal"
 
+[formalettre."0.3.1"]
+url = "https://packages.typst.org/preview/formalettre-0.3.1.tar.gz"
+hash = "sha256-aZInGfB258B8Y+uaTentyxmxogJZW6zFuUYb3nenuYs="
+typstDeps = []
+description = "French formal letter template"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://github.com/Brndan/lettre"
+
 [formalettre."0.3.0"]
 url = "https://packages.typst.org/preview/formalettre-0.3.0.tar.gz"
 hash = "sha256-ju6auj7eEcoMav4FOOr44aymHwCLdkeHMX/OGHVM7Eo="
@@ -10026,6 +10665,16 @@ license = [
 ]
 homepage = "https://github.com/marc-thieme/frame-it"
 
+[frederic."0.1.0"]
+url = "https://packages.typst.org/preview/frederic-0.1.0.tar.gz"
+hash = "sha256-THkJDFR7IWe8FrUI4DqG6c/lPNdVpRhVBwWOAa4zzAM="
+typstDeps = []
+description = "Fitch-style natural deduction proofs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lipen/typst-fitch"
+
 [free-cv."1.0.0"]
 url = "https://packages.typst.org/preview/free-cv-1.0.0.tar.gz"
 hash = "sha256-xcW74X+VzfOZ4XxIzy3npTt6nuggDNgzpRVHfW6X8xE="
@@ -10177,6 +10826,18 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[g-exam."0.4.4"]
+url = "https://packages.typst.org/preview/g-exam-0.4.4.tar.gz"
+hash = "sha256-yQxwV6uSj38UKRDvfNR9IUkmsYGtGbxfBr6pj1ebMKg="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Create exams with student information, grade chart, score control, questions, and sub-questions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MatheSchool/typst-g-exam"
+
 [g-exam."0.4.3"]
 url = "https://packages.typst.org/preview/g-exam-0.4.3.tar.gz"
 hash = "sha256-nQd4e5V6M8HSIzq5o7yDHrTljmVvFDzBteMCoSkM1qs="
@@ -10409,6 +11070,30 @@ license = [
 ]
 homepage = "https://gitlab.com/john_t/typst-gantty"
 
+[gb7714-bilingual."0.2.0"]
+url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.0.tar.gz"
+hash = "sha256-J/DvQzbIWSgw/6om0n3/VS1qGreGRynFUfCMDj5mOfA="
+typstDeps = [
+    "citegeist_0_2_0",
+]
+description = "GB/T 7714-2015/2025 bilingual bibliography for Typst with automatic Chinese/English term switching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/gb7714-bilingual"
+
+[gb7714-bilingual."0.1.0"]
+url = "https://packages.typst.org/preview/gb7714-bilingual-0.1.0.tar.gz"
+hash = "sha256-d9c3PObjeU4qgmnqpFtbyUquea18SeLrXBY7b5eCMqk="
+typstDeps = [
+    "citegeist_0_2_0",
+]
+description = "GB/T 7714-2015/2025 bilingual bibliography for Typst with automatic Chinese/English term switching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/gb7714-bilingual"
+
 [genealotree."0.3.0"]
 url = "https://packages.typst.org/preview/genealotree-0.3.0.tar.gz"
 hash = "sha256-zRq5Wn25rsrmFXiThlVhPhEQYU5/umgmJ5XK5tKoa34="
@@ -10450,6 +11135,16 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.1.0"]
+url = "https://packages.typst.org/preview/genotypst-0.1.0.tar.gz"
+hash = "sha256-O5f4jepkN7aPRjAxjC//EEbnQ+354iwzw79L9OC8mgk="
+typstDeps = []
+description = "genotypst: A bioinformatics package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [gentle-clues."1.2.0"]
 url = "https://packages.typst.org/preview/gentle-clues-1.2.0.tar.gz"
 hash = "sha256-oQ/HcKJRijQPM450fNF7vF5WAQCu3bWLmy6bkmrnHfg="
@@ -10612,6 +11307,32 @@ license = [
 ]
 homepage = "https://github.com/elegaanz/georges-yetyp"
 
+[german-fx-invoice."0.2.0"]
+url = "https://packages.typst.org/preview/german-fx-invoice-0.2.0.tar.gz"
+hash = "sha256-bFvzlNnJ8fuu+EL48DkpNXldC9wK6UidTztP/itN0UM="
+typstDeps = [
+    "cades_0_3_1",
+    "ibanator_0_1_0",
+]
+description = "Minimalistic invoice for freelancers based in Germany working with international customers with support for FX"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/2color/typst-german-invoice"
+
+[german-fx-invoice."0.1.0"]
+url = "https://packages.typst.org/preview/german-fx-invoice-0.1.0.tar.gz"
+hash = "sha256-Zf2tfFLrFQUMaSdhbVYEG9G+ji6vroZpjo8AxWiDYLg="
+typstDeps = [
+    "cades_0_3_1",
+    "ibanator_0_1_0",
+]
+description = "Minimalistic invoice for freelancers based in Germany working with international customers with support for FX"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/2color/typst-german-fx-invoice"
+
 [gibz-script."0.1.0"]
 url = "https://packages.typst.org/preview/gibz-script-0.1.0.tar.gz"
 hash = "sha256-EeO7J3h6bv3HWPRPIZ6cC5dIIAq0HCHqIqP+FXkjUcA="
@@ -10668,6 +11389,16 @@ license = [
 ]
 homepage = "https://github.com/RolfBremer/typst-glossary"
 
+[glossarium."0.5.10"]
+url = "https://packages.typst.org/preview/glossarium-0.5.10.tar.gz"
+hash = "sha256-+djwDgdFPxPpLQtytLwlmeQENyzV46J8xbOXxGoHnYY="
+typstDeps = []
+description = "Glossarium is a simple, easily customizable typst glossary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/glossarium"
+
 [glossarium."0.5.9"]
 url = "https://packages.typst.org/preview/glossarium-0.5.9.tar.gz"
 hash = "sha256-0dnDMC0jWETnlEouT/gTO1zF8bOe6fHREU0Op3VzpHI="
@@ -11206,6 +11937,19 @@ license = [
 ]
 homepage = "https://github.com/piepert/grape-suite"
 
+[graph-gen."0.1.0"]
+url = "https://packages.typst.org/preview/graph-gen-0.1.0.tar.gz"
+hash = "sha256-gXOgp+Qq+A/su+OZ5V5Qe3aX2GLm90SM9jgJkmlqlak="
+typstDeps = [
+    "lemmify_0_1_8",
+    "showybox_2_0_4",
+]
+description = "Graph view for your notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/euwbah/graph-gen"
+
 [grayness."0.5.0"]
 url = "https://packages.typst.org/preview/grayness-0.5.0.tar.gz"
 hash = "sha256-svgS7Ze3G56KVa9M7Qcmsgg2CLM+w6Gy4OPFafAwiNE="
@@ -11790,6 +12534,16 @@ license = [
 ]
 homepage = "https://github.com/Moelf/harvard-gsas-thesis-oat"
 
+[haw-hamburg."0.8.1"]
+url = "https://packages.typst.org/preview/haw-hamburg-0.8.1.tar.gz"
+hash = "sha256-F4TmioaPLZNWmbd8sUPALGYZpHlSR+bSCE0rLKj/6g4="
+typstDeps = []
+description = "Unofficial template for writing a report or thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg."0.8.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-0.8.0.tar.gz"
 hash = "sha256-JsZ4N39fNCWXH6gvAjUcnyNMTwqFh7X1tFL+CmTX/90="
@@ -11925,6 +12679,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-bachelor-thesis."0.8.1"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.8.1.tar.gz"
+hash = "sha256-qmc5BycpLTlY9hM+5a0YsNHHLjuZyDaMqzNEcPvbmvs="
+typstDeps = [
+    "glossarium_0_5_9",
+    "haw-hamburg_0_8_1",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-bachelor-thesis."0.8.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.8.0.tar.gz"
 hash = "sha256-QWroWPaeYzwinpD5xqloIKkm/m6XnDP6lDr08mU1CpA="
@@ -12068,6 +12835,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-master-thesis."0.8.1"]
+url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.8.1.tar.gz"
+hash = "sha256-Bb+vNqr7VMHC8lsenJVC78jfLE4OR8MNX5QV0+L/BaI="
+typstDeps = [
+    "glossarium_0_5_9",
+    "haw-hamburg_0_8_1",
+]
+description = "Unofficial template for writing a master-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-master-thesis."0.8.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.8.0.tar.gz"
 hash = "sha256-XydE5/9Exiy8PWC8DmnxnIVWBCwK2hIvw4b2mEaaeBM="
@@ -12211,6 +12991,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-report."0.8.1"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.8.1.tar.gz"
+hash = "sha256-+p2djVW74InOFDTFsn64EoKC4IDuO2b87yIdgpSBoyY="
+typstDeps = [
+    "glossarium_0_5_9",
+    "haw-hamburg_0_8_1",
+]
+description = "Unofficial template for writing a report in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-report."0.8.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-report-0.8.0.tar.gz"
 hash = "sha256-RvkyaqEqb6NK2OmtFvcpjcVhZiBxdV49VyZ0WpzXtcY="
@@ -12500,6 +13293,29 @@ license = [
 ]
 homepage = "https://github.com/hei-templates/hei-synd-thesis"
 
+[helios-polylux."0.1.0"]
+url = "https://packages.typst.org/preview/helios-polylux-0.1.0.tar.gz"
+hash = "sha256-H/FD02yCcUvhn/nyOFIxs7mm70K7HmbMWv8K/TuJOAI="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Helios, a minimal theme for academic presentations with Polylux"
+license = [
+    "AGPL-3.0-or-later",
+]
+
+[herodot."0.4.0"]
+url = "https://packages.typst.org/preview/herodot-0.4.0.tar.gz"
+hash = "sha256-qiyijB/qla8uB1ZiVfm3u9Lqm6xkZeK80AAtFxGRdYM="
+typstDeps = [
+    "cetz_0_4_1",
+]
+description = "A package for making linear timelines, inspired by chronology"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/gnist-dev/herodot"
+
 [herodot."0.3.0"]
 url = "https://packages.typst.org/preview/herodot-0.3.0.tar.gz"
 hash = "sha256-fOlwl0hmDkTd17T7m+UHYmUCoDzO5TwYgLcOBd3MCpk="
@@ -12536,6 +13352,16 @@ license = [
 ]
 homepage = "https://github.com/gnist-dev/herodot"
 
+[heroic."0.1.1"]
+url = "https://packages.typst.org/preview/heroic-0.1.1.tar.gz"
+hash = "sha256-BpChIxHSIhLPadqgO3lf2mPJmWj+ON+XRsNo+LUjrJo="
+typstDeps = []
+description = "Add Heroicons to your documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-heroic"
+
 [heroic."0.1.0"]
 url = "https://packages.typst.org/preview/heroic-0.1.0.tar.gz"
 hash = "sha256-3L551obRnGGTg0j0vfeKJ+QJbfA6yhkDFlW+CEWLjQU="
@@ -12731,6 +13557,16 @@ license = [
     "MIT",
 ]
 
+[hundouk."0.1.0"]
+url = "https://packages.typst.org/preview/hundouk-0.1.0.tar.gz"
+hash = "sha256-P4ovARWN4Oox1+PhWuYvQGnzlys3gbaZafNoJQ68xPk="
+typstDeps = []
+description = "Render kanbun kundoku (漢文訓読) with kunten (訓点) and optional vertical writing-mode"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mkpoli/hundouk"
+
 [hy-dro-gen."0.1.2"]
 url = "https://packages.typst.org/preview/hy-dro-gen-0.1.2.tar.gz"
 hash = "sha256-Ri8wskUHxxhJ0gdbXoAz+jvEmBboPNwMWVS54N64efI="
@@ -13111,6 +13947,16 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-iconic-salmon-svg"
 
+[icu-datetime."0.2.1"]
+url = "https://packages.typst.org/preview/icu-datetime-0.2.1.tar.gz"
+hash = "sha256-tPYkNbw69hil04Rz+iePcr1IabbWKpx/TXXukspvfqw="
+typstDeps = []
+description = "Date and time formatting using ICU4X via WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nerixyz/icu-typ"
+
 [icu-datetime."0.2.0"]
 url = "https://packages.typst.org/preview/icu-datetime-0.2.0.tar.gz"
 hash = "sha256-6CeuNilPvenD4jTYKWK2JY/IVOoz0nv7kF/vjK83xhE="
@@ -13194,6 +14040,16 @@ license = [
 ]
 homepage = "https://github.com/Fricsion/typst-template_ieee-style-single-column"
 
+[ieee-vgtc."0.0.1"]
+url = "https://packages.typst.org/preview/ieee-vgtc-0.0.1.tar.gz"
+hash = "sha256-6zu1LwN+O2c9RUaE6Dj/PRWonq0t5BNiOML8IsqiXc0="
+typstDeps = []
+description = "Templates for IEEE VGTC conferences and TVCG journal papers"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ieeevgtc/ieee-vgtc-typst"
+
 [ijimai."1.0.0"]
 url = "https://packages.typst.org/preview/ijimai-1.0.0.tar.gz"
 hash = "sha256-hjjfA/h+YS2PVGN6cCdscCNufrnNTgmqctY/590cSuA="
@@ -13751,6 +14607,16 @@ license = [
 ]
 homepage = "https://github.com/euwbah/intextual"
 
+[invicta-thesis."1.1.0"]
+url = "https://packages.typst.org/preview/invicta-thesis-1.1.0.tar.gz"
+hash = "sha256-VJAA89Y1si6Tt0r/QygREJTDYQglXzpEBYSqe3AxDb0="
+typstDeps = []
+description = "Master's thesis for Faculty of Engineering of University of Porto"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tonevanda/invicta-thesis"
+
 [invicta-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/invicta-thesis-1.0.0.tar.gz"
 hash = "sha256-1Zo0/JKWkpWeOKGBoBT+iwyqP7GQ+lA9Da3HPFB9U4M="
@@ -13771,6 +14637,34 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.1.1"]
+url = "https://packages.typst.org/preview/invoice-pro-0.1.1.tar.gz"
+hash = "sha256-KCj89MzlCmpdnKj4/62RgZzFLYKN6n9CnsCOvISWItU="
+typstDeps = [
+    "ibanator_0_1_0",
+    "letter-pro_3_0_0",
+    "rustycure_0_2_0",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations and EPC-QR-Code (GiroCode) support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
+[invoice-pro."0.1.0"]
+url = "https://packages.typst.org/preview/invoice-pro-0.1.0.tar.gz"
+hash = "sha256-LRH33uYPRjcln5BA7iuWVO57NjrHCc/qDVvBdvXHkNM="
+typstDeps = [
+    "ibanator_0_1_0",
+    "letter-pro_3_0_0",
+    "rustycure_0_2_0",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations and EPC-QR-Code (GiroCode) support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
 [ionio-illustrate."0.2.0"]
 url = "https://packages.typst.org/preview/ionio-illustrate-0.2.0.tar.gz"
 hash = "sha256-p+Z4u91PvA2APXlk80ZikJTEk+JIhPpIn64Z6P+rLrY="
@@ -13794,6 +14688,28 @@ license = [
     "MIT",
 ]
 
+[ioppub."0.1.0"]
+url = "https://packages.typst.org/preview/ioppub-0.1.0.tar.gz"
+hash = "sha256-Sv3iJjQShjHbZtrC6gynLvPhmq38tSMD3z7/22XRo8o="
+typstDeps = [
+    "equate_0_3_2",
+]
+description = "IOP Publishing article template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/munechika-koyo/ioppub"
+
+[ipsum."0.1.0"]
+url = "https://packages.typst.org/preview/ipsum-0.1.0.tar.gz"
+hash = "sha256-6gy/kbHffUXkpPILeiyyATP9GiR5IHZPUB6181mJT5Y="
+typstDeps = []
+description = "Create placeholder text to suit your design, layout and style"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neuralpain/ipsum"
+
 [iridis."0.1.0"]
 url = "https://packages.typst.org/preview/iridis-0.1.0.tar.gz"
 hash = "sha256-ryceOZ0JS+SN90DO7C1n5D2sqizhM9yrXgW+Oxuo8UA="
@@ -13803,6 +14719,18 @@ license = [
     "MIT",
 ]
 
+[irif."0.0.2"]
+url = "https://packages.typst.org/preview/irif-0.0.2.tar.gz"
+hash = "sha256-N8RN8hBouKjgpXQZL/d9/k97OhGHRcqd+A1dLpcYelw="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+]
+description = "Numerical methods for integration, differentiation and root finding"
+license = [
+    "MIT-0",
+]
+
 [irif."0.0.1"]
 url = "https://packages.typst.org/preview/irif-0.0.1.tar.gz"
 hash = "sha256-uNuwdgAAohs+ZsvwUdSXargjcVDoV1ilc7eckRVCXEY="
@@ -14109,6 +15037,18 @@ license = [
 ]
 homepage = "https://github.com/glpda/typst-iversymbols"
 
+[jabiz."0.1.3"]
+url = "https://packages.typst.org/preview/jabiz-0.1.3.tar.gz"
+hash = "sha256-hc0RT9I/yetmSiRKK0nYYqx794XuO/F1jCFnd6ImHAA="
+typstDeps = [
+    "cjk-unbreak_0_2_1",
+]
+description = "Template for Japanese business documents. 日本語のビジネス文書テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jabiz"
+
 [jabiz."0.1.2"]
 url = "https://packages.typst.org/preview/jabiz-0.1.2.tar.gz"
 hash = "sha256-VULtFe+MCBNIo1r2tpXwmkY08vUU2K4AfSONuIE96bg="
@@ -14143,6 +15083,20 @@ license = [
 ]
 homepage = "https://github.com/kimushun1101/typst-jabiz"
 
+[jaconf."0.7.0"]
+url = "https://packages.typst.org/preview/jaconf-0.7.0.tar.gz"
+hash = "sha256-E6cKOUQymRljXYQmPgYLEiaN5szmj0hkA6KDxT8Az/M="
+typstDeps = [
+    "cjk-unbreak_0_2_2",
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese academic conference papers. 日本語の学会論文テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jaconf"
+
 [jaconf."0.6.0"]
 url = "https://packages.typst.org/preview/jaconf-0.6.0.tar.gz"
 hash = "sha256-O4kDiSJC4VRK0W0mrWLfpiG35tqEoGXzZKfMHrlQtGc="
@@ -14277,6 +15231,16 @@ license = [
 ]
 homepage = "https://github.com/kimushun1101/typst-jp-conf-template"
 
+[jastylest."0.1.3"]
+url = "https://packages.typst.org/preview/jastylest-0.1.3.tar.gz"
+hash = "sha256-3pQRokh/QYPLNsQa6BoeAJ99e73PqBQynTAtuDwzCQE="
+typstDeps = []
+description = "You can set up style templates for writing reports, papers, and slides in Japanese. It works similarly to LaTeX"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/raygo0312/jastylest.git"
+
 [jastylest."0.1.2"]
 url = "https://packages.typst.org/preview/jastylest-0.1.2.tar.gz"
 hash = "sha256-4MIjcyWdA0pMTGNSR7UmYflpKNIMzRe6Zmrr2odF968="
@@ -14499,6 +15463,15 @@ license = [
     "MIT",
 ]
 
+[juti."0.0.3"]
+url = "https://packages.typst.org/preview/juti-0.0.3.tar.gz"
+hash = "sha256-z3OllgBctVj++hEOV3Gz4l/idgmw3+ry/yFWcOadzKA="
+typstDeps = []
+description = "Template for writing articles for JUTI: Jurnal Ilmiah Teknologi Informasi"
+license = [
+    "MIT",
+]
+
 [juti."0.0.2"]
 url = "https://packages.typst.org/preview/juti-0.0.2.tar.gz"
 hash = "sha256-BcluOxlfOmvwCMGY1tnoLMOGpGw2FK+K4O9VbmAXDIc="
@@ -14517,6 +15490,16 @@ license = [
     "MIT",
 ]
 
+[k-mapper."1.4.0"]
+url = "https://packages.typst.org/preview/k-mapper-1.4.0.tar.gz"
+hash = "sha256-f3ee+jHt9zaSYJj3tUrPk6dgUsVNO/gCeW4EuAZdayQ="
+typstDeps = []
+description = "A package to add Karnaugh maps into Typst projects"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/derekchai/typst-karnaugh-map"
+
 [k-mapper."1.3.0"]
 url = "https://packages.typst.org/preview/k-mapper-1.3.0.tar.gz"
 hash = "sha256-d9/pdDMbCIiJxveqqHxpe9PRdzZzJ4RNLRvIds98WUM="
@@ -14614,6 +15597,16 @@ license = [
 ]
 homepage = "https://github.com/tguichaoua/kebab-chart"
 
+[keepsake."0.1.0"]
+url = "https://packages.typst.org/preview/keepsake-0.1.0.tar.gz"
+hash = "sha256-QuGiPWpyGfkSrUEmlwaZ9oRiEc/w2wPgnyodtUKOX2w="
+typstDeps = []
+description = "Create printable, folding cards for all occasions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/williambdean/keepsake"
+
 [keyle."0.2.0"]
 url = "https://packages.typst.org/preview/keyle-0.2.0.tar.gz"
 hash = "sha256-RhC88JBzKG1muu+hoWB/Y8Q6/KUyeU72EU0OzllpUBA="
@@ -14665,6 +15658,20 @@ license = [
     "MIT",
 ]
 
+[kino."0.1.0"]
+url = "https://packages.typst.org/preview/kino-0.1.0.tar.gz"
+hash = "sha256-jdKv+Zh/RoxsZnI3nNnWJHQnawOpaXxu5bKwxxb4yp4="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "lilaq_0_5_0",
+]
+description = "A proof of concept package for creating animations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aualbert/kino"
+
 [kiresume."0.1.17"]
 url = "https://packages.typst.org/preview/kiresume-0.1.17.tar.gz"
 hash = "sha256-/0IIJl3tUCWDYDt2aoW3HYmRodtLvpOXuVNraa3WqiA="
@@ -14822,6 +15829,22 @@ license = [
 ]
 homepage = "https://github.com/Harry-Chen/kouhu"
 
+[kthesis."0.1.3"]
+url = "https://packages.typst.org/preview/kthesis-0.1.3.tar.gz"
+hash = "sha256-ypLafTRIDV54rjrK2JxKLD7TgZpXryfsNQv38FP33lI="
+typstDeps = [
+    "glossarium_0_5_8",
+    "headcount_0_1_0",
+    "hydra_0_6_1",
+    "linguify_0_4_2",
+]
+description = "Unofficial thesis template for KTH Royal Institute of Technology"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/RafDevX/kthesis-typst"
+
 [kthesis."0.1.2"]
 url = "https://packages.typst.org/preview/kthesis-0.1.2.tar.gz"
 hash = "sha256-p8FiG2pRXHh1YCZJXOda4u5/1WXj+q0XWq4FkOfhCVA="
@@ -14870,6 +15893,16 @@ license = [
 ]
 homepage = "https://github.com/RafDevX/kthesis-typst"
 
+[kuddle."0.1.0"]
+url = "https://packages.typst.org/preview/kuddle-0.1.0.tar.gz"
+hash = "sha256-ln4c3frS9qL+jwVG9sdNGz1NFH/W63nfSO4BhIutLhI="
+typstDeps = []
+description = "A kdl parser"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ludwig-austermann/kuddle"
+
 [kunskap."0.1.0"]
 url = "https://packages.typst.org/preview/kunskap-0.1.0.tar.gz"
 hash = "sha256-drCRPbJP5vdJ1/oAcEVVlt8/UO+eHVH+GYRAsvJQYlg="
@@ -15036,6 +16069,16 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-latedef"
 
+[latex-compat."0.1.0"]
+url = "https://packages.typst.org/preview/latex-compat-0.1.0.tar.gz"
+hash = "sha256-3BrZAzbp0eB1gPb9vfld0HxI5QKOy+EKi8wnH12ZmjI="
+typstDeps = []
+description = "LaTeX compatibility commands"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-latexcompat"
+
 [latex-lookalike."0.1.4"]
 url = "https://packages.typst.org/preview/latex-lookalike-0.1.4.tar.gz"
 hash = "sha256-jqdXb7WgAosPzNvbgJGm6cJPN66ogMbV5aRiIhRES28="
@@ -15133,6 +16176,31 @@ license = [
 ]
 homepage = "https://github.com/davystrong/layout-ltd"
 
+[leetcode-livebook."0.1.1"]
+url = "https://packages.typst.org/preview/leetcode-livebook-0.1.1.tar.gz"
+hash = "sha256-2uOCHdsUGj52dXTvWhWxQYAbTXtvzvTvtl3R8Y7JYpU="
+typstDeps = [
+    "cetz_0_4_2",
+    "leetcode-livebook_0_1_0",
+]
+description = "Practice LeetCode with built-in tests and visualizations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucifer1004/leetcode.typ"
+
+[leetcode-livebook."0.1.0"]
+url = "https://packages.typst.org/preview/leetcode-livebook-0.1.0.tar.gz"
+hash = "sha256-7CRGaqiPO9TEvmM9hgu4whi4jdNut4KMRBoidMG7ivo="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Practice LeetCode with built-in tests and visualizations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucifer1004/leetcode.typ"
+
 [leetify."0.1.0"]
 url = "https://packages.typst.org/preview/leetify-0.1.0.tar.gz"
 hash = "sha256-poj6F9DTCBcw4aoZGnoJzxS6QnqgsiGw/KTl1i3obPA="
@@ -15538,6 +16606,16 @@ license = [
 ]
 homepage = "https://github.com/KenyC/typst-lingotree"
 
+[linguify."0.5.0"]
+url = "https://packages.typst.org/preview/linguify-0.5.0.tar.gz"
+hash = "sha256-Tgw1n6o0KNqVY2KQRV5ll+F2kRp6gCXRaUVMQ2vo7hg="
+typstDeps = []
+description = "Load strings for different languages easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/linguify"
+
 [linguify."0.4.2"]
 url = "https://packages.typst.org/preview/linguify-0.4.2.tar.gz"
 hash = "sha256-ZwDpQZT19wqo2nrhIHaMHZPTyHam3/BhMlsYuPLR8a0="
@@ -15628,6 +16706,19 @@ license = [
 ]
 homepage = "https://github.com/ellsphillips/linked-cv"
 
+[linkify."0.1.2"]
+url = "https://packages.typst.org/preview/linkify-0.1.2.tar.gz"
+hash = "sha256-Rt/h/fM/QM313zTDiXWNQXT19PLIG+nGGmXBSZdOPCA="
+typstDeps = [
+    "based_0_2_0",
+    "percencode_0_1_0",
+]
+description = "Generate URLs and nicely formatted links to web media contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vanleefxp/linkify_typ"
+
 [linkify."0.1.1"]
 url = "https://packages.typst.org/preview/linkify-0.1.1.tar.gz"
 hash = "sha256-UZ9ewiKMMs0hT3vR4NQ4SMJPlQzRwZ42iyHZDDradtU="
@@ -15685,6 +16776,17 @@ license = [
 ]
 homepage = "https://github.com/thatfloflo/typst-linphon"
 
+[lion-ecl."0.1.0"]
+url = "https://packages.typst.org/preview/lion-ecl-0.1.0.tar.gz"
+hash = "sha256-xweKuikRs0L6cNn68sEBynYe89m6VpsHnhosG5gLRDY="
+typstDeps = [
+    "codly_1_3_0",
+]
+description = "A template for Ecole Centrale de Lyon student report"
+license = [
+    "MIT",
+]
+
 [litfass."0.1.1"]
 url = "https://packages.typst.org/preview/litfass-0.1.1.tar.gz"
 hash = "sha256-o91DUjBvdQXbwhtbEAlGXcPMifaUTPcT/DVsuu2rHNo="
@@ -15703,6 +16805,16 @@ license = [
     "MIT",
 ]
 
+[loom."0.1.0"]
+url = "https://packages.typst.org/preview/loom-0.1.0.tar.gz"
+hash = "sha256-ZIq/CpRRe+52A4MHCXcgz+Z+kH1Ook+rypVXn+knp60="
+typstDeps = []
+description = "A meta-engine for reactive documents, bidirectional data flow, and global state management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/loom"
+
 [lovelace."0.3.0"]
 url = "https://packages.typst.org/preview/lovelace-0.3.0.tar.gz"
 hash = "sha256-thSCDGxcTfykwUYjUsxBC7Xnei6dXiGybA8wyUoqKjo="
@@ -15769,6 +16881,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[lumen."0.1.3"]
+url = "https://packages.typst.org/preview/lumen-0.1.3.tar.gz"
+hash = "sha256-XvhrXwoRaXjlmLU/W+Lb8waFMDW/5OIOIv626Xz9VDI="
+typstDeps = []
+description = "unofficial template of the Université libre de Bruxelles thesis front cover"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/mononym/typst-ulb-phd-cover"
+
 [lumen."0.1.2"]
 url = "https://packages.typst.org/preview/lumen-0.1.2.tar.gz"
 hash = "sha256-25ZXn7Fg1T7vav7oekne13JVyIJNwtBdram9OqRh3Sk="
@@ -15799,6 +16921,16 @@ license = [
 ]
 homepage = "https://codeberg.org/mononym/typst-ulb-phd-cover"
 
+[lure."0.2.0"]
+url = "https://packages.typst.org/preview/lure-0.2.0.tar.gz"
+hash = "sha256-ruRclPuzCf8v7rnFjJolVgn3mG3LgK8ZwJ6mtw/sHKc="
+typstDeps = []
+description = "Parse and normalize URLs, based on the WHATWG URL Standard, powered by rust-url and WebAssembly"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/YDX-2147483647/typst-lure"
+
 [lure."0.1.0"]
 url = "https://packages.typst.org/preview/lure-0.1.0.tar.gz"
 hash = "sha256-AhJHPrxXiptVvI2mvIbwyzQg1X10cmmCmGxsrriIrPI="
@@ -16120,6 +17252,16 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-mantys"
 
+[manuscr-ismin."0.2.0"]
+url = "https://packages.typst.org/preview/manuscr-ismin-0.2.0.tar.gz"
+hash = "sha256-HOU9kquP0+ndRIS5kTopJXqVe0jSG6l3o4tDMVqOhU0="
+typstDeps = []
+description = "Writing reports and/or various documents at the École des Mines de Saint-Étienne (unofficial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/senaalem/manuscr-ismin"
+
 [manuscr-ismin."0.1.0"]
 url = "https://packages.typst.org/preview/manuscr-ismin-0.1.0.tar.gz"
 hash = "sha256-vHCxn7msNu6AsmaozKRrzdNCh/CnQEKiqdnpZZYKCEY="
@@ -16270,6 +17412,18 @@ license = [
 ]
 homepage = "https://github.com/krisjdev/university-of-lincoln-thesis"
 
+[markly."0.4.0"]
+url = "https://packages.typst.org/preview/markly-0.4.0.tar.gz"
+hash = "sha256-XuMKgEAYTC8qhgqrewFjC6G5xj702UUBrZAmyiCen1A="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Typst package for bleed, cut and registration marks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cskeeters/typst-markly"
+
 [markly."0.3.0"]
 url = "https://packages.typst.org/preview/markly-0.3.0.tar.gz"
 hash = "sha256-tOTkwsozXxUaOPFWUhiMjltd6yNjMaJskdb869AJjdU="
@@ -16393,6 +17547,26 @@ license = [
 ]
 homepage = "https://github.com/sxdl/MCM-Typst-template"
 
+[meander."0.4.0"]
+url = "https://packages.typst.org/preview/meander-0.4.0.tar.gz"
+hash = "sha256-3BbN7u6R61DJmh+7pMOX1amEeSCxMR3DKOmsrhFEKzU="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
+[meander."0.3.1"]
+url = "https://packages.typst.org/preview/meander-0.3.1.tar.gz"
+hash = "sha256-qB+oxzZQycI08iUt2/H8QeZSScP9MUAwPj/xhwZKuIg="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
 [meander."0.3.0"]
 url = "https://packages.typst.org/preview/meander-0.3.0.tar.gz"
 hash = "sha256-hK9ev0epq1+A88eU42uBLb4a5ZrjkT6k0lnoqUbSyiA="
@@ -16750,6 +17924,18 @@ license = [
 ]
 homepage = "https://github.com/polylux-typ/metropolis"
 
+[metropolyst."0.1.0"]
+url = "https://packages.typst.org/preview/metropolyst-0.1.0.tar.gz"
+hash = "sha256-6J8A9NGUj3fhnP+g5vnfptaSesDPvfc0OugqG4V8q7g="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Configurable Metropolis presentation theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benzipperer/metropolyst"
+
 [miage-rapide-tp."0.1.2"]
 url = "https://packages.typst.org/preview/miage-rapide-tp-0.1.2.tar.gz"
 hash = "sha256-WmlEiIIg1THwzgDk3xcXEAIBd+ZTZYpb5fWT8kgQ35Q="
@@ -16957,6 +18143,20 @@ license = [
 ]
 homepage = "https://github.com/Dav1com/minerva-report-fcfm"
 
+[minerva-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/minerva-thesis-0.2.1.tar.gz"
+hash = "sha256-u80YYYEXtvZ1GkCg1LLiKiEHsQS6SrVCseUMPcd6Nvw="
+typstDeps = [
+    "abbr_0_3_0",
+    "alexandria_0_2_2",
+    "subpar_0_2_2",
+]
+description = "Doctoral and master's theses following guidelines at Ghent University and providing some additional functions and features"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lvandevelde/typst-minerva-thesis"
+
 [minerva-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/minerva-thesis-0.2.0.tar.gz"
 hash = "sha256-NgQzAXTwqHrYVe+h3q+MZbrKVBN44wjyRQ05QlDXcKU="
@@ -16983,6 +18183,16 @@ license = [
 ]
 homepage = "https://github.com/lvandevelde/Typst-UGent-thesis"
 
+[minicise."0.1.0"]
+url = "https://packages.typst.org/preview/minicise-0.1.0.tar.gz"
+hash = "sha256-3yUdBpQjlF0Jy4i9h0f8X5rxlpSpNM8iRBfcrHQs/5A="
+typstDeps = []
+description = "Minimal exercise sheet, providing a simple header and title"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/max-dau/minicise"
+
 [minideck."0.2.1"]
 url = "https://packages.typst.org/preview/minideck-0.2.1.tar.gz"
 hash = "sha256-UuH/zXlYpibGZaQgpiifTmmA/8swJ+OUAlgWkBghsYk="
@@ -17550,6 +18760,33 @@ license = [
 ]
 homepage = "https://github.com/mosrat/modern-bnu-thesis"
 
+[modern-buaa-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-buaa-thesis-0.2.0.tar.gz"
+hash = "sha256-AwXlmsb8Nitn+DhxHhK3W/O4/9B1du/x/8tv7CeQ938="
+typstDeps = [
+    "cuti_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A modern thesis template for BUAA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wangjq4214/buaa-thesis"
+
+[modern-buaa-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/modern-buaa-thesis-0.1.2.tar.gz"
+hash = "sha256-g4h/+6rfzM2+1fCVxLh1EbKBY+x7GhzTj6lJjI0fY6U="
+typstDeps = [
+    "cuti_0_3_0",
+    "lovelace_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A modern thesis template for BUAA"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wangjq4214/buaa-thesis"
+
 [modern-buaa-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/modern-buaa-thesis-0.1.1.tar.gz"
 hash = "sha256-y4X7IWYd4+SW+DQG7GmNT/T5cEvwp6JRxXcsKn1/ot4="
@@ -18005,6 +19242,22 @@ license = [
 ]
 homepage = "https://github.com/KercyDing/modern-hfut-report"
 
+[modern-hkust-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-hkust-thesis-0.1.1.tar.gz"
+hash = "sha256-Wc82xsrCgCTeUwV7W9HEIrlsG7lgXjE9BEguwSzWkX0="
+typstDeps = [
+    "abbr_0_2_3",
+    "booktabs_0_0_4",
+    "datify-core_1_0_0",
+    "numbly_0_1_0",
+    "titleize_0_1_1",
+]
+description = "📄 Thesis Template for HKUST-GZ in typst"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.hkust-gz.edu.cn/jlu625/typst-thesis-template"
+
 [modern-hkust-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-hkust-thesis-0.1.0.tar.gz"
 hash = "sha256-sBNXAJYFrm88NhvxpTKrHXIGGDqa6dPJRry45CKLAO0="
@@ -18111,6 +19364,30 @@ license = [
 ]
 homepage = "https://github.com/MrToWy/hsh-thesis"
 
+[modern-hust-cs-report."0.1.1"]
+url = "https://packages.typst.org/preview/modern-hust-cs-report-0.1.1.tar.gz"
+hash = "sha256-lmumT4UBbNJJHhWOwXCdBtygi1RxvtYrXp1f/NtZJus="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial curriculum and lab report template for the School of Computer Science at HUST"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Paulkm2006/modern-hust-cs-report"
+
+[modern-hust-cs-report."0.1.0"]
+url = "https://packages.typst.org/preview/modern-hust-cs-report-0.1.0.tar.gz"
+hash = "sha256-+PpU3ZIC7uf4dftN82rgu/JPHmuvBfe2j20Nw3CaraI="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial curriculum and lab report template for the School of Computer Science at HUST"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Paulkm2006/modern-hust-cs-report"
+
 [modern-hust-cse-report."0.1.0"]
 url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.0.tar.gz"
 hash = "sha256-xp03V7PC+OnC/NnQUm5A4awBjg9W2XXRwgyZUqYzaYY="
@@ -18193,6 +19470,16 @@ license = [
 ]
 homepage = "https://github.com/bojohnson5/modern-iu-thesis"
 
+[modern-jakarta-cv."0.1.0"]
+url = "https://packages.typst.org/preview/modern-jakarta-cv-0.1.0.tar.gz"
+hash = "sha256-fO03o5zeoNVOOF9o3aGsTO2878axZXom2AjwLyRfGCk="
+typstDeps = []
+description = "A professional, ultra-tight CV template optimized for marketing and business roles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bulgogipedas/modern-jakarta-cv"
+
 [modern-mla."0.1.0"]
 url = "https://packages.typst.org/preview/modern-mla-0.1.0.tar.gz"
 hash = "sha256-JGsMcYkoS8P5D/n94WPCE1vCQIhGOHbu4adZ5T0UYQ4="
@@ -18393,6 +19680,52 @@ license = [
     "MIT",
 ]
 
+[modern-pku-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-pku-thesis-0.2.0.tar.gz"
+hash = "sha256-HKGYjBsZqHxFqXLYLmglj0tuAgkNLd2Ngzembx4A/50="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_0",
+    "itemize_0_2_0",
+]
+description = "Dissertation template for Peking University (PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/pkuthss-typst"
+
+[modern-pku-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-pku-thesis-0.1.1.tar.gz"
+hash = "sha256-TmXYSs71Lh+ZFMru79wnU/AnUhar0GORv4/sbMzcLBc="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+]
+description = "Dissertation template for Peking University (PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/pkuthss-typst"
+
+[modern-pku-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-pku-thesis-0.1.0.tar.gz"
+hash = "sha256-Y4rh3fuxRq6VrRO0bQ1JI3fjBjnXLccUj9cJxYl3Iu8="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+]
+description = "Dissertation template for Peking University (PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/pkuthss-typst"
+
 [modern-report-umfds."0.1.2"]
 url = "https://packages.typst.org/preview/modern-report-umfds-0.1.2.tar.gz"
 hash = "sha256-YVoSuE6U+FJFLTe71/8vFpd3oP6bRGQ6ovBAiniVUWU="
@@ -18599,6 +19932,18 @@ license = [
 ]
 homepage = "https://github.com/XY-cpp/typst-shu-thesis"
 
+[modern-sjtu-report."0.1.1"]
+url = "https://packages.typst.org/preview/modern-sjtu-report-0.1.1.tar.gz"
+hash = "sha256-9gzp7S49zKKyGzGXXGmxlHppnsjQy0QpFSsHOkj48Ls="
+typstDeps = [
+    "lovelace_0_3_0",
+]
+description = "A lab report template for SJTU in Typst"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/StellarLane/modern-sjtu-report"
+
 [modern-sjtu-thesis."0.5.1"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.5.1.tar.gz"
 hash = "sha256-smLLOXtmnMx8eiG/6dv/eoPF4KLK1vYv4DgFJYquXaQ="
@@ -18795,6 +20140,22 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/typst-sjtu-thesis-master"
 
+[modern-sustech-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-sustech-thesis-0.2.0.tar.gz"
+hash = "sha256-EZ3xLBM8ve9CICgpKF8bVV7kuV0utu04FcCIxIRvBO8="
+typstDeps = [
+    "conjak_0_2_3",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "numbly_0_1_0",
+    "subpar_0_2_2",
+]
+description = "南方科技大学的学士、硕士、博士学位论文模版。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lace-wing/lacy-sustech-thesis.typ"
+
 [modern-sustech-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/modern-sustech-thesis-0.1.1.tar.gz"
 hash = "sha256-QDo0ILNewya1ecyfMX1lcqzG5OvUkPOOZuTcEb2vfNQ="
@@ -19232,6 +20593,20 @@ license = [
 ]
 homepage = "https://github.com/ustctug/modern-ustc-proposal"
 
+[modern-whs-assignment."0.3.0"]
+url = "https://packages.typst.org/preview/modern-whs-assignment-0.3.0.tar.gz"
+hash = "sha256-pZu9LgD4xJuuQ6aDa1ssI8rMp56Sz4qEXa4IBNFj58Y="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_9",
+]
+description = "Assignment template for Westfälische Hochschule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex289/whs-typst-templates"
+
 [modern-whs-assignment."0.2.1"]
 url = "https://packages.typst.org/preview/modern-whs-assignment-0.2.1.tar.gz"
 hash = "sha256-uP8ZDJN5kFfUW/4ZlgQGYfUe9gnxZAvVv6hcwtoZkp0="
@@ -19272,6 +20647,20 @@ license = [
 ]
 homepage = "https://github.com/alex289/whs-typst-templates"
 
+[modern-whs-thesis."0.5.0"]
+url = "https://packages.typst.org/preview/modern-whs-thesis-0.5.0.tar.gz"
+hash = "sha256-Scc2z8xxDdpnu/m0wfI/iVEUEIcL1yjSyCdRtCV6baA="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_9",
+]
+description = "Thesis template for Westfälische Hochschule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex289/whs-typst-templates"
+
 [modern-whs-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-whs-thesis-0.4.0.tar.gz"
 hash = "sha256-IxuvqGXy51u0arHU41KRhqlL9UjxhWDWIUJv+tdnPjU="
@@ -19671,6 +21060,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-moodular"
 
+[mousse-notes."1.0.0"]
+url = "https://packages.typst.org/preview/mousse-notes-1.0.0.tar.gz"
+hash = "sha256-nTJLUBgDTx3UyFMfa4L7fr67PGCguBwuVfZv6F9yrpA="
+typstDeps = []
+description = "Lecture notes with a style inspired by old math books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dogeystamp/mousse-notes"
+
 [mtret."0.1.0"]
 url = "https://packages.typst.org/preview/mtret-0.1.0.tar.gz"
 hash = "sha256-ENlVrYOxeSGOwSLAyOxuafbkX4X5mxOh88ZNM74pJgs="
@@ -19764,6 +21163,16 @@ license = [
 ]
 homepage = "https://github.com/Emberwhirl/muw-touying-community"
 
+[naifs-islamic-research-toolkit."0.1.0"]
+url = "https://packages.typst.org/preview/naifs-islamic-research-toolkit-0.1.0.tar.gz"
+hash = "sha256-QfcmGnCsVUSZjDOhm8LbHuxtbLI5IaLB9Uf7ee9AHwk="
+typstDeps = []
+description = "Render Quranic text using the Madinah Mushaf (King Fahd Complex) fonts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/NaifAlsultan/typst-quran-package"
+
 [name-it."0.1.2"]
 url = "https://packages.typst.org/preview/name-it-0.1.2.tar.gz"
 hash = "sha256-Pdz3NnF03i37t8k7rmS29MEf4oRW2j0eqQPipyAmw7w="
@@ -19862,6 +21271,32 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-cv."0.6.2"]
+url = "https://packages.typst.org/preview/neat-cv-0.6.2.tar.gz"
+hash = "sha256-j/FXF60M2MYnDp6umsXEsra2PnPH6dMHkMDuXmdtWsM="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
+[neat-cv."0.6.1"]
+url = "https://packages.typst.org/preview/neat-cv-0.6.1.tar.gz"
+hash = "sha256-86gsxCne1zhg1RBHktkJZiRnpMwlPdzHRiyJMpYPWfI="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
 [neat-cv."0.6.0"]
 url = "https://packages.typst.org/preview/neat-cv-0.6.0.tar.gz"
 hash = "sha256-K+i5yfQ4deSKjxlO+O0u6z5/SIBC60qQFYN7lw7y3TE="
@@ -20470,6 +21905,28 @@ license = [
 ]
 homepage = "https://github.com/flaribbit/numbly"
 
+[numeris-scribere."0.1.3"]
+url = "https://packages.typst.org/preview/numeris-scribere-0.1.3.tar.gz"
+hash = "sha256-OaCojRh5WlU/0y8N5n9938iaDVRjldSnjtg7iiJIIFc="
+typstDeps = [
+    "ctxjs_0_3_2",
+]
+description = "Literal naming of numbers in multiple languages"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/Simon-Laux/numeris-scribere"
+
+[numty."0.1.0"]
+url = "https://packages.typst.org/preview/numty-0.1.0.tar.gz"
+hash = "sha256-BmzO+BQiIHNqNYFHWRf1sR7abpGap5OysYdftzBA8oU="
+typstDeps = []
+description = "Numeric Typst: Perform mathematical operations on n-dimensional matrices, vectors and numbers with numpy-like broadcasting rules"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/PabloRuizCuevas/numty"
+
 [numty."0.0.5"]
 url = "https://packages.typst.org/preview/numty-0.0.5.tar.gz"
 hash = "sha256-hQ0G8J6ZVCrBxbyA4agWBepGHxLf81qCLxw592UuqO0="
@@ -20597,6 +22054,16 @@ license = [
 ]
 homepage = "https://github.com/baptiste/nutshell"
 
+[nutthead-ebnf."0.3.1"]
+url = "https://packages.typst.org/preview/nutthead-ebnf-0.3.1.tar.gz"
+hash = "sha256-Ya5g1tTigVAGZk4eOwdZ3swZ2FPCC8d6hrgX7F6b68s="
+typstDeps = []
+description = "A package to render Extended Backus-Naur Form (EBNF) grammars"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nutthead/nutthead-ebnf.typ"
+
 [nutthead-ebnf."0.2.0"]
 url = "https://packages.typst.org/preview/nutthead-ebnf-0.2.0.tar.gz"
 hash = "sha256-JHrwCOr0/io9y/31AHtIj+TKFVPR1IzTf117Tzofgr8="
@@ -20607,6 +22074,16 @@ license = [
 ]
 homepage = "https://github.com/nutthead/nutthead-ebnf.typ"
 
+[oasis-align."0.3.3"]
+url = "https://packages.typst.org/preview/oasis-align-0.3.3.tar.gz"
+hash = "sha256-i1zZnVEGn5966680C1HU8l48O7Dp3UIcliCuV21JOVY="
+typstDeps = []
+description = "Cleanly place content side by side with equal heights using automatic content sizing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jdpieck/oasis-align"
+
 [oasis-align."0.3.2"]
 url = "https://packages.typst.org/preview/oasis-align-0.3.2.tar.gz"
 hash = "sha256-rthT6LNU65lw5pcz9tPiL/5wurbOxRow0xQW42+qxrY="
@@ -20988,6 +22465,26 @@ license = [
 ]
 homepage = "https://github.com/andrea-orione/orionotes"
 
+[ose-pic."0.1.1"]
+url = "https://packages.typst.org/preview/ose-pic-0.1.1.tar.gz"
+hash = "sha256-xzWShabPbmt/i5jrF2x1dxa4NlfO2Riv8vgXV/LWhC4="
+typstDeps = []
+description = "LaTeX compatibility commands"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/ose-pic-typst"
+
+[ose-pic."0.1.0"]
+url = "https://packages.typst.org/preview/ose-pic-0.1.0.tar.gz"
+hash = "sha256-uj3sv2LsiAT2xNyEnm7wRN06Pby6uVHIAzfr8k/4Bp0="
+typstDeps = []
+description = "LaTeX compatibility commands"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/ose-pic-typst"
+
 [ostfriesen-layout."0.1.0"]
 url = "https://packages.typst.org/preview/ostfriesen-layout-0.1.0.tar.gz"
 hash = "sha256-LjQb2C6xpIBvOMPhgr3bXmmJrPggk/wB7YNDsgSCAR0="
@@ -21002,6 +22499,16 @@ license = [
 ]
 homepage = "https://github.com/TobiBeh/HS-Emden-Leer-Typst-Template"
 
+[ourchat."0.2.2"]
+url = "https://packages.typst.org/preview/ourchat-0.2.2.tar.gz"
+hash = "sha256-w+0DQsa1yAcj4w9gDCPSksAvZgw/k2F6MHTEWRe8PJY="
+typstDeps = []
+description = "Forge wonderful chat messages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/QuadnucYard/ourchat-typ"
+
 [ourchat."0.2.1"]
 url = "https://packages.typst.org/preview/ourchat-0.2.1.tar.gz"
 hash = "sha256-SutkP9LuOhH/wev3eQex8UvqeAsdYF7OwvZJG2p+JjY="
@@ -21138,6 +22645,38 @@ license = [
 ]
 homepage = "https://gitlab.com/doggobit/typst-owlbear"
 
+[ox-scholar."0.2.0"]
+url = "https://packages.typst.org/preview/ox-scholar-0.2.0.tar.gz"
+hash = "sha256-ZOAfB/8HCKlGHrNPWKlFIS5suzus5pq7MyuomBJq1wo="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Unofficial Oxford DPhil thesis template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fcelli/ox-scholar"
+
+[ox-scholar."0.1.1"]
+url = "https://packages.typst.org/preview/ox-scholar-0.1.1.tar.gz"
+hash = "sha256-UJC6TVltHMfeiXXkKpykvZuwTbXYnyUs+P8bK3EOFtY="
+typstDeps = []
+description = "Unofficial Oxford DPhil thesis template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fcelli/ox-scholar"
+
+[ox-scholar."0.1.0"]
+url = "https://packages.typst.org/preview/ox-scholar-0.1.0.tar.gz"
+hash = "sha256-1QHc/QdLJH0hO3kAQnQ1tN34tNAl4zdCyhVM3y5wZLE="
+typstDeps = []
+description = "Unofficial Oxford DPhil thesis template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fcelli/ox-scholar"
+
 [oxdraw."0.1.0"]
 url = "https://packages.typst.org/preview/oxdraw-0.1.0.tar.gz"
 hash = "sha256-L+boejcN9ATCubeMkXdTPfrg/rGzr464zVwz5x913oU="
@@ -21214,6 +22753,21 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/paiagram"
 
+[palimset."0.1.0"]
+url = "https://packages.typst.org/preview/palimset-0.1.0.tar.gz"
+hash = "sha256-hcJ3iawyuxmZz9wouPm8h3HxHOu9vIq2htgcj5fEqhM="
+typstDeps = [
+    "cetz_0_4_2",
+    "charged-ieee_0_1_4",
+    "js_0_1_3",
+    "touying_0_6_1",
+]
+description = "A package that shows the differences between two documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tkrhsmt/palimset"
+
 [pannotyp."0.0.1"]
 url = "https://packages.typst.org/preview/pannotyp-0.0.1.tar.gz"
 hash = "sha256-uYYkP+fsvpDcB5GG2ZoRxL7EzE7NG871mGUUP4GNhK4="
@@ -21364,6 +22918,57 @@ license = [
 ]
 homepage = "https://github.com/sebmestrallet/typst-paris-saclay-thesis-flat"
 
+[patatrac."0.5.0"]
+url = "https://packages.typst.org/preview/patatrac-0.5.0.tar.gz"
+hash = "sha256-muCkMYjZVVBMWEZIQ7cToLtSalsT4EZvtQHJyQ+AQgY="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A powerful and user-friendly Typst package for drawing physics diagrams"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/ZaninDavide/patatrac"
+
+[patstdlib."0.3.0"]
+url = "https://packages.typst.org/preview/patstdlib-0.3.0.tar.gz"
+hash = "sha256-/aNpCPP1nPQZ6qzlQG3whWpgki7wlCHrtzJuqEssqFY="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "typsy_0_2_1",
+]
+description = "Some standard pieces I find useful: fonts, subfigures, algorithms, labeled enums, etc"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/patstdlib"
+
+[patstdlib."0.2.0"]
+url = "https://packages.typst.org/preview/patstdlib-0.2.0.tar.gz"
+hash = "sha256-Ds6Oqfp13uA+jCFgWk++Qm1YCjlT9XCt/rL6HVpGvMk="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "typsy_0_2_1",
+]
+description = "Some standard pieces I find useful: fonts, subfigures, algorithms, labeled enums, etc"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/patstdlib"
+
+[patstdlib."0.1.0"]
+url = "https://packages.typst.org/preview/patstdlib-0.1.0.tar.gz"
+hash = "sha256-AGtTmT9JVrl1VNQVDYxjSQhmRGCkjp17+LirVoVNItk="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "typsy_0_2_1",
+]
+description = "Some standard pieces I find useful: fonts, subfigures, algorithms, labeled enums, etc"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/patstdlib"
+
 [pavemat."0.2.0"]
 url = "https://packages.typst.org/preview/pavemat-0.2.0.tar.gz"
 hash = "sha256-ioR1YD0kpmqmheXasyI1NrbpdjtAOGvzkjGOOkGUuKk="
@@ -21444,6 +23049,16 @@ license = [
 ]
 homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
 
+[pc-letter."0.3.1"]
+url = "https://packages.typst.org/preview/pc-letter-0.3.1.tar.gz"
+hash = "sha256-brIgFySVGWIn0v20GR/ljw1J5BQGhfTddKtjSYlMd7E="
+typstDeps = []
+description = "A simple letter template for personal correspondence"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/thatfloflo/typst-pc-letter"
+
 [pc-letter."0.3.0"]
 url = "https://packages.typst.org/preview/pc-letter-0.3.0.tar.gz"
 hash = "sha256-yCQ2S4RF6pfdteQdIFqq695szCubKw8d0s5+sbaQJVU="
@@ -21484,6 +23099,16 @@ license = [
 ]
 homepage = "https://github.com/thatfloflo/typst-pc-letter"
 
+[pdf-decorating."0.1.0"]
+url = "https://packages.typst.org/preview/pdf-decorating-0.1.0.tar.gz"
+hash = "sha256-rvNMygnv9VLd4oOAs+FYnBG539GMkK8Zu4k8h7CzfkM="
+typstDeps = []
+description = "Make your pdf more attractive like a html lady"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/hackyardo/pdf-decorating"
+
 [peace-of-posters."0.5.6"]
 url = "https://packages.typst.org/preview/peace-of-posters-0.5.6.tar.gz"
 hash = "sha256-oFZwuAptnhscrFLeJ3cjaZsIs1gbAMrxjkxKwwoMGmg="
@@ -21652,6 +23277,35 @@ license = [
 ]
 homepage = "https://github.com/Servostar/typst-percencode"
 
+[pergamon."0.7.1"]
+url = "https://packages.typst.org/preview/pergamon-0.7.1.tar.gz"
+hash = "sha256-S4jQOyDhU7W8fVWg3Z5TQZ2Ka+zgBS+6xbQOjYaUsyA="
+typstDeps = [
+    "bullseye_0_1_0",
+    "citegeist_0_2_1",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
+[pergamon."0.7.0"]
+url = "https://packages.typst.org/preview/pergamon-0.7.0.tar.gz"
+hash = "sha256-pAB1pEHZdlIj2keRql8CKlGLnEm5d5iOI3TT5WPlqdc="
+typstDeps = [
+    "citegeist_0_2_0",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
 [pergamon."0.6.0"]
 url = "https://packages.typst.org/preview/pergamon-0.6.0.tar.gz"
 hash = "sha256-WFPh+lSq44DsjVj62Jhjj/eNeE/+ClSlXzYmPvDJcIc="
@@ -21814,6 +23468,62 @@ license = [
 ]
 homepage = "https://github.com/talal/pesha"
 
+[pf2e-style."0.1.0"]
+url = "https://packages.typst.org/preview/pf2e-style-0.1.0.tar.gz"
+hash = "sha256-G7KDVIOGCpAq/of8NF1oVKXLluvKLg6knTLjatamaEE="
+typstDeps = []
+description = "Pathfinder 2.1 Edition Toolkit"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
+
+[phonokit."0.3.0"]
+url = "https://packages.typst.org/preview/phonokit-0.3.0.tar.gz"
+hash = "sha256-oi9yB7MHOP4pk3oiDxyHQvnRzK8m2VmuixtezH/nJ1c="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.2.0"]
+url = "https://packages.typst.org/preview/phonokit-0.2.0.tar.gz"
+hash = "sha256-glkgWobMWjHzU4UqEAUwSS4nK+r+4WYc+JEDXQY4Nik="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.0.1"]
+url = "https://packages.typst.org/preview/phonokit-0.0.1.tar.gz"
+hash = "sha256-rHdLbbFjITjwozpgzpqV6YgmIGy/wOVrt5Rv3pdTTHs="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Phonology toolkit: IPA transcription (tipa-style), prosodic structures, vowel/consonant charts with language inventories"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[physica."0.9.8"]
+url = "https://packages.typst.org/preview/physica-0.9.8.tar.gz"
+hash = "sha256-mPUFvFMLx+sajWWGtDXL3TDrHufYz1WF+AHfL4fZAu8="
+typstDeps = []
+description = "Math constructs for science and engineering: derivative, differential, vector field, matrix, tensor, Dirac braket, hbar, transpose, conjugate, many operators, and more"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Leedehai/typst-physics"
+
 [physica."0.9.7"]
 url = "https://packages.typst.org/preview/physica-0.9.7.tar.gz"
 hash = "sha256-YIhz9AiVFZlwsrY+xX0Xu+MQjdX+Q5Spy3AUa0ZDKmw="
@@ -22534,6 +24244,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.2.3"]
+url = "https://packages.typst.org/preview/presentate-0.2.3.tar.gz"
+hash = "sha256-8oYwwQ/4q1X35vBYDY0IwCxSWHom4gDjGcTSVf+2mw4="
+typstDeps = []
+description = "A package to create slides with ease"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [presentate."0.2.2"]
 url = "https://packages.typst.org/preview/presentate-0.2.2.tar.gz"
 hash = "sha256-chpQGr7FYj0C12EHZiq0bLQKyevWI4eWtvG2Z7TKMBk="
@@ -22669,6 +24389,32 @@ license = [
 ]
 homepage = "https://github.com/Jac-Zac/project-isi-zac.git"
 
+[prometeu-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/prometeu-thesis-1.0.0.tar.gz"
+hash = "sha256-BYP/zUu+22PBu7RD7pOE2zJJyX5GKCkjd1IwjVwStkk="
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
+[prometeu-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/prometeu-thesis-0.2.0.tar.gz"
+hash = "sha256-eVATPUT+2u4yBe1RYQGNXY/3/nvh6BzOno0JHZuK9eg="
+typstDeps = [
+    "glossarium_0_5_9",
+    "in-dexter_0_7_2",
+]
+description = "Thesis template for University of Minho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chicoferreira/prometeu-thesis"
+
 [prometeu-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/prometeu-thesis-0.1.0.tar.gz"
 hash = "sha256-6vE+weAieHaj2yLC+HgLeYipkccapzAqd7La9TFPEuc="
@@ -23205,6 +24951,26 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-quick-maths"
 
+[quick-minutes."1.2.4"]
+url = "https://packages.typst.org/preview/quick-minutes-1.2.4.tar.gz"
+hash = "sha256-KW6jq9N7KFY3rXXuhHgvuiqMXdwdiK/+ey9NUZ358Mg="
+typstDeps = []
+description = "A typst template for the keeping of minutes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lypsilonx/quick-minutes"
+
+[quick-minutes."1.2.3"]
+url = "https://packages.typst.org/preview/quick-minutes-1.2.3.tar.gz"
+hash = "sha256-RBCFIWOIXcZDpRKlz56On9FBMlV4/zKO8ItrVHkmd4Q="
+typstDeps = []
+description = "A typst template for the keeping of minutes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lypsilonx/quick-minutes"
+
 [quick-minutes."1.2.2"]
 url = "https://packages.typst.org/preview/quick-minutes-1.2.2.tar.gz"
 hash = "sha256-NsOuTyN+KzMAP3D++vSe1ZmCGhx9fY2mFpYjLYs4Hd8="
@@ -23457,6 +25223,16 @@ license = [
 ]
 homepage = "https://github.com/yusancky/railynx"
 
+[ratchet."0.0.1"]
+url = "https://packages.typst.org/preview/ratchet-0.0.1.tar.gz"
+hash = "sha256-c94QjS+FsGIFDtoBX1ov08S6uKj03W6YbxkzpMSAgBA="
+typstDeps = []
+description = "`ratchet` is a typst package for improved figure/table/equation/math.equation/custom-kind numbering and counters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/An-314/ratchet"
+
 [ready-acm-dtu-ux."0.1.0"]
 url = "https://packages.typst.org/preview/ready-acm-dtu-ux-0.1.0.tar.gz"
 hash = "sha256-iBPQniPBZ3CAbBU8z8atUeLkTWuMyeYh68Fz7L6InT4="
@@ -24040,6 +25816,19 @@ license = [
 ]
 homepage = "https://github.com/typst-community/rowmantic"
 
+[rubber-article."0.5.1"]
+url = "https://packages.typst.org/preview/rubber-article-0.5.1.tar.gz"
+hash = "sha256-I6ei1kbeh637Gpmx5WNr0Arfo1CShkGKjZg+fFyNbew="
+typstDeps = [
+    "hydra_0_6_2",
+    "pillar_0_3_3",
+]
+description = "A simple template recreating the look of the classic LaTeX article"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/npikall/rubber-article.git"
+
 [rubber-article."0.5.0"]
 url = "https://packages.typst.org/preview/rubber-article-0.5.0.tar.gz"
 hash = "sha256-5IhFTrk1r9FXTA9IpvWejnxKpJlN3svKrDH2XD+9o30="
@@ -24921,6 +26710,26 @@ license = [
 ]
 homepage = "https://github.com/wznmickey/typst-self-example"
 
+[sertyp."0.1.1"]
+url = "https://packages.typst.org/preview/sertyp-0.1.1.tar.gz"
+hash = "sha256-M+O9ZM8CeV1V/nW5+ojC6iTLQE/PmiQNi1+M6bteKuU="
+typstDeps = []
+description = "Serialization and deserialization of most typst types into sertyp CBOR format: This includes markdown, math, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/sertyp"
+
+[sertyp."0.1.0"]
+url = "https://packages.typst.org/preview/sertyp-0.1.0.tar.gz"
+hash = "sha256-vtkYaCz2zXlGK/zLa8gznQSt44u/f2GL2CWPbvZr9wc="
+typstDeps = []
+description = "Serialization and deserialization of most types. Markdown, math, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/sertyp"
+
 [shadowed."0.2.0"]
 url = "https://packages.typst.org/preview/shadowed-0.2.0.tar.gz"
 hash = "sha256-TDZsj+sK5aIaX7luRUdtyH0YxTWzrFRyrIvUlOk+MfI="
@@ -25369,6 +27178,30 @@ license = [
     "MIT",
 ]
 
+[shuimu-touying."0.2.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.2.0.tar.gz"
+hash = "sha256-aMHUz3oFB9OXBTlYd/OoYYUR40TtFJkaw2w3FxurGGA="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "A clean, Beamer-style presentation template for Tsinghua University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
+[shuimu-touying."0.1.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.1.0.tar.gz"
+hash = "sha256-snl0qhdMCBS2WMovT0fYlPUCMo62ZZF+yRyU0AqrjNc="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "A clean, Beamer-style presentation template for Tsinghua University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
 [shuosc-shu-bachelor-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-1.0.0.tar.gz"
 hash = "sha256-Vnbv/eJJrANE6A6phhaCqsn1uNN5hfrfJ/6mKvKWlB0="
@@ -25827,6 +27660,18 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/simple-handout-template"
 
+[simple-hust-report."0.1.0"]
+url = "https://packages.typst.org/preview/simple-hust-report-0.1.0.tar.gz"
+hash = "sha256-fxR79qbbGhXHqU3rgQacq/EY8Sc5X+HEcFND5qjUqmQ="
+typstDeps = [
+    "lovelace_0_3_0",
+]
+description = "A experiment/project report template for HUST students(and also suitable for other schools"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kkkkkkeng/hust-report-template-typst"
+
 [simple-inria-touying-theme."0.1.1"]
 url = "https://packages.typst.org/preview/simple-inria-touying-theme-0.1.1.tar.gz"
 hash = "sha256-hil8KBmo7ubWj6fku+JFjRbOy0uZfOye8LYFUb5GJ1Y="
@@ -25900,6 +27745,30 @@ license = [
 ]
 homepage = "https://github.com/torsteinnh/simple-ntnu-report"
 
+[simple-plot."0.2.0"]
+url = "https://packages.typst.org/preview/simple-plot-0.2.0.tar.gz"
+hash = "sha256-PDvV9x26J0MhkiuMSaWrs0j8MiFy31EXeYqFsv9DGOw="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Simple, pgfplots-like function plotting for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/nathan-ed/typst-package-simple-plot"
+
+[simple-plot."0.1.0"]
+url = "https://packages.typst.org/preview/simple-plot-0.1.0.tar.gz"
+hash = "sha256-2wr9bMC8vXkHsdDBFIebaXmJmSFGMbgv92GII7J3aHs="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Simple, pgfplots-like function plotting for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/simple-plot"
+
 [simple-preavis."0.1.0"]
 url = "https://packages.typst.org/preview/simple-preavis-0.1.0.tar.gz"
 hash = "sha256-x5dtbcF3MGGGkGjAYSLHphn7XcrCnmRsf1g27aAq3vI="
@@ -25910,6 +27779,40 @@ license = [
 ]
 homepage = "https://github.com/mathias-aparicio/simple-preavis"
 
+[simple-receipt-printer."2.0.0"]
+url = "https://packages.typst.org/preview/simple-receipt-printer-2.0.0.tar.gz"
+hash = "sha256-ElE8U5as0ROWVAtonpnolmvH9sCDlyyeCRnL2VJrgDU="
+typstDeps = []
+description = "Print to a thermal receipt printer"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/allgoewer/typst-packages"
+
+[simple-receipt-printer."1.0.0"]
+url = "https://packages.typst.org/preview/simple-receipt-printer-1.0.0.tar.gz"
+hash = "sha256-IxCRxoi8hifg7FuBmvy6yKAjQghSteMcgoJ9U3zx3Zc="
+typstDeps = []
+description = "Print to a thermal receipt printer"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/allgoewer/typst-packages"
+
+[simple-research-poster."0.1.0"]
+url = "https://packages.typst.org/preview/simple-research-poster-0.1.0.tar.gz"
+hash = "sha256-qunQ04+3cEIqMUCrxKyhraJOORUet6zilfoqdCA1J8c="
+typstDeps = [
+    "cetz_0_4_2",
+    "mannot_0_3_0",
+    "valkyrie_0_2_2",
+]
+description = "Simple research poster"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/aneziac/simple-research-poster"
+
 [simple-technical-resume."0.1.1"]
 url = "https://packages.typst.org/preview/simple-technical-resume-0.1.1.tar.gz"
 hash = "sha256-/P72crwL3pqiHqKCCuZy/lzvv86CYams967bTppcCrE="
@@ -25982,6 +27885,19 @@ license = [
 ]
 homepage = "https://github.com/biipo/typst-unive-template"
 
+[simple-xd-resume."0.1.0"]
+url = "https://packages.typst.org/preview/simple-xd-resume-0.1.0.tar.gz"
+hash = "sha256-fUl4ufNkjPvoqYzy9NjVd4CU8HMcqpxAPUMXCISuo6o="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+]
+description = "A simple resume"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HinnyTsang/simple-xd-resume"
+
 [simplebnf."0.1.1"]
 url = "https://packages.typst.org/preview/simplebnf-0.1.1.tar.gz"
 hash = "sha256-dGCrPJW/E4rRKwO8Q+M0g1+zuC5N58Y5nrp1l4Q/9W8="
@@ -26056,6 +27972,16 @@ license = [
 ]
 homepage = "https://github.com/UtkarshVerma/sleek-university-assignment"
 
+[slipst."0.1.0"]
+url = "https://packages.typst.org/preview/slipst-0.1.0.tar.gz"
+hash = "sha256-VP0qelJQk7mQ38Y2ioLkJBxvolX2Q+onKn2tZdOTJus="
+typstDeps = []
+description = "A new paradigm for presentations, inspired by slipshow"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Wybxc/slipst"
+
 [slydst."0.1.5"]
 url = "https://packages.typst.org/preview/slydst-0.1.5.tar.gz"
 hash = "sha256-koBCXklTJgihnbiIquI0/Gy4qK2oOFHT/bA8vMNnLj0="
@@ -26198,6 +28124,26 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[solo-lu-df."1.0.0"]
+url = "https://packages.typst.org/preview/solo-lu-df-1.0.0.tar.gz"
+hash = "sha256-s/lBjW9HzcxfsJoylHxdX+LECUrvQDkjGVBdRDd3S4k="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
+[solo-lu-df."0.1.4"]
+url = "https://packages.typst.org/preview/solo-lu-df-0.1.4.tar.gz"
+hash = "sha256-M5sp53jND4CCCM6R2HBH+L0H4kGXXu9GPGTxx+odVGo="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
 [solo-lu-df."0.1.3"]
 url = "https://packages.typst.org/preview/solo-lu-df-0.1.3.tar.gz"
 hash = "sha256-kkILSt3dLXJd3/HXjPX0fLyI5JQGPZ3k05Tog4Mt3w8="
@@ -26337,6 +28283,18 @@ license = [
 ]
 homepage = "https://github.com/zhinenggongziliaoku/songting-book"
 
+[sos-ugent-style."0.3.0"]
+url = "https://packages.typst.org/preview/sos-ugent-style-0.3.0.tar.gz"
+hash = "sha256-0qMFlaPbt4GiBYJQj4NmUae6FZMKTnlk3tPkp89SN4c="
+typstDeps = [
+    "drafting_0_2_2",
+]
+description = "Write documents, presentations and dissertations in the same, uniform UGent style. Unofficial template"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://codeberg.org/th1j5/typst-sos-ugent-style"
+
 [sos-ugent-style."0.2.0"]
 url = "https://packages.typst.org/preview/sos-ugent-style-0.2.0.tar.gz"
 hash = "sha256-NgcPW5AsXOFMaALkcrMATJeXK3JZQK4HrwPb/0NbsPg="
@@ -26987,6 +28945,18 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/subpar"
 
+[suiji."0.5.1"]
+url = "https://packages.typst.org/preview/suiji-0.5.1.tar.gz"
+hash = "sha256-HLyLEXodi2r/Ac/kz1jrqXL9+rOO2sbkMOXsJtSsQcA="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A high efficient random number generator in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/liuguangxi/suiji"
+
 [suiji."0.5.0"]
 url = "https://packages.typst.org/preview/suiji-0.5.0.tar.gz"
 hash = "sha256-2V03DiXni+W2mz6w+FX2nW3XXiIOo14NR4gXMwshDeI="
@@ -27406,6 +29376,38 @@ license = [
 ]
 homepage = "https://github.com/DannySeidel/typst-dhbw-template"
 
+[supercharged-hm."0.1.2"]
+url = "https://packages.typst.org/preview/supercharged-hm-0.1.2.tar.gz"
+hash = "sha256-qt2HDUDZKTMJMjVViFQOAqPRdPjB/AL8WL6duhFdaNA="
+typstDeps = [
+    "codelst_2_0_2",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_2",
+    "linguify_0_5_0",
+]
+description = "Unofficial Template for Munich University of Applied Science (HM"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/FelixSchladt/supercharged-hm"
+
+[supercharged-hm."0.1.1"]
+url = "https://packages.typst.org/preview/supercharged-hm-0.1.1.tar.gz"
+hash = "sha256-PuQQZPkQ2v1dsgNaRkBLNnF8O1r5J3oaxwS+OCw4e90="
+typstDeps = [
+    "codelst_2_0_2",
+    "drafting_0_2_2",
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+    "linguify_0_5_0",
+]
+description = "Unofficial Template for Munich University of Applied Science (HM"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/FelixSchladt/supercharged-hm"
+
 [supercharged-hm."0.1.0"]
 url = "https://packages.typst.org/preview/supercharged-hm-0.1.0.tar.gz"
 hash = "sha256-0LzAEIEnBH0uTIrtGsAz8OYT6e5qWZTtZysvsy8qC/4="
@@ -27910,6 +29912,16 @@ license = [
     "MIT-0",
 ]
 
+[taskize."0.2.0"]
+url = "https://packages.typst.org/preview/taskize-0.2.0.tar.gz"
+hash = "sha256-JJd8OtbN7bqXifOrKw3XeuIgpBSc156eXvtqU/baA7U="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/nathan-ed/typst-package-taskize"
+
 [tasteful-pairings."0.1.0"]
 url = "https://packages.typst.org/preview/tasteful-pairings-0.1.0.tar.gz"
 hash = "sha256-j68y3BmvDWBFKt5XdOHJxu3lAR5XX5PD0Tw6JXIdXSk="
@@ -27974,6 +29986,19 @@ license = [
 ]
 homepage = "https://github.com/maxcrees/tbl.typ"
 
+[tblr."0.4.3"]
+url = "https://packages.typst.org/preview/tblr-0.4.3.tar.gz"
+hash = "sha256-2UMyCmWYoKSSwoa3wqZqs7tpFE3/of7VR78MZ6gI1Vs="
+typstDeps = [
+    "rowmantic_0_4_0",
+    "zero_0_3_0",
+]
+description = "Table generation and alignment helpers inspired by LaTeX's Tabularray package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tshort/tblr"
+
 [tblr."0.4.2"]
 url = "https://packages.typst.org/preview/tblr-0.4.2.tar.gz"
 hash = "sha256-izComxcQ7DMpDse6Zc1weGasGzrCp0SLeDBrv9IH3ck="
@@ -28073,6 +30098,54 @@ license = [
 ]
 homepage = "https://github.com/tshort/tblr"
 
+[tcdm."0.0.2"]
+url = "https://packages.typst.org/preview/tcdm-0.0.2.tar.gz"
+hash = "sha256-1OtK0wkrd6sUAR4jXrAqzoWxmOUb/mAxVeDV4Qpsqww="
+typstDeps = [
+    "cmarker_0_1_8",
+]
+description = "HTML generator for best-of lists, especially Best of Typst (TCDM"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/YDX-2147483647/best-of-typst"
+
+[tcdm."0.0.1"]
+url = "https://packages.typst.org/preview/tcdm-0.0.1.tar.gz"
+hash = "sha256-aK4W8dsLQmVeSIq1a8MyQ3IYfu0yjnsZaAuFgMwxbOc="
+typstDeps = [
+    "cmarker_0_1_8",
+]
+description = "HTML generator for best-of lists, especially Best of Typst (TCDM"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/YDX-2147483647/best-of-typst"
+
+[tdtr."0.5.0"]
+url = "https://packages.typst.org/preview/tdtr-0.5.0.tar.gz"
+hash = "sha256-AB7AIjOJmyos+8uN8XpmJWoOHglMZ+3ThpGgVqyrla0="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.4.4"]
+url = "https://packages.typst.org/preview/tdtr-0.4.4.tar.gz"
+hash = "sha256-pqXrQPABJZlmD4cpFsPmQvGsOlB4sIphcLTSmZv6MRA="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [tdtr."0.4.3"]
 url = "https://packages.typst.org/preview/tdtr-0.4.3.tar.gz"
 hash = "sha256-oKinakXOXKrgwiHetw9vk2qwyXK1n9uVFjW0G9HJ3gU="
@@ -28436,6 +30509,16 @@ license = [
 ]
 homepage = "https://github.com/Danila-Bain/typst-theorems"
 
+[theoretic."0.3.0"]
+url = "https://packages.typst.org/preview/theoretic-0.3.0.tar.gz"
+hash = "sha256-YF2LFOZlEPkSS1zVgy6ngPNCz6eCeRmcQveyY8sTv/w="
+typstDeps = []
+description = "Opinionated tool to typeset theorems, lemmas and such"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-theoretic"
+
 [theoretic."0.2.0"]
 url = "https://packages.typst.org/preview/theoretic-0.2.0.tar.gz"
 hash = "sha256-MYLu49+gFBfkSnmTqc7Nh9qsjstJMBB2BFDaQdQLddI="
@@ -28551,6 +30634,22 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/typst-theorion"
 
+[thesist."1.1.0"]
+url = "https://packages.typst.org/preview/thesist-1.1.0.tar.gz"
+hash = "sha256-axYyGm3H3KRVU+Htyvq8OBmWzbiazkPN/32MThP33Ts="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_9",
+    "lovelace_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A Master's thesis template for Instituto Superior Técnico (IST"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/tfachada/thesist"
+
 [thesist."1.0.2"]
 url = "https://packages.typst.org/preview/thesist-1.0.2.tar.gz"
 hash = "sha256-VSY1Syhq3D7pBdzE9YDX4+P5UpM5CzG/39ad/PwpCZM="
@@ -28802,6 +30901,40 @@ license = [
     "MIT",
 ]
 
+[tieflang."0.1.0"]
+url = "https://packages.typst.org/preview/tieflang-0.1.0.tar.gz"
+hash = "sha256-qmCGdi8Lq5aR6tfQgU+Y/v55vtvpSzJHW7VHLzxFMnw="
+typstDeps = []
+description = "Translation Library for Tief* Templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefLang"
+
+[tiefletter."0.2.1"]
+url = "https://packages.typst.org/preview/tiefletter-0.2.1.tar.gz"
+hash = "sha256-72g9jG6FnK8zqCupPnUwpu6JW488UoI1+NFCCZvNqVc="
+typstDeps = [
+    "tiaoma_0_3_0",
+    "tieflang_0_1_0",
+]
+description = "Invoice and offer template for Austrian freelancers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefLetter"
+
+[tiefletter."0.2.0"]
+url = "https://packages.typst.org/preview/tiefletter-0.2.0.tar.gz"
+hash = "sha256-GGFIqx58egDa6V3MdEuiGfxyGkINknvbHj49YJgXrKM="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "Invoice and offer template for Austrian freelancers"
+license = [
+    "MIT",
+]
+
 [tiefletter."0.1.3"]
 url = "https://packages.typst.org/preview/tiefletter-0.1.3.tar.gz"
 hash = "sha256-BZER3U5LIYvGdlk63Gi0Pylx2xhs9cTK29YXjm7HJ2Y="
@@ -28846,6 +30979,16 @@ license = [
     "MIT",
 ]
 
+[tieflied."0.2.1"]
+url = "https://packages.typst.org/preview/tieflied-0.2.1.tar.gz"
+hash = "sha256-sJq0pREPKgsqvKbtG5r9oQNIGzcIK1+7XMFn4aig9w4="
+typstDeps = []
+description = "Song book template (Liederbuch"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tiefseetauchner/TiefLied"
+
 [tieflied."0.2.0"]
 url = "https://packages.typst.org/preview/tieflied-0.2.0.tar.gz"
 hash = "sha256-u7FwEuClg+OW82StKG0Q4JM2IY9L/JrGuPR71mPJquU="
@@ -29194,6 +31337,26 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/tntt"
 
+[to-stuff."0.5.1"]
+url = "https://packages.typst.org/preview/to-stuff-0.5.1.tar.gz"
+hash = "sha256-jNHU43QRp/1022m739eAOH16+OVNetH0HLLE/Kr1VS4="
+typstDeps = []
+description = "Safely parse string values into native data types: lengths, alignments, colors and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[to-stuff."0.5.0"]
+url = "https://packages.typst.org/preview/to-stuff-0.5.0.tar.gz"
+hash = "sha256-FYi1ecBWO2upNJEcPCK2hyuPPh5sAzxTgytl966zJD4="
+typstDeps = []
+description = "Safely parse string values into native data types: lengths, alignments, colors and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
 [to-stuff."0.4.0"]
 url = "https://packages.typst.org/preview/to-stuff-0.4.0.tar.gz"
 hash = "sha256-yrkGyOyoxR+Ii5WcIXsnclp3v39vtIxd6n0JPFo4C6I="
@@ -29254,6 +31417,18 @@ license = [
 ]
 homepage = "https://codeberg.org/boondoc/typst-to-stuff"
 
+[toffee-tufte."0.1.1"]
+url = "https://packages.typst.org/preview/toffee-tufte-0.1.1.tar.gz"
+hash = "sha256-7H8FB3BqI7MlGsGCr6XewSgzxv380Tkx+eLP2aKll/E="
+typstDeps = [
+    "drafting_0_2_2",
+]
+description = "An opinionated Tufte-inspired template for scientific reports"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/jianweicheong/toffee-tufte"
+
 [toffee-tufte."0.1.0"]
 url = "https://packages.typst.org/preview/toffee-tufte-0.1.0.tar.gz"
 hash = "sha256-WdZ/O39zj4niuZy8iyZNJEYsdGOayH/IInythJqyBZ0="
@@ -29904,6 +32079,32 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_USTC_CS"
 
+[touying-quarto-clean."0.1.4"]
+url = "https://packages.typst.org/preview/touying-quarto-clean-0.1.4.tar.gz"
+hash = "sha256-MF+G2z22j/7NEmXfovnGhYi8UjmMMUGfc9nxDS2D78Y="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "touying_0_6_1",
+]
+description = "A Clean Slide Theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
+
+[touying-quarto-clean."0.1.3"]
+url = "https://packages.typst.org/preview/touying-quarto-clean-0.1.3.tar.gz"
+hash = "sha256-tG3A3LdaPVfLbL1A5QCuUKyD1ylcCXRMQpquZ7C7zPU="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "touying_0_6_1",
+]
+description = "A Clean Slide Theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
+
 [touying-quarto-clean."0.1.2"]
 url = "https://packages.typst.org/preview/touying-quarto-clean-0.1.2.tar.gz"
 hash = "sha256-VjH0PkaGedpLOnrCo9Qofv3hE2bEXrTNliSpztMkibI="
@@ -29943,6 +32144,21 @@ license = [
 ]
 homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
 
+[touying-quick."0.4.0"]
+url = "https://packages.typst.org/preview/touying-quick-0.4.0.tar.gz"
+hash = "sha256-2u2pqM5aITpqsv/QkTzp8CRrMw2XtZ93+cY5Z9TYYrA="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "theorion_0_4_1",
+    "touying_0_6_1",
+]
+description = "A quick-start template based on touying for academic reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/touying-quick.git"
+
 [touying-quick."0.3.0"]
 url = "https://packages.typst.org/preview/touying-quick-0.3.0.tar.gz"
 hash = "sha256-QT0PZ1bnWJEGczwxTVFEeZGJWZM6IMUMeDK0/9T5Fa0="
@@ -30012,6 +32228,21 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/touying-quick.git"
 
+[touying-simpl-cau."0.2.1"]
+url = "https://packages.typst.org/preview/touying-simpl-cau-0.2.1.tar.gz"
+hash = "sha256-rbdyZyCytIVQVEpqo+OGT9+qlsJqBrkgleV3NKd/P78="
+typstDeps = [
+    "cetz_0_4_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "touying_0_6_1",
+]
+description = "Touying Slide Theme for China Agricultural University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maxchang3/touying-simpl-cau"
+
 [touying-simpl-cau."0.2.0"]
 url = "https://packages.typst.org/preview/touying-simpl-cau-0.2.0.tar.gz"
 hash = "sha256-ZNqxrRPAa27RzF5Ib6u9PRAizftPqH2o8ar+NZ6yWAQ="
@@ -30043,6 +32274,21 @@ license = [
 ]
 homepage = "https://github.com/maxchang3/touying-simpl-cau"
 
+[touying-simpl-ecnu."0.0.1"]
+url = "https://packages.typst.org/preview/touying-simpl-ecnu-0.0.1.tar.gz"
+hash = "sha256-gO5LN0Rb0EYH7OCQdd7N6wjEUNoFbS377aITKzLSwSw="
+typstDeps = [
+    "cetz_0_4_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "touying_0_6_1",
+]
+description = "Touying Slide Theme for East China Normal University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ccyoung3/touying-simpl-ecnu"
+
 [touying-simpl-hkustgz."0.1.2"]
 url = "https://packages.typst.org/preview/touying-simpl-hkustgz-0.1.2.tar.gz"
 hash = "sha256-KAfxpNi8hLwlscFZvc2yFSdeagvmNFquuQHxit3NWwk="
@@ -30085,6 +32331,18 @@ license = [
 ]
 homepage = "https://github.com/exAClior/touying-simpl-hkustgz"
 
+[touying-simpl-neu."0.1.0"]
+url = "https://packages.typst.org/preview/touying-simpl-neu-0.1.0.tar.gz"
+hash = "sha256-zfLLa+spF6wRKevASv+iGe5Hi1IQgbSZv64AxXZ/e5M="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "东北大学 Touying 幻灯片主题 (Touying Slide Theme for NEU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/touying-simpl-neu"
+
 [touying-simpl-sjtu."0.1.0"]
 url = "https://packages.typst.org/preview/touying-simpl-sjtu-0.1.0.tar.gz"
 hash = "sha256-cMHpV1gcDaxYeNXuvNmuMSCDKTbNMwPNPCdNxAsLC9A="
@@ -30097,6 +32355,19 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/touying-sjtu"
 
+[touying-simpl-swufe."0.2.0"]
+url = "https://packages.typst.org/preview/touying-simpl-swufe-0.2.0.tar.gz"
+hash = "sha256-DRW8AZWUv1g/pubpJyFIkDc0kwhxKxjDJl/4ND8WE3o="
+typstDeps = [
+    "shadowed_0_2_0",
+    "touying_0_6_1",
+]
+description = "Touying slide theme for SWUFE (Southwestern University of Finance and Economics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leichaol/touying-simpl-swufe"
+
 [touying-simpl-swufe."0.1.0"]
 url = "https://packages.typst.org/preview/touying-simpl-swufe-0.1.0.tar.gz"
 hash = "sha256-wu901p+f0WaIK+7X2Xh+m3EUDCWKfbwahnlxGnpl0vE="
@@ -30254,6 +32525,20 @@ license = [
 ]
 homepage = "https://github.com/ToyHugs/toy-cv"
 
+[tracl."0.8.0"]
+url = "https://packages.typst.org/preview/tracl-0.8.0.tar.gz"
+hash = "sha256-SnuYI2fci9zmMtbk4wp48011HITmF6oy3S0bBBj2bLw="
+typstDeps = [
+    "bullseye_0_1_0",
+    "oxifmt_1_0_0",
+    "pergamon_0_7_0",
+]
+description = "Template for papers at *ACL conferences"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/coli-saar/tracl"
+
 [tracl."0.7.1"]
 url = "https://packages.typst.org/preview/tracl-0.7.1.tar.gz"
 hash = "sha256-yX2gBm6Sbv9wEqmEOcJEcy09TPC2yPqkcm6EK9vxlkM="
@@ -30472,6 +32757,16 @@ license = [
 ]
 homepage = "https://github.com/ThumusLive/truthfy"
 
+[ttq-classic-resume."0.1.0"]
+url = "https://packages.typst.org/preview/ttq-classic-resume-0.1.0.tar.gz"
+hash = "sha256-Ogyhrw0dxVC1Fq+t59IbDK00U8GyTdR32/+nn2bsO+g="
+typstDeps = []
+description = "A clean and modern resume"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nibsbin/ttq-classic-resume"
+
 [ttt-exam."0.1.2"]
 url = "https://packages.typst.org/preview/ttt-exam-0.1.2.tar.gz"
 hash = "sha256-pd9Ckp8poHRmHc0UMUEW43c3prI/QWCSYLMjSI02DiY="
@@ -30804,6 +33099,26 @@ license = [
 ]
 homepage = "https://github.com/vuw-scps/tuhi-programme-vuw"
 
+[tum-tastic-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/tum-tastic-thesis-0.1.1.tar.gz"
+hash = "sha256-LGNFoZbegDfa8vOHZtt8le89jyK4NizQ8UUVHEzX+UU="
+typstDeps = []
+description = "Thesis and Dissertation for the TU Munich"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/santiagonar1/tum-tastic-thesis"
+
+[tum-tastic-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/tum-tastic-thesis-0.1.0.tar.gz"
+hash = "sha256-MJ/lojjAgRgixSvTFb3+AkT6teHkwJZK8WYxPdus4Vw="
+typstDeps = []
+description = "Thesis and Dissertation for the TU Munich"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/santiagonar1/tum-tastic-thesis"
+
 [tutor."0.8.0"]
 url = "https://packages.typst.org/preview/tutor-0.8.0.tar.gz"
 hash = "sha256-M/t2Z/i2mYdeLX/K9LUBbf8DUg4KcjsE6PS1wWEHGDo="
@@ -30865,6 +33180,18 @@ license = [
 ]
 homepage = "https://github.com/QuantumRange/twig"
 
+[twilight-book."0.1.6"]
+url = "https://packages.typst.org/preview/twilight-book-0.1.6.tar.gz"
+hash = "sha256-40l9GWIXZaVpb/HNUc6Qlct4p6pm/oZDE7A+cxnkQ4Q="
+typstDeps = [
+    "one-liner_0_2_0",
+]
+description = "Provide a numerous light and dark themes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CrossDark/TwilightBook/"
+
 [twilight-book."0.1.4"]
 url = "https://packages.typst.org/preview/twilight-book-0.1.4.tar.gz"
 hash = "sha256-aoRPg5Rw3qT5LCQ6+YS9jr0mZRKXAkx8tVfk3vigavc="
@@ -30877,6 +33204,15 @@ license = [
 ]
 homepage = "https://github.com/CrossDark/TwilightBook/"
 
+[tyipa."0.1.1"]
+url = "https://packages.typst.org/preview/tyipa-0.1.1.tar.gz"
+hash = "sha256-ctHkuW5ydIZdmt33t3NRSIyhZRuhampw8bz0DFvdDyU="
+typstDeps = []
+description = "Write phonetic transcriptions using the IPA"
+license = [
+    "MIT",
+]
+
 [tyipa."0.1.0"]
 url = "https://packages.typst.org/preview/tyipa-0.1.0.tar.gz"
 hash = "sha256-DYIL0JnmjvxNTFj5XFHYuWPrbcbp+R8vSSE6cx4gVtw="
@@ -31182,6 +33518,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-iso-7010"
 
+[typslides."1.3.2"]
+url = "https://packages.typst.org/preview/typslides-1.3.2.tar.gz"
+hash = "sha256-fYS5iHfwuxhyPopdCcwTa/XNA62Ll1us0ga8nO1YpEY="
+typstDeps = []
+description = "Minimalistic Typst slides"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/manjavacas/typslides"
+
 [typslides."1.3.0"]
 url = "https://packages.typst.org/preview/typslides-1.3.0.tar.gz"
 hash = "sha256-qDds+7SK+1/s2HtetqOAaZM864ZuDbpGz0FF/J8PXA8="
@@ -31272,6 +33618,16 @@ license = [
 ]
 homepage = "https://github.com/manjavacas/typslides"
 
+[typsy."0.2.2"]
+url = "https://packages.typst.org/preview/typsy-0.2.2.tar.gz"
+hash = "sha256-tv+DWBqgSU6VfZPnO7GPg02bZLTG/QIr9cMxMLUUiL8="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
 [typsy."0.2.1"]
 url = "https://packages.typst.org/preview/typsy-0.2.1.tar.gz"
 hash = "sha256-hume4ASj1gi4ceDD8zcbmdnEoFTc1GUkcCKA03J0Yts="
@@ -31302,6 +33658,36 @@ license = [
 ]
 homepage = "https://github.com/patrick-kidger/typsy"
 
+[typwire."0.1.0"]
+url = "https://packages.typst.org/preview/typwire-0.1.0.tar.gz"
+hash = "sha256-Vcr+z7f6qMCL+IrbtSSRtNVtii/BaMkF93Eo9YskUGg="
+typstDeps = []
+description = "Extended CBOR encoder for the Typst plugin system"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/T1mVo/typwire"
+
+[typxidian."1.0.0"]
+url = "https://packages.typst.org/preview/typxidian-1.0.0.tar.gz"
+hash = "sha256-dU1XaQOq37Dz6fXVBMUvgt/IsaUhu7+yPHjKD5aE4zM="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "decasify_0_11_2",
+    "fontawesome_0_6_0",
+    "plotsy-3d_0_2_1",
+    "subpar_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "Modern note-taking, thesis and academic reports inspried by Obsidian and 'Alice in a Differentiable Wonderland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/angelonazzaro/typxidian"
+
 [typxidian."0.1.3"]
 url = "https://packages.typst.org/preview/typxidian-0.1.3.tar.gz"
 hash = "sha256-3CfbtU0vMdN2zV50y6UdtF4XVGklmXirdw1gqDIcDA0="
@@ -31490,6 +33876,17 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[unichar."0.3.2"]
+url = "https://packages.typst.org/preview/unichar-0.3.2.tar.gz"
+hash = "sha256-YzL7rS0YtuMSMntb+akWpEqaLlP3zWZtKmnGyfhjaT4="
+typstDeps = []
+description = "A partial port of the Unicode Character Database"
+license = [
+    "MIT",
+    "Unicode-3.0",
+]
+homepage = "https://github.com/MDLC01/unichar"
+
 [unichar."0.3.1"]
 url = "https://packages.typst.org/preview/unichar-0.3.1.tar.gz"
 hash = "sha256-34g4nQlpWFmYnHFzEGS4sDjrYPS50Z+2xisnkn+Sz18="
@@ -32026,6 +34423,30 @@ license = [
 ]
 homepage = "https://github.com/cseas002/kth-thesis-proposal"
 
+[unofficial-sdu-lab-report."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-sdu-lab-report-0.1.1.tar.gz"
+hash = "sha256-LOrmkPtvnH7dX3cozigXxdMc4KRRaaJ4lpp+Ad5n6Hw="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "A unofficial SDU common lab report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Arshtyi/SDU-Lab-Report"
+
+[unofficial-sdu-lab-report."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-sdu-lab-report-0.1.0.tar.gz"
+hash = "sha256-QuNGcuAPX1e/OKRzijIfX3L2iPyQbboFTQzdKBWOg1Y="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "A unofficial SDU common lab report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Arshtyi/SDU-Lab-Report"
+
 [unofficial-sdu-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/unofficial-sdu-thesis-1.0.0.tar.gz"
 hash = "sha256-RnBRBBqyjwEmjw+I7s8ld1fxRxRuwcx/biTDFXZzoJM="
@@ -32157,6 +34578,20 @@ license = [
 ]
 homepage = "https://github.com/Pipcount/template-polytech-ulb"
 
+[unofficial-uninsubria-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-uninsubria-thesis-0.1.0.tar.gz"
+hash = "sha256-EQnxKy6l7YE/IeOZC6j1RMJuSMSiqwfHOqCBnZ0YSi4="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+]
+description = "A Typst Template for Universita degli studi dell'Insubria"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sboogway/uninsubria-thesis"
+
 [unofficial-uo-dissertation-2024."1.0.0"]
 url = "https://packages.typst.org/preview/unofficial-uo-dissertation-2024-1.0.0.tar.gz"
 hash = "sha256-vh3sZ/psWsCIezc2xJNqzfMintLjXKzM3nIqh7nmmxo="
@@ -32330,6 +34765,16 @@ license = [
 ]
 homepage = "https://github.com/bpkleer/typst-academicons"
 
+[use-tabler-icons."0.17.0"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.17.0.tar.gz"
+hash = "sha256-/svB2BQa58F9k5KahZzx98eo5hHI1YHTZhIDhw+/SCE="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
 [use-tabler-icons."0.15.0"]
 url = "https://packages.typst.org/preview/use-tabler-icons-0.15.0.tar.gz"
 hash = "sha256-NsBCnHiP99sxUp3jufF+QyhMeYxHwXsPzPXCmnntIg0="
@@ -32630,6 +35075,16 @@ license = [
 ]
 homepage = "https://github.com/sardorml/vantage-typst"
 
+[varioref."0.1.0"]
+url = "https://packages.typst.org/preview/varioref-0.1.0.tar.gz"
+hash = "sha256-1hJd/OIW423PhW4Mo6c7DhY/uxClUycMipiX3dIwojQ="
+typstDeps = []
+description = "Cross-references that include page number when needed"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://git.ortolo.eu/typst-varioref.git/"
+
 [vartable."0.2.3"]
 url = "https://packages.typst.org/preview/vartable-0.2.3.tar.gz"
 hash = "sha256-ywR3RoomMM2YTwZsQOLetX1g5VzZGdlj+27pBV+wTpo="
@@ -32756,6 +35211,18 @@ license = [
 ]
 homepage = "https://github.com/elegaanz/vercanard"
 
+[versatile-apa."7.2.0"]
+url = "https://packages.typst.org/preview/versatile-apa-7.2.0.tar.gz"
+hash = "sha256-YNdflRvOBaILdstRuUHHpATeVrIkcUdHqxyI+CD9OtE="
+typstDeps = [
+    "orchid_0_1_0",
+]
+description = "Comprehensive APA 7th Edition Style Template for Typst, suitable for both student and professional papers"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/jassielof/typst-templates"
+
 [versatile-apa."7.1.5"]
 url = "https://packages.typst.org/preview/versatile-apa-7.1.5.tar.gz"
 hash = "sha256-Jtw/+oj4ke7vshv09W8T8wPmLHBBtJGOdXsHZAV2XaE="
@@ -32925,6 +35392,18 @@ license = [
 ]
 homepage = "https://github.com/npikall/vienna-tech.git"
 
+[vintage-fiit-thesis."1.1.0"]
+url = "https://packages.typst.org/preview/vintage-fiit-thesis-1.1.0.tar.gz"
+hash = "sha256-zaQLM4K8B0nzVXmrnGsm4DCt013z2V025OV709Kvq4A="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Bachelor's or master's thesis at Faculty of Informatics and Information Technologies (FIIT), STU"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sasetz/fiit_template"
+
 [vintage-fiit-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/vintage-fiit-thesis-1.0.0.tar.gz"
 hash = "sha256-b0IhuLRLLQjqVtnsGMCAiae/64wU7u5BWo7gpTzzPdQ="
@@ -33188,6 +35667,16 @@ license = [
 ]
 homepage = "https://github.com/schang412/whalogen"
 
+[wicked."0.2.0"]
+url = "https://packages.typst.org/preview/wicked-0.2.0.tar.gz"
+hash = "sha256-6r/Xux2DpFLdYXst+JsOA4Jai1k6p4AbKPcMxhUnajs="
+typstDeps = []
+description = "A flexible and easy-to-use package for typesetting Wick contractions"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/ZaninDavide/wicked"
+
 [wicked."0.1.1"]
 url = "https://packages.typst.org/preview/wicked-0.1.1.tar.gz"
 hash = "sha256-OK+P/UUrvcCK+RjnpDBkyELeMlYnaQPGV7vWRZP3nb4="
@@ -33350,6 +35839,34 @@ license = [
 ]
 homepage = "https://github.com/ntjess/wrap-it"
 
+[wubrg."0.1.0"]
+url = "https://packages.typst.org/preview/wubrg-0.1.0.tar.gz"
+hash = "sha256-c3jwR+8ze+YvQ7D8NLdbIm1FySxjVsGKCtuCu0Wj0DM="
+typstDeps = []
+description = "Display mana symbols from Magic the Gathering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Pazzaz/mana-symbols-typst"
+
+[wut-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/wut-thesis-0.2.0.tar.gz"
+hash = "sha256-ygBWZroSf6PTSb16nlMxN29+nDPV9ZiUwp2gqgTdxI0="
+typstDeps = [
+    "cheq_0_3_0",
+    "drafting_0_2_2",
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+    "linguify_0_4_2",
+    "lovelace_0_3_0",
+    "meander_0_3_0",
+]
+description = "Official thesis template for the Warsaw University of Technology"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/fuine/wut-thesis-typst"
+
 [wut-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/wut-thesis-0.1.1.tar.gz"
 hash = "sha256-cAIU5KyyPqwwjITWBx0hgMl/dzPXpYU+nC/N01hJ4MU="
@@ -33446,6 +35963,16 @@ license = [
 ]
 homepage = "https://codeberg.org/loutr/typst-xarrow/"
 
+[xodec."0.2.0"]
+url = "https://packages.typst.org/preview/xodec-0.2.0.tar.gz"
+hash = "sha256-FtJITkmnSydq72AS2zMmY8ali51hmuNOei/wMsZ0MJ8="
+typstDeps = []
+description = "Get Codex/Typst names of symbols"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/MDLC01/xodec"
+
 [xyznote."0.4.0"]
 url = "https://packages.typst.org/preview/xyznote-0.4.0.tar.gz"
 hash = "sha256-XTTZF60IxFdXkd3O9qMvR01PkNjgqLmRPVfYJNIP2ZY="
@@ -33848,6 +36375,16 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-zebraw"
 
+[zeitline."0.1.0"]
+url = "https://packages.typst.org/preview/zeitline-0.1.0.tar.gz"
+hash = "sha256-YZJVjU6WMnnxNzGb45T0JaExxMgWsK8Bw8qZ2LKaLvI="
+typstDeps = []
+description = "Plot timelines"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/teismar/typst-zeitline"
+
 [zen-utbm-report."0.1.0"]
 url = "https://packages.typst.org/preview/zen-utbm-report-0.1.0.tar.gz"
 hash = "sha256-0uA9IuafpIbUvAkpLmfIbnie2eTh0V7GGfnas15Y42Y="
@@ -33888,6 +36425,16 @@ license = [
 ]
 homepage = "https://github.com/tomeichlersmith/zen-zine"
 
+[zero."0.6.0"]
+url = "https://packages.typst.org/preview/zero-0.6.0.tar.gz"
+hash = "sha256-relJH63SK2H3snB3FwWWnGg2LVWrLCxzocccAz6FgI0="
+typstDeps = []
+description = "Advanced scientific number formatting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/zero"
+
 [zero."0.5.0"]
 url = "https://packages.typst.org/preview/zero-0.5.0.tar.gz"
 hash = "sha256-mvS4ZMl0XdpL9W0gn5C2iQhTQSjBDmiYzwTI36wBeIM="
