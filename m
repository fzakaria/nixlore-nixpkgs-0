From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: 2025/11/24 -> 2025/12/03
Date: Wed, 03 Dec 2025 13:16:21 +0000
Message-ID: <467483.patch.81946e6e1949@nixpkgs.nixlore.dev>
In-Reply-To: <467483@nixpkgs.nixlore.dev>
References: <467483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467483/commits/81946e6e1949a9a1a8a4e311dcdca8d19d1e4b87
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typst/typst-packages-from-universe.toml   | 800 +++++++++++++++---
 1 file changed, 663 insertions(+), 137 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index b1f9f24dfca7..14b1b51ecd42 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -796,6 +796,16 @@ license = [
 ]
 homepage = "https://github.com/platformer/typst-algorithms"
 
+[algorithmic."1.0.7"]
+url = "https://packages.typst.org/preview/algorithmic-1.0.7.tar.gz"
+hash = "sha256-9EunGGI8vxZS9vFrnLv642JsFzrRoa2wy8jlMj2TS0E="
+typstDeps = []
+description = "Algorithm pseudocode typesetting for Typst, inspired by algorithmicx in LaTeX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typst-community/typst-algorithmic"
+
 [algorithmic."1.0.6"]
 url = "https://packages.typst.org/preview/algorithmic-1.0.6.tar.gz"
 hash = "sha256-mfKZfgNI0YIz+BpR5hdTTeqlfGGY6cUdHU+bMoFySr8="
@@ -1475,6 +1485,19 @@ license = [
 ]
 homepage = "https://github.com/waterlens/ascii-matrix"
 
+[aspirationally."0.1.1"]
+url = "https://packages.typst.org/preview/aspirationally-0.1.1.tar.gz"
+hash = "sha256-oK4uuoVuGKYUnh005kKjocnWMtfqsJZfd1QREcV1xhg="
+typstDeps = [
+    "blinky_0_2_0",
+    "bullseye_0_1_0",
+]
+description = "A clean and minimal template for academic cover letters, teaching statements, or research statements"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/breezykermo/aspirationally"
+
 [aspirationally."0.1.0"]
 url = "https://packages.typst.org/preview/aspirationally-0.1.0.tar.gz"
 hash = "sha256-yjigsQIk7EYckbdlL3rr2yL5L65lprkllo9ULrheVcA="
@@ -1770,6 +1793,21 @@ license = [
 ]
 homepage = "https://github.com/coli-saar/bananote"
 
+[barcala."0.3.0"]
+url = "https://packages.typst.org/preview/barcala-0.3.0.tar.gz"
+hash = "sha256-HkIqKNTmTMfQ6W4+2wpw4lnkZnp51uLFSwwZoc4Ajoo="
+typstDeps = [
+    "lilaq_0_5_0",
+    "physica_0_9_7",
+    "valkyrie_0_2_2",
+    "zero_0_5_0",
+]
+description = "A report template for UNLP students, specially for engineering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JuanM04/barcala"
+
 [barcala."0.2.0"]
 url = "https://packages.typst.org/preview/barcala-0.2.0.tar.gz"
 hash = "sha256-UCYioY6njOABEM6xNCwxcPa4TL7xQCt3yJnM66sZJY8="
@@ -1932,6 +1970,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-based"
 
+[basic-academic-letter."0.1.0"]
+url = "https://packages.typst.org/preview/basic-academic-letter-0.1.0.tar.gz"
+hash = "sha256-y3EcT1RwsfCHaNGCTgALFToQwphr9rtnnAvEJvfOfv0="
+typstDeps = []
+description = "A clean template for academic letter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/whliao5am/basic-letter-typst-template"
+
 [basic-document-props."0.1.0"]
 url = "https://packages.typst.org/preview/basic-document-props-0.1.0.tar.gz"
 hash = "sha256-7gHvmsHDUtFNELBPzr2bqGYh+FTk2aI98i2f6n9+SZM="
@@ -2264,6 +2312,48 @@ license = [
     "Unlicense",
 ]
 
+[biz-report."0.3.0"]
+url = "https://packages.typst.org/preview/biz-report-0.3.0.tar.gz"
+hash = "sha256-cqv1x75T/VFUVv1wkBVCqQHRiHTJ62jmkMjotByYPV4="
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
+[biz-report."0.2.0"]
+url = "https://packages.typst.org/preview/biz-report-0.2.0.tar.gz"
+hash = "sha256-Em7oMDH19aJY0yZRaee5ii2Nzvs5PoWIZC1o2Mj43JY="
+typstDeps = [
+    "droplet_0_3_1",
+    "fontawesome_0_6_0",
+    "wrap-it_0_1_1",
+]
+description = "Multi-chapter business report with tables, infobox, author cutout"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/garethwebber/business-report"
+
+[biz-report."0.1.0"]
+url = "https://packages.typst.org/preview/biz-report-0.1.0.tar.gz"
+hash = "sha256-L3N+8NRrWSBg4LWaVOCA4SxVDS1eTwnqxlT5sg2uyf4="
+typstDeps = [
+    "droplet_0_3_1",
+    "fontawesome_0_6_0",
+    "wrap-it_0_1_1",
+]
+description = "Multi-chapter business report with tables, infobox, author cutout"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/garethwebber/business-report"
+
 [blind-cvpr."0.5.0"]
 url = "https://packages.typst.org/preview/blind-cvpr-0.5.0.tar.gz"
 hash = "sha256-TQT7Zj0n7OJVfI9btjb/IRzS/1kXzETm6QGM0B5ldwI="
@@ -2670,6 +2760,19 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
+[brilliant-cv."2.0.8"]
+url = "https://packages.typst.org/preview/brilliant-cv-2.0.8.tar.gz"
+hash = "sha256-1p0dBxmEtnQzPF+Xky1URiCjDRP+eIXdujQN1ka6O4M="
+typstDeps = [
+    "brilliant-cv_2_0_6",
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
 [brilliant-cv."2.0.7"]
 url = "https://packages.typst.org/preview/brilliant-cv-2.0.7.tar.gz"
 hash = "sha256-uy3oUMZzKA2tNsZE+fEMqrAM4I3HcFnSUwCZc6oAFJQ="
@@ -4181,6 +4284,19 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[cjk-spacer."0.1.0"]
+url = "https://packages.typst.org/preview/cjk-spacer-0.1.0.tar.gz"
+hash = "sha256-0xr5kO5MgM+U/jlBtJL7aJFqvyDIj0CSxBN7tEP6hKY="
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
 [cjk-unbreak."0.2.1"]
 url = "https://packages.typst.org/preview/cjk-unbreak-0.2.1.tar.gz"
 hash = "sha256-f20yye3QpWzyGCvruICJcLsKHjYwMAG2ruHWSD6hNLU="
@@ -4429,6 +4545,21 @@ license = [
 ]
 homepage = "https://github.com/matisiekpl/agh-typst"
 
+[clean-cnam-template."1.3.0"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.3.0.tar.gz"
+hash = "sha256-hhA+yv0R+EjrFO4gd7TYBE4vQlYpx4jZDCZ5b1piHsg="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
 [clean-cnam-template."1.2.0"]
 url = "https://packages.typst.org/preview/clean-cnam-template-1.2.0.tar.gz"
 hash = "sha256-/BECU/XWnGR4rdwfcXpuP7NNi7rVei0uRRySVKdAb5w="
@@ -5239,16 +5370,6 @@ license = [
 ]
 homepage = "https://github.com/Dherse/codly"
 
-[codly."0.2.0"]
-url = "https://packages.typst.org/preview/codly-0.2.0.tar.gz"
-hash = "sha256-AGEE/CuUnHnG0Jqr0YpkpI9cXKbGjn5FBH9Me4xyDSA="
-typstDeps = []
-description = "Codly is a beautiful code presentation template"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/Dherse/codly"
-
 [codly."0.1.0"]
 url = "https://packages.typst.org/preview/codly-0.1.0.tar.gz"
 hash = "sha256-qbJTEQu2fF/aUR/uNLb7H2vnfdoucPGteNY+i1OTddE="
@@ -5667,6 +5788,18 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/typst-consketcher"
 
+[covered-cs-thesis."0.1.5"]
+url = "https://packages.typst.org/preview/covered-cs-thesis-0.1.5.tar.gz"
+hash = "sha256-mNP3IN8ygS4lXfjUAArC40zztzaZQyHGfj4KcQkrBD8="
+typstDeps = [
+    "rubber-article_0_5_0",
+]
+description = "A template for writing a bachelor's or master's computer science thesis at the University Heidelberg"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/WyvernIXTL/covered-cs-thesis-typst-template"
+
 [cram-snap."0.2.2"]
 url = "https://packages.typst.org/preview/cram-snap-0.2.2.tar.gz"
 hash = "sha256-jnIWn0RjxOFLvh0TNJ/GBDr8YJGCq7gV6RCgFw3uZJY="
@@ -5987,6 +6120,19 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/curli"
 
+[curriculo-acad."0.1.1"]
+url = "https://packages.typst.org/preview/curriculo-acad-0.1.1.tar.gz"
+hash = "sha256-v7+XoGwewZE6PUJbF+fTF679BTH0HkgBzU+yvCQ+Jis="
+typstDeps = [
+    "datify_1_0_0",
+    "datify-core_1_0_0",
+]
+description = "Creating a CV from your LATTES entries"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/philkleer/curriculo-acad"
+
 [curriculo-acad."0.1.0"]
 url = "https://packages.typst.org/preview/curriculo-acad-0.1.0.tar.gz"
 hash = "sha256-P2Ab3akFYBGq+STjUdKI+hEBnU/jInjskhkKObG4c0Y="
@@ -8272,6 +8418,16 @@ license = [
 ]
 homepage = "https://github.com/the-mathing/ez-algo"
 
+[ez-today."2.0.0"]
+url = "https://packages.typst.org/preview/ez-today-2.0.0.tar.gz"
+hash = "sha256-mlyNvN+8IhMDO44XaPe34iYMBOQvMiRca5ogzrxht38="
+typstDeps = []
+description = "Simply displays the full current date"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CarloSchafflik12/typst-ez-today"
+
 [ez-today."1.1.0"]
 url = "https://packages.typst.org/preview/ez-today-1.1.0.tar.gz"
 hash = "sha256-voHxSdsDcXD5vDAS6/7763eFsO83d7kim8ePWWU5L+U="
@@ -8334,6 +8490,16 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
+[ezexam."0.2.5"]
+url = "https://packages.typst.org/preview/ezexam-0.2.5.tar.gz"
+hash = "sha256-QGsSrj9OdZ7Ld5GCjlwnyQ0IVKxYJuNxY147TAigrcw="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh and also can make handouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [ezexam."0.2.4"]
 url = "https://packages.typst.org/preview/ezexam-0.2.4.tar.gz"
 hash = "sha256-O6MNmMigoMI0ZAKiRKJE+pJJy/dQCTnoippWnFjTLYM="
@@ -8474,16 +8640,6 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
-[ezexam."0.1.0"]
-url = "https://packages.typst.org/preview/ezexam-0.1.0.tar.gz"
-hash = "sha256-uIcH1+dMpkwa+zO+a1Q8v8FDEJ21pj5fAAWWmryFqEc="
-typstDeps = []
-description = "A test paper and lecture notes template inspired by the LaTeX package exam-zh"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/gbchu/ezexam.git"
-
 [fancy-affil."0.1.0"]
 url = "https://packages.typst.org/preview/fancy-affil-0.1.0.tar.gz"
 hash = "sha256-3w4k0AfmEp+wvXIkC1koKjIQxkQm3zLBrNgNh7IfNw0="
@@ -8494,6 +8650,15 @@ license = [
 ]
 homepage = "https://github.com/han190/fancy-affil"
 
+[fancy-tiling."1.0.0"]
+url = "https://packages.typst.org/preview/fancy-tiling-1.0.0.tar.gz"
+hash = "sha256-XGz4FP1E8OXq+RI8BaW+9gGAjWpF0Ddpx4AUA9YS29g="
+typstDeps = []
+description = "Tiling patterns for fills: stripes, checkerboards, honeycombs, and more"
+license = [
+    "MIT-0",
+]
+
 [fancy-units."0.1.1"]
 url = "https://packages.typst.org/preview/fancy-units-0.1.1.tar.gz"
 hash = "sha256-T5+jI23IzepSp4YHaPM4unZ547rvZieHmmYgjBz/ud0="
@@ -9778,19 +9943,6 @@ license = [
 ]
 homepage = "https://github.com/MatheSchool/typst-g-exam"
 
-[g-exam."0.4.0"]
-url = "https://packages.typst.org/preview/g-exam-0.4.0.tar.gz"
-hash = "sha256-9og+m/vp1pFckEnQvug6C3Si8MU2iP5Mo109df4K4h4="
-typstDeps = [
-    "oxifmt_0_2_0",
-    "oxifmt_0_2_1",
-]
-description = "Create exams with student information, grade chart, score control, questions, and sub-questions"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/MatheSchool/typst-g-exam"
-
 [g-exam."0.3.2"]
 url = "https://packages.typst.org/preview/g-exam-0.3.2.tar.gz"
 hash = "sha256-lStEam+Du2Zfb8NzVciMfsm1hruB3Y7OOV17956+cyk="
@@ -9865,6 +10017,19 @@ license = [
 ]
 homepage = "https://github.com/MatheSchool/typst-g-exam"
 
+[gakusyun-doc."1.0.0"]
+url = "https://packages.typst.org/preview/gakusyun-doc-1.0.0.tar.gz"
+hash = "sha256-RgfRcdlV0tb65QHVLEU7lEosKiVHNyNqV7FO+xl7EvQ="
+typstDeps = [
+    "pointless-size_0_1_2",
+    "zebraw_0_6_1",
+]
+description = "A Typst document template designed specifically for Chinese typography, suitable for quick start recording and providing highly customizable parameter settings"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gakusyun/gakusyun-doc"
+
 [gallus-hsg."1.0.0"]
 url = "https://packages.typst.org/preview/gallus-hsg-1.0.0.tar.gz"
 hash = "sha256-A747wV1XUbuIclmAC39vvZ2pBXlVR2R7evhuajKNV4I="
@@ -12928,16 +13093,6 @@ license = [
 ]
 homepage = "https://github.com/talal/ilm"
 
-[ilm."1.1.0"]
-url = "https://packages.typst.org/preview/ilm-1.1.0.tar.gz"
-hash = "sha256-xBIOaQhabgiCERKlDIcDU5NoYr7bdOuPiD6keVdrObY="
-typstDeps = []
-description = "Versatile and minimal template for non-fiction writing. Ideal for class notes, report, and books"
-license = [
-    "MIT-0",
-]
-homepage = "https://github.com/talal/ilm"
-
 [ilm."1.0.0"]
 url = "https://packages.typst.org/preview/ilm-1.0.0.tar.gz"
 hash = "sha256-tJh5S4ZTPJDdkkgBs2nrpevEgEppEFPZlKtsPiz3BUM="
@@ -13795,16 +13950,6 @@ license = [
 ]
 homepage = "https://github.com/raygo0312/jastylest.git"
 
-[jastylest."0.1.0"]
-url = "https://packages.typst.org/preview/jastylest-0.1.0.tar.gz"
-hash = "sha256-PCCVfomVgNn6R4R77vwK99tOV+0Dn618SJkPxnHTa4o="
-typstDeps = []
-description = "You can set up style templates for writing reports, papers, and slides in Japanese. It works similarly to LaTeX"
-license = [
-    "MIT-0",
-]
-homepage = "https://github.com/raygo0312/jastylest.git"
-
 [jastylest-zh."0.1.1"]
 url = "https://packages.typst.org/preview/jastylest-zh-0.1.1.tar.gz"
 hash = "sha256-3uAg9oFE0K3dmNJqJHvVnreHTPmXPgsnmCPc1f8SfOQ="
@@ -14250,6 +14395,16 @@ license = [
     "MIT",
 ]
 
+[komet."0.2.0"]
+url = "https://packages.typst.org/preview/komet-0.2.0.tar.gz"
+hash = "sha256-eLYkNvp62q+uDynm5pmvqukuLyMnJ92Uh5DF/tRqRsY="
+typstDeps = []
+description = "Selected high-performance computations for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/komet"
+
 [komet."0.1.0"]
 url = "https://packages.typst.org/preview/komet-0.1.0.tar.gz"
 hash = "sha256-Hy06Ct0OsvmBZJSK77d7EhGM3u4M/z/spqIt3sSU9CE="
@@ -14621,6 +14776,16 @@ license = [
 ]
 homepage = "https://github.com/davystrong/layout-ltd"
 
+[leetify."0.1.0"]
+url = "https://packages.typst.org/preview/leetify-0.1.0.tar.gz"
+hash = "sha256-poj6F9DTCBcw4aoZGnoJzxS6QnqgsiGw/KTl1i3obPA="
+typstDeps = []
+description = "Convert strings and content into Leet Speak 1337"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/arne314/typst-leetify"
+
 [leipzig-glossing."0.5.0"]
 url = "https://packages.typst.org/preview/leipzig-glossing-0.5.0.tar.gz"
 hash = "sha256-75TQDdX3XFIkPIGPfCorpM/JuHb7JNSURgJh/KxtvGE="
@@ -14671,16 +14836,6 @@ license = [
 ]
 homepage = "https://code.everydayimshuflin.com/greg/typst-lepizig-glossing"
 
-[lemmify."0.1.8"]
-url = "https://packages.typst.org/preview/lemmify-0.1.8.tar.gz"
-hash = "sha256-OUgZ657tLaEY0bGlN4RomRI7uh0WGXKDcAvgnxaDpNo="
-typstDeps = []
-description = "Theorem typesetting library"
-license = [
-    "GPL-3.0-only",
-]
-homepage = "https://github.com/Marmare314/lemmify"
-
 [lemmify."0.1.7"]
 url = "https://packages.typst.org/preview/lemmify-0.1.7.tar.gz"
 hash = "sha256-wOOv1/zMELqct7xR9E8NhEkZrAUZjxrNpAmHC7GWpYk="
@@ -14981,6 +15136,16 @@ license = [
 ]
 homepage = "https://github.com/ellsphillips/lineal"
 
+[linedx2-sjtu."0.1.0"]
+url = "https://packages.typst.org/preview/linedx2-sjtu-0.1.0.tar.gz"
+hash = "sha256-0oQB4Q0dt7DHRNduYCYxmcx7FIGiQv8DKFScsgc76qA="
+typstDeps = []
+description = "上海交通大学双线纸的非官方复刻。Unofficial reproduction of Shanghai Jiao Tong University's double-lined paper"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HellOwhatAs/linedx2-sjtu"
+
 [lingotree."1.0.0"]
 url = "https://packages.typst.org/preview/lingotree-1.0.0.tar.gz"
 hash = "sha256-4y7QptYL3dM4Za4/Iv35X1Ofavyf0QC211a8gRaMHUU="
@@ -15064,6 +15229,16 @@ license = [
 ]
 homepage = "https://github.com/jomaway/typst-linguify"
 
+[linked-cv."0.1.0"]
+url = "https://packages.typst.org/preview/linked-cv-0.1.0.tar.gz"
+hash = "sha256-pvxseyfopEF0zPQFFjQ+/SIpB8ys90BMz2rX6i6eQIs="
+typstDeps = []
+description = "A beautiful CV template that emulates the LinkedIn UI"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ellsphillips/linked-cv"
+
 [linked-cv."0.0.1"]
 url = "https://packages.typst.org/preview/linked-cv-0.0.1.tar.gz"
 hash = "sha256-vNsifVzF7EocdAWM4eFrjGVVd62IMM8mwWuVCpYoSd0="
@@ -15255,6 +15430,16 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-lure"
 
+[luzid-checkbox."0.1.0"]
+url = "https://packages.typst.org/preview/luzid-checkbox-0.1.0.tar.gz"
+hash = "sha256-URcEcKfVf7js9Hp2JztKXb7cIWZ/8rZst7B4Re6wwj8="
+typstDeps = []
+description = "Write checklists in a markdown syntax and use icons like many Obsidian themes"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/z1glr/luzid-checkbox"
+
 [lyceum."0.1.0"]
 url = "https://packages.typst.org/preview/lyceum-0.1.0.tar.gz"
 hash = "sha256-R9YJpG9Qh3Wfrad9kSZKLOJXMScffGX7adVigIb0mKs="
@@ -15819,6 +16004,16 @@ license = [
 ]
 homepage = "https://github.com/sxdl/MCM-Typst-template"
 
+[meander."0.3.0"]
+url = "https://packages.typst.org/preview/meander-0.3.0.tar.gz"
+hash = "sha256-hK9ev0epq1+A88eU42uBLb4a5ZrjkT6k0lnoqUbSyiA="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
 [meander."0.2.5"]
 url = "https://packages.typst.org/preview/meander-0.2.5.tar.gz"
 hash = "sha256-wVC4hYo5znCHfk6sBnZU7PLA+SAyNHgwTBXgIA6Te1M="
@@ -15901,6 +16096,18 @@ license = [
 ]
 homepage = "https://github.com/34j/typst-cetz-mechanical-system"
 
+[melt."0.2.0"]
+url = "https://packages.typst.org/preview/melt-0.2.0.tar.gz"
+hash = "sha256-xoC5D0zz4H05+B6UXIyCBgrp7O5vyU13mNYT6y6Qe7o="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Introspect fonts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/RungeCC/melt"
+
 [melt."0.1.0"]
 url = "https://packages.typst.org/preview/melt-0.1.0.tar.gz"
 hash = "sha256-QSqvdHnu/hnUOY6R7Drru7UuT65xkVusjKJ+24VbE6g="
@@ -17500,6 +17707,16 @@ license = [
 ]
 homepage = "https://github.com/DzmingLi/hust-cse-report"
 
+[modern-innopolis-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-innopolis-thesis-0.1.1.tar.gz"
+hash = "sha256-+YuIJ3O4kjaq47dwcAjzYie9jscS6OOcqzOqpb67ha8="
+typstDeps = []
+description = "Thesis template for Innopolis University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sh3b0/innopolis-thesis"
+
 [modern-innopolis-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-innopolis-thesis-0.1.0.tar.gz"
 hash = "sha256-72F1Bhh3iIGFm3XwtcB2TCHSbjus5nSoO4ICCP+QIpk="
@@ -18077,21 +18294,6 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
 
-[modern-sjtu-thesis."0.2.0"]
-url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.2.0.tar.gz"
-hash = "sha256-dfcBB5kKYE/5GyX/QA+f+rwMVBHooOOcyEvzFAdC7RY="
-typstDeps = [
-    "a2c-nums_0_0_1",
-    "cuti_0_3_0",
-    "i-figured_0_2_4",
-    "numbly_0_1_0",
-]
-description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
-
 [modern-sjtu-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.1.2.tar.gz"
 hash = "sha256-ftyfROArD2TG5cZI0dcJ3ebfqdWnMNpWNDPRlbXlspc="
@@ -18252,23 +18454,6 @@ license = [
 ]
 homepage = "https://github.com/sysu/modern-sysu-touying"
 
-[modern-szu-thesis."0.4.0"]
-url = "https://packages.typst.org/preview/modern-szu-thesis-0.4.0.tar.gz"
-hash = "sha256-Tz3zDaCYNfLGuzSSdTnrkV+pX/uo/MPGSGwfFiPlKEg="
-typstDeps = [
-    "cuti_0_3_0",
-    "hydra_0_6_0",
-    "i-figured_0_2_4",
-    "numbly_0_1_0",
-    "pinit_0_2_2",
-    "tablex_0_0_9",
-]
-description = "深圳大学学位论文模板由南京大学学位论文模板修改而成。Modern Shenzhen University Thesis is modified from modern-nju-thesis"
-license = [
-    "MIT",
-]
-homepage = "https://gitee.com/yjdyamv/modern-szu-thesis"
-
 [modern-szu-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/modern-szu-thesis-0.3.0.tar.gz"
 hash = "sha256-PAnKU0ccuZITAL+anqSACkYMzNqXKHmGS0kg5skjSgA="
@@ -19177,8 +19362,21 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
-[neat-cv."0.5.1"]
-url = "https://packages.typst.org/preview/neat-cv-0.5.1.tar.gz"
+[neat-cv."0.6.0"]
+url = "https://packages.typst.org/preview/neat-cv-0.6.0.tar.gz"
+hash = "sha256-K+i5yfQ4deSKjxlO+O0u6z5/SIBC60qQFYN7lw7y3TE="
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
+[neat-cv."0.5.1"]
+url = "https://packages.typst.org/preview/neat-cv-0.5.1.tar.gz"
 hash = "sha256-R6F9L61FIJxFSJxRUBTUJklIyMYXANFFdKr60oQcWGg="
 typstDeps = [
     "datify_1_0_0",
@@ -19344,6 +19542,18 @@ license = [
 ]
 homepage = "https://gitlab.com/TuTiuTe/typst-nerdfont"
 
+[neural-netz."0.1.0"]
+url = "https://packages.typst.org/preview/neural-netz-0.1.0.tar.gz"
+hash = "sha256-P+UCVkBAunctC0leECJ6sTP6wxCcSJTuGdVOePVnJ3s="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Visualize Neural Network Architectures with high-quality diagrams"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/edgaremy/neural-netz"
+
 [nifty-ntnu-thesis."0.1.3"]
 url = "https://packages.typst.org/preview/nifty-ntnu-thesis-0.1.3.tar.gz"
 hash = "sha256-GU/OcgxTdR4WgoOs6Sa9cmLT0emtGyci2dkhFXSViRg="
@@ -19853,6 +20063,36 @@ license = [
 ]
 homepage = "https://github.com/baptiste/nutshell"
 
+[nutthead-ebnf."0.2.0"]
+url = "https://packages.typst.org/preview/nutthead-ebnf-0.2.0.tar.gz"
+hash = "sha256-JHrwCOr0/io9y/31AHtIj+TKFVPR1IzTf117Tzofgr8="
+typstDeps = []
+description = "A simple package to render Extended Backus-Naur Form (EBNF) grammars with customizable fonts and color schemes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nutthead/nutthead-ebnf.typ"
+
+[oasis-align."0.3.2"]
+url = "https://packages.typst.org/preview/oasis-align-0.3.2.tar.gz"
+hash = "sha256-rthT6LNU65lw5pcz9tPiL/5wurbOxRow0xQW42+qxrY="
+typstDeps = []
+description = "Cleanly place content side by side with equal heights using automatic content sizing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jdpieck/oasis-align"
+
+[oasis-align."0.3.1"]
+url = "https://packages.typst.org/preview/oasis-align-0.3.1.tar.gz"
+hash = "sha256-im7UcpKos+OTsgH0Pqlk0Etkn++HjEIRDT0NuiT+L/w="
+typstDeps = []
+description = "Cleanly place content side by side with equal heights using automatic content sizing"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jdpieck/oasis-align"
+
 [oasis-align."0.3.0"]
 url = "https://packages.typst.org/preview/oasis-align-0.3.0.tar.gz"
 hash = "sha256-pzOzbLP3sjwDkGKefcqnPFkjyDdQ6s3nQQg3j2+l8QQ="
@@ -20590,6 +20830,18 @@ license = [
 ]
 homepage = "https://github.com/QuadnucYard/pavemat"
 
+[payqr-swiss."0.4.1"]
+url = "https://packages.typst.org/preview/payqr-swiss-0.4.1.tar.gz"
+hash = "sha256-eTih4Yh88VfUvnfDRj3OTspaoD68/iSES9gUITHNLMY="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "A Swiss QR bill generator for Typst"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
+
 [payqr-swiss."0.4.0"]
 url = "https://packages.typst.org/preview/payqr-swiss-0.4.0.tar.gz"
 hash = "sha256-qoUe//NpTvyjJknTfNBdw8cFWjrJIqIwhN3kaHWd2GE="
@@ -20824,6 +21076,16 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/penpo.typ"
 
+[pepentation."0.1.0"]
+url = "https://packages.typst.org/preview/pepentation-0.1.0.tar.gz"
+hash = "sha256-Ep498Us5269VIpAcfwwv+hH9kPn0+DRxMgYbg+QYTjY="
+typstDeps = []
+description = "Convenient slides for your university's presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pepengu/pepentation"
+
 [percencode."0.1.0"]
 url = "https://packages.typst.org/preview/percencode-0.1.0.tar.gz"
 hash = "sha256-uMSxUuO2bjAWwr8SQ+8jQIA4J/F0TetNAHr/MUYeqIE="
@@ -21704,6 +21966,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.2.2"]
+url = "https://packages.typst.org/preview/presentate-0.2.2.tar.gz"
+hash = "sha256-chpQGr7FYj0C12EHZiq0bLQKyevWI4eWtvG2Z7TKMBk="
+typstDeps = []
+description = "A package to create slides with ease"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [presentate."0.2.1"]
 url = "https://packages.typst.org/preview/presentate-0.2.1.tar.gz"
 hash = "sha256-MqADWFU3M5aPLAOczrJNH6Ls6v3lPoId5ISoRNsyUts="
@@ -21984,6 +22256,23 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-pull-eh"
 
+[put-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/put-thesis-0.1.1.tar.gz"
+hash = "sha256-ytP2TcLG68pA4BVnn9ZYBojUUZ+XKv9qqqwiAy9T7u4="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "linguify_0_4_2",
+]
+description = "An official thesis template for Poznań University of Technology"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/RoyalDonkey/put-thesis-typst"
+
 [put-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/put-thesis-0.1.0.tar.gz"
 hash = "sha256-Nn8aU2St0npCGfgopTzGtBrjKNHl0VfrNokWTlg7qe8="
@@ -22603,6 +22892,16 @@ license = [
     "MIT",
 ]
 
+[red-agora."0.2.0"]
+url = "https://packages.typst.org/preview/red-agora-0.2.0.tar.gz"
+hash = "sha256-E5ugFwPQc8fvggezau06K7heIAgvlxmuN+qKe9t4krI="
+typstDeps = []
+description = "A Typst template to quickly scaffold a report for your projects and internships at ENSIAS"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/essmehdi/ensias-report-template"
+
 [red-agora."0.1.2"]
 url = "https://packages.typst.org/preview/red-agora-0.1.2.tar.gz"
 hash = "sha256-1Lr9+LqKq0ms/ZNbnOuZlZomVClGG73T1s4f2S2kxOI="
@@ -22771,6 +23070,18 @@ license = [
 ]
 homepage = "https://github.com/eltos/accelerated-jacow/"
 
+[rewind-note."0.1.0"]
+url = "https://packages.typst.org/preview/rewind-note-0.1.0.tar.gz"
+hash = "sha256-NNMIHhGdSBZlui6ehN35LbqXf8s/XRWQJWZbZjtkJUk="
+typstDeps = [
+    "itemize_0_2_0",
+]
+description = "A Typst template for creating lifestyle social media style notes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ri-Nai/typst-rednote"
+
 [rexllent."0.4.0"]
 url = "https://packages.typst.org/preview/rexllent-0.4.0.tar.gz"
 hash = "sha256-p8Q+sCQD/gAi77mPNuEUdONPQW7OqfrRmwyrIYGY6Xw="
@@ -22969,6 +23280,16 @@ license = [
 ]
 homepage = "https://github.com/ThatOneCalculator/riesketcher"
 
+[riichinator."0.1.0"]
+url = "https://packages.typst.org/preview/riichinator-0.1.0.tar.gz"
+hash = "sha256-fslGd7ysBIWcen0FbPLBDh4THapeK0oFTxsA2U9sBy4="
+typstDeps = []
+description = "Riichi Mahjong hand and board state renderer"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hemisemidemipresent/riichinator"
+
 [rivet."0.3.0"]
 url = "https://packages.typst.org/preview/rivet-0.3.0.tar.gz"
 hash = "sha256-NywqmI2hFitxofTiILr0DijDaK8AUbC3xV8kK+OyyNA="
@@ -24112,6 +24433,16 @@ license = [
 ]
 homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
+[sheetstorm."0.4.0"]
+url = "https://packages.typst.org/preview/sheetstorm-0.4.0.tar.gz"
+hash = "sha256-sWbpNlwTtWRL4bO8FBCMmfFcEMDZjEd3aKlxcOxyDFQ="
+typstDeps = []
+description = "A template for assignment sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rabuu/sheetstorm"
+
 [sheetstorm."0.3.3"]
 url = "https://packages.typst.org/preview/sheetstorm-0.3.3.tar.gz"
 hash = "sha256-HDm3UT7rQzDvUIgE5v+cYxT6UPdx44prtNnP72PDAOU="
@@ -24142,6 +24473,18 @@ license = [
 ]
 homepage = "https://github.com/rabuu/sheetstorm"
 
+[shiroa."0.3.1"]
+url = "https://packages.typst.org/preview/shiroa-0.3.1.tar.gz"
+hash = "sha256-6VKLMKKWj5ZWQrDmcR7jt9S4P4wtPueFu5FhO2dD5PQ="
+typstDeps = [
+    "based_0_2_0",
+]
+description = "A simple tool for creating modern online books in pure typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa."0.3.0"]
 url = "https://packages.typst.org/preview/shiroa-0.3.0.tar.gz"
 hash = "sha256-UWoqFcxRMdOSOjuV8Ten+PyCofGNOS7M2XWwNcYIKd4="
@@ -24224,6 +24567,18 @@ license = [
 ]
 homepage = "https://github.com/Myriad-Dreamin/shiroa"
 
+[shiroa-mdbook."0.3.1"]
+url = "https://packages.typst.org/preview/shiroa-mdbook-0.3.1.tar.gz"
+hash = "sha256-VMOGjXY9fAxRPlfM7HR5OpuzMY1Q+gCt9L/zvkwmj9E="
+typstDeps = [
+    "shiroa_0_3_1",
+]
+description = "The mdbook theme is a modern, responsive theme for [Shiroa](https://github.com/Myriad-Dreamin/shiroa/), inspired by the mdbook"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa-mdbook."0.3.0"]
 url = "https://packages.typst.org/preview/shiroa-mdbook-0.3.0.tar.gz"
 hash = "sha256-GGi7QaJgu6T0pGHr0LHmxIJDj8hhVxDkzYNGsoPrOBA="
@@ -24236,6 +24591,18 @@ license = [
 ]
 homepage = "https://github.com/Myriad-Dreamin/shiroa"
 
+[shiroa-starlight."0.3.1"]
+url = "https://packages.typst.org/preview/shiroa-starlight-0.3.1.tar.gz"
+hash = "sha256-RLhpoVb1Bd2ACvF7sPqMG8o7gHw3krVaAMQQ77BJ9DA="
+typstDeps = [
+    "shiroa_0_3_1",
+]
+description = "The starlight theme is a modern, responsive theme for [Shiroa](https://github.com/Myriad-Dreamin/shiroa/), inspired by the Astro Starlight"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Myriad-Dreamin/shiroa"
+
 [shiroa-starlight."0.3.0"]
 url = "https://packages.typst.org/preview/shiroa-starlight-0.3.0.tar.gz"
 hash = "sha256-lWsNe1YiIgQ91QQFm+CUwSyaFO/jAU4nkmQ2pFnsafs="
@@ -24550,6 +24917,16 @@ license = [
 ]
 homepage = "https://github.com/VWWVVW/shuxuejuan"
 
+[sicons."16.0.0"]
+url = "https://packages.typst.org/preview/sicons-16.0.0.tar.gz"
+hash = "sha256-IowYo+nUZ0qszGscQsQVHE5HIsLkDE7atG+zus8Cyqk="
+typstDeps = []
+description = "SVG icons for popular brands"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cscnk52/typst-sicons"
+
 [sicons."15.13.0"]
 url = "https://packages.typst.org/preview/sicons-15.13.0.tar.gz"
 hash = "sha256-injvgnY5RDBV5Ni4Y1FM8dicVeYgNoL6nJ8US0Cq6+4="
@@ -24845,6 +25222,40 @@ license = [
 ]
 homepage = "https://gitlab.inria.fr/soliman/inria-touying-theme"
 
+[simple-ntnu-report."0.1.2"]
+url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.2.tar.gz"
+hash = "sha256-iUu2XA/Yr9ioElNlOHxoTKr+VjvVWlYrDq5wBOOmvag="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "icu-datetime_0_2_0",
+    "swank-tex_0_1_0",
+    "zero_0_5_0",
+]
+description = "Shorter academic reports at NTNU in Trondheim"
+license = [
+    "AGPL-3.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/torsteinnh/simple-ntnu-report"
+
+[simple-ntnu-report."0.1.1"]
+url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.1.tar.gz"
+hash = "sha256-V0o/8k+ucsHMrKurxl9xiWqJbj4yxDdodhHlli7J4hE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "icu-datetime_0_2_0",
+    "swank-tex_0_1_0",
+    "zero_0_5_0",
+]
+description = "Shorter academic reports at NTNU in Trondheim"
+license = [
+    "AGPL-3.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/torsteinnh/simple-ntnu-report"
+
 [simple-ntnu-report."0.1.0"]
 url = "https://packages.typst.org/preview/simple-ntnu-report-0.1.0.tar.gz"
 hash = "sha256-nTqMzQDZGzBaFRjEBK3HFJkCy6XQE4w6MoyEKpZaE2E="
@@ -25016,6 +25427,16 @@ license = [
 ]
 homepage = "https://github.com/UtkarshVerma/sleek-university-assignment"
 
+[slydst."0.1.5"]
+url = "https://packages.typst.org/preview/slydst-0.1.5.tar.gz"
+hash = "sha256-koBCXklTJgihnbiIquI0/Gy4qK2oOFHT/bA8vMNnLj0="
+typstDeps = []
+description = "Create simple static slides using standard headings"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/glambrechts/slydst"
+
 [slydst."0.1.4"]
 url = "https://packages.typst.org/preview/slydst-0.1.4.tar.gz"
 hash = "sha256-34VTPaekOfhY1jAt67QmHWHyYcnpv7TcgJMa1xe5pI0="
@@ -25272,21 +25693,6 @@ license = [
 ]
 homepage = "https://github.com/zhinenggongziliaoku/songting-book"
 
-[songting-book."0.0.1"]
-url = "https://packages.typst.org/preview/songting-book-0.0.1.tar.gz"
-hash = "sha256-UwxV6cO5lmhCRSxwe5/+DBeriTX+1qINFdggVswO0Bo="
-typstDeps = [
-    "hydra_0_6_1",
-    "modern-nju-thesis_0_4_0",
-    "numbly_0_1_0",
-    "outrageous_0_4_0",
-]
-description = "Create Chinese-style books effortlessly using markup with built-in styling"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/zhinenggongziliaoku/songting-book"
-
 [sos-ugent-style."0.2.0"]
 url = "https://packages.typst.org/preview/sos-ugent-style-0.2.0.tar.gz"
 hash = "sha256-NgcPW5AsXOFMaALkcrMATJeXK3JZQK4HrwPb/0NbsPg="
@@ -25557,6 +25963,19 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-stack-pointer"
 
+[starter-journal-article."0.5.1"]
+url = "https://packages.typst.org/preview/starter-journal-article-0.5.1.tar.gz"
+hash = "sha256-cUMMm/dfs/ZYNBjRHrwrKmKZlDLG75DxLwWzMj7dWJY="
+typstDeps = [
+    "kouhu_0_2_0",
+    "oxifmt_0_2_1",
+]
+description = "A starter template for journal articles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPDell/typst-starter-journal-article"
+
 [starter-journal-article."0.4.0"]
 url = "https://packages.typst.org/preview/starter-journal-article-0.4.0.tar.gz"
 hash = "sha256-e4Be7W7KlECKwqXtSt7iLeBzmzbTuoQJZvz/v4r6rwQ="
@@ -26343,6 +26762,22 @@ license = [
 ]
 homepage = "https://github.com/DannySeidel/typst-dhbw-template"
 
+[supercharged-hm."0.1.0"]
+url = "https://packages.typst.org/preview/supercharged-hm-0.1.0.tar.gz"
+hash = "sha256-0LzAEIEnBH0uTIrtGsAz8OYT6e5qWZTtZysvsy8qC/4="
+typstDeps = [
+    "codelst_2_0_2",
+    "drafting_0_2_2",
+    "glossarium_0_5_9",
+    "hydra_0_6_2",
+    "linguify_0_4_2",
+]
+description = "Unofficial Template for Munich University of Applied Science (HM"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/FelixSchladt/hm-template"
+
 [svgalpha."0.0.1"]
 url = "https://packages.typst.org/preview/svgalpha-0.0.1.tar.gz"
 hash = "sha256-s7q1MoGZ+rNvXHnqA8iFh3qv7HhIwlM4THW44XGZmO4="
@@ -26981,6 +27416,18 @@ license = [
 ]
 homepage = "https://github.com/tshort/tblr"
 
+[tdtr."0.4.1"]
+url = "https://packages.typst.org/preview/tdtr-0.4.1.tar.gz"
+hash = "sha256-G9rnYvcDedmqMl3NF555mtVDSr6vaCaS+qoymQrx/fQ="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [tdtr."0.4.0"]
 url = "https://packages.typst.org/preview/tdtr-0.4.0.tar.gz"
 hash = "sha256-2SlnFbQgxjC7rUWKdlAp62z38OEXjkqCCUZLajP48NU="
@@ -27137,6 +27584,22 @@ license = [
 ]
 homepage = "https://github.com/pammacdotnet/TFGUF"
 
+[tgm-hit-protocol."0.2.0"]
+url = "https://packages.typst.org/preview/tgm-hit-protocol-0.2.0.tar.gz"
+hash = "sha256-PHqRBHmZrfY70B7GEI41OSJTPauFYf/btQk/CdJLK40="
+typstDeps = [
+    "ccicons_1_0_1",
+    "datify_1_0_0",
+    "glossarium_0_5_9",
+    "linguify_0_4_2",
+    "outrageous_0_4_1",
+]
+description = "Protocol template for students of the HIT department at TGM Wien"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TGM-HIT/typst-protocol"
+
 [tgm-hit-protocol."0.1.0"]
 url = "https://packages.typst.org/preview/tgm-hit-protocol-0.1.0.tar.gz"
 hash = "sha256-nw8It3tBXA2XRhuZm0k5RrWOw0mTiIaDJ74B+NSFu/k="
@@ -27809,6 +28272,16 @@ license = [
 ]
 homepage = "https://github.com/sylvanfranklin/tinyset"
 
+[tiptoe."0.4.0"]
+url = "https://packages.typst.org/preview/tiptoe-0.4.0.tar.gz"
+hash = "sha256-zl7jbgluFcIR2YCmYHM9AeRROJFHyd3gPLdfx0I7jVA="
+typstDeps = []
+description = "Arrows and other marks for lines and paths"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/tiptoe"
+
 [tiptoe."0.3.2"]
 url = "https://packages.typst.org/preview/tiptoe-0.3.2.tar.gz"
 hash = "sha256-IHCEpsHBo+HWzYOYOaXjmvQWz54gIqB0pY9Llbe6Sn4="
@@ -28069,6 +28542,16 @@ license = [
 ]
 homepage = "https://codeberg.org/jianweicheong/toffee-tufte"
 
+[tonguetoquill-usaf-memo."1.0.0"]
+url = "https://packages.typst.org/preview/tonguetoquill-usaf-memo-1.0.0.tar.gz"
+hash = "sha256-mkwig3bJOc9vrJyLOC78yXp+Pez6G6Nyw2RVZbSav6Y="
+typstDeps = []
+description = "Typeset memos that are fully compliant with AFH 33-337 'The Tongue and Quill"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nibsbin/tonguetoquill-usaf-memo"
+
 [tonguetoquill-usaf-memo."0.2.0"]
 url = "https://packages.typst.org/preview/tonguetoquill-usaf-memo-0.2.0.tar.gz"
 hash = "sha256-u6nxMw2KvKiFSXiXupwBuu3f2/kIluTsaMUlIXyH3jU="
@@ -29393,6 +29876,21 @@ license = [
     "MIT",
 ]
 
+[tufted."0.1.0"]
+url = "https://packages.typst.org/preview/tufted-0.1.0.tar.gz"
+hash = "sha256-BcSO41/udgeklcgPfSR0iQYlC9doyRAaEbCgoM06FyM="
+typstDeps = [
+    "citegeist_0_2_0",
+    "cmarker_0_1_7",
+    "lilaq_0_5_0",
+    "mitex_0_2_6",
+]
+description = "Responsive web layout with wide margins, elegant sidenotes, and restrained typography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vsheg/tufted"
+
 [tufted."0.0.1"]
 url = "https://packages.typst.org/preview/tufted-0.0.1.tar.gz"
 hash = "sha256-W+a4ylO6SYFD/URbi2swC3Gaw2XZaSyRq10aMbboYE4="
@@ -29996,6 +30494,16 @@ license = [
 ]
 homepage = "https://github.com/manjavacas/typslides"
 
+[typsy."0.2.1"]
+url = "https://packages.typst.org/preview/typsy-0.2.1.tar.gz"
+hash = "sha256-hume4ASj1gi4ceDD8zcbmdnEoFTc1GUkcCKA03J0Yts="
+typstDeps = []
+description = "Classes/structs, pattern matching, safe counters... and more! Your one-stop library for programming tools not already in core Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/typsy"
+
 [typsy."0.2.0"]
 url = "https://packages.typst.org/preview/typsy-0.2.0.tar.gz"
 hash = "sha256-/8KOodI0vfunokhfnYICUU/vu9KrM4qXNJTEbKUGeuI="
@@ -30448,6 +30956,19 @@ license = [
 ]
 homepage = "https://github.com/islatri/universal-jlu-thesis"
 
+[unofficial-cambridge-polylux-theme."0.0.1"]
+url = "https://packages.typst.org/preview/unofficial-cambridge-polylux-theme-0.0.1.tar.gz"
+hash = "sha256-A3AoCb4MmtXdk3+IzGuJ5bYqMbbQaPtLuZvUeuu9xr0="
+typstDeps = [
+    "fletcher_0_5_8",
+    "mannot_0_3_1",
+    "polylux_0_4_0",
+]
+description = "University of Cambridge theme for Polylux"
+license = [
+    "MIT",
+]
+
 [unofficial-cityu-phd-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/unofficial-cityu-phd-thesis-1.0.0.tar.gz"
 hash = "sha256-KXkCStuhPf5ZuWr4s//mpmjPMA0ftXUE1w5KOMdVNWw="
@@ -30707,6 +31228,16 @@ license = [
 ]
 homepage = "https://github.com/AnsgarLichter/unofficial-hka-thesis"
 
+[unofficial-kth-thesis-proposal."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-kth-thesis-proposal-0.1.0.tar.gz"
+hash = "sha256-NbLE/4DeP+0tSq/FIMYnxlKF0MbG8CFTG0aSjZb5VR8="
+typstDeps = []
+description = "Simple unofficial KTH degree project proposal template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cseas002/kth-thesis-proposal"
+
 [unofficial-sdu-thesis."1.0.0"]
 url = "https://packages.typst.org/preview/unofficial-sdu-thesis-1.0.0.tar.gz"
 hash = "sha256-RnBRBBqyjwEmjw+I7s8ld1fxRxRuwcx/biTDFXZzoJM="
@@ -31415,18 +31946,6 @@ license = [
 ]
 homepage = "https://github.com/elegaanz/vercanard"
 
-[vercanard."1.0.1"]
-url = "https://packages.typst.org/preview/vercanard-1.0.1.tar.gz"
-hash = "sha256-Y4PCYzyy11zXWPDDDdkJsYxCRrIPvp4RlGCe7K0krkk="
-typstDeps = [
-    "vercanard_1_0_0",
-]
-description = "A colorful CV template"
-license = [
-    "GPL-3.0-only",
-]
-homepage = "https://github.com/elegaanz/vercanard"
-
 [vercanard."1.0.0"]
 url = "https://packages.typst.org/preview/vercanard-1.0.0.tar.gz"
 hash = "sha256-DIS6Sf/GNcznHph+LV9Cy5pzOvK7S34Ua+3Cz8twqnI="
@@ -31652,19 +32171,6 @@ license = [
 ]
 homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
 
-[volt-internship-ensea."0.1.2"]
-url = "https://packages.typst.org/preview/volt-internship-ensea-0.1.2.tar.gz"
-hash = "sha256-+i0DVS/3DG4ds6sutcMcO6IPiHgwfh2kMKaVns+irfE="
-typstDeps = [
-    "glossy_0_8_0",
-    "hydra_0_6_2",
-]
-description = "Unofficial template for internship reports at ENSEA, a French engineering school"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
-
 [volt-internship-ensea."0.1.1"]
 url = "https://packages.typst.org/preview/volt-internship-ensea-0.1.1.tar.gz"
 hash = "sha256-hGd+Ta6yhLBkVtLvqefBGrj58uHvL0fKkxRah0WoO8s="
@@ -31919,6 +32425,16 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[wordc."0.1.0"]
+url = "https://packages.typst.org/preview/wordc-0.1.0.tar.gz"
+hash = "sha256-9s1bk/gwK81gdiRKgPeKj6o2D69poUAfSUZ7sd4RMjA="
+typstDeps = []
+description = "Create aesthetic vocabulary and synonym cards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MicDZ/typst-wordc"
+
 [wordometer."0.1.5"]
 url = "https://packages.typst.org/preview/wordometer-0.1.5.tar.gz"
 hash = "sha256-8641l2B26RMq4aNzNnFHjJeTzqH0JD/utjOHnn81RS8="
@@ -32291,6 +32807,16 @@ license = [
 ]
 homepage = "https://github.com/l0uisgrange/zap"
 
+[zebraw."0.6.1"]
+url = "https://packages.typst.org/preview/zebraw-0.6.1.tar.gz"
+hash = "sha256-zixd/XpbcsmSQQjc0dIsivNAOWUWCh+KqB4usGvAeLg="
+typstDeps = []
+description = "A lightweight and fast package for displaying code blocks with line numbers or highlighting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-zebraw"
+
 [zebraw."0.6.0"]
 url = "https://packages.typst.org/preview/zebraw-0.6.0.tar.gz"
 hash = "sha256-hjEQko3FPJ+HhPuOBEl/V6Qc3MLvAB2NSq9QeP1nZ3E="
