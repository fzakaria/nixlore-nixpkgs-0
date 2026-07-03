From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-07-03
Date: Fri, 03 Jul 2026 13:11:04 +0000
Message-ID: <538117.patch.cfe06d0fc1cb@nixpkgs.nixlore.dev>
In-Reply-To: <538117@nixpkgs.nixlore.dev>
References: <538117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538117/commits/cfe06d0fc1cb6401912e26359886390a124ce7ad
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match the Typst Universe as of 2026-07-03, at commit f4b65c3d2da734f78019866481b9d61f76377879.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages Data source: typst/packages@f4b65c3.
- Nixpkgs Upstream reference: NixOS/nixpkgs@d114360
---
 .../typst/typst-packages-from-universe.toml   | 4099 +++++++++++++++++
 1 file changed, 4099 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 9f4ec4eaa061..b9366c5a93d7 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -28,6 +28,16 @@ license = [
 ]
 homepage = "https://github.com/cwimpy/ab-annotate"
 
+[abbr."0.3.1"]
+url = "https://packages.typst.org/preview/abbr-0.3.1.tar.gz"
+hash = "sha256-SvRTY4MGdRwJzpqIvSNaS9qbsYKdAbQqukoF6+MFBC8="
+typstDeps = []
+description = "An Abbreviations package"
+license = [
+    "MIT",
+]
+homepage = "https://git.sr.ht/~slowjo/typst-abbr"
+
 [abbr."0.3.0"]
 url = "https://packages.typst.org/preview/abbr-0.3.0.tar.gz"
 hash = "sha256-O8LntWQhCu6yWAJu9Gp/rz3Q/e6cOqesmYkICut/G38="
@@ -124,6 +134,18 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/ifacconf-typst"
 
+[abntyp."0.1.5"]
+url = "https://packages.typst.org/preview/abntyp-0.1.5.tar.gz"
+hash = "sha256-wQbyR43xs8379jb4gyTxnvLx3WdPqpz82c/zfBC/QYM="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
 [abntyp."0.1.3"]
 url = "https://packages.typst.org/preview/abntyp-0.1.3.tar.gz"
 hash = "sha256-clYt7+R3tHVbmprFD7So0DgSuX9eLO/w0r/YVw7FPUo="
@@ -242,6 +264,22 @@ license = [
 ]
 homepage = "https://github.com/whliao5am/acadennial-cv-typst-template"
 
+[accelerated-jacow."0.14.1"]
+url = "https://packages.typst.org/preview/accelerated-jacow-0.14.1.tar.gz"
+hash = "sha256-eLjtiAPLyBFbY3rmGtzzwr6vbUA6SZyPsJy00yIArTk="
+typstDeps = [
+    "glossy_0_7_0",
+    "lilaq_0_6_0",
+    "physica_0_9_8",
+    "unify_0_8_1",
+]
+description = "Paper template for conference proceedings in accelerator physics"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/accelerated-jacow/"
+
 [accelerated-jacow."0.14.0"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.14.0.tar.gz"
 hash = "sha256-Lq9oWMItaB25qqDZiukAOJTCz/kpkci10JE8NN4Deas="
@@ -564,6 +602,18 @@ license = [
 ]
 homepage = "https://github.com/gauravmm/typst-iso-7000"
 
+[admon-blk."0.1.0"]
+url = "https://packages.typst.org/preview/admon-blk-0.1.0.tar.gz"
+hash = "sha256-SHk0D3L3ASxa1sNLZKkoMA71ge2qUY0VSwqgAqEEYeQ="
+typstDeps = [
+    "fontawesome_0_6_1",
+]
+description = "Adds Admonition blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/glerbret/admon-blk"
+
 [aero-check."0.1.1"]
 url = "https://packages.typst.org/preview/aero-check-0.1.1.tar.gz"
 hash = "sha256-rf9pPBnsXdxLW9r7iePL7VU61JP05g1m9L1Q6rsdmZQ="
@@ -584,6 +634,17 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/Typst-checklist-template"
 
+[aero-dhbw."0.2.0"]
+url = "https://packages.typst.org/preview/aero-dhbw-0.2.0.tar.gz"
+hash = "sha256-QeQBBRzFwhqVU3BqZLM/1hLH7klcvbimKiGzXVh9tRs="
+typstDeps = [
+    "glossy_0_9_1",
+]
+description = "Template for TX000 papers at DHBW Ravensburg"
+license = [
+    "MIT",
+]
+
 [aero-dhbw."0.1.1"]
 url = "https://packages.typst.org/preview/aero-dhbw-0.1.1.tar.gz"
 hash = "sha256-UaRshmrAOdSMe3m9MO7SuDqSHkQFXr+ngLy+aRK3n70="
@@ -749,6 +810,30 @@ license = [
 ]
 homepage = "https://github.com/SimonBure/akatable"
 
+[alchemist."0.2.0"]
+url = "https://packages.typst.org/preview/alchemist-0.2.0.tar.gz"
+hash = "sha256-PpzBoxeAeDEkjJGG3HRJzny/plqTQb/t4N0UBJbLYTw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A package to render skeletal formulas using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/alchemist"
+
+[alchemist."0.1.10"]
+url = "https://packages.typst.org/preview/alchemist-0.1.10.tar.gz"
+hash = "sha256-mvYosSdI9fHonHodgAj6GuOllrlRZxLWd8IekTY7J0Y="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package to render skeletal formulas using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/alchemist"
+
 [alchemist."0.1.9"]
 url = "https://packages.typst.org/preview/alchemist-0.1.9.tar.gz"
 hash = "sha256-bWNGcV9An7t5OhjbXENg8BjtZOPPVayQngokIz7qKkk="
@@ -870,6 +955,20 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/alchemist"
 
+[alertoni."1.0.0"]
+url = "https://packages.typst.org/preview/alertoni-1.0.0.tar.gz"
+hash = "sha256-H9xhztGkLW7ux+u6cwqJrLmV5LUza0Vvw4snhq49BA4="
+typstDeps = [
+    "shadowed_0_3_0",
+    "tableau-icons_0_344_0",
+    "tidy_0_4_3",
+]
+description = "A package for callouts/alerts/alert boxes with support for custom styles & types"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-alertoni"
+
 [alexandria."0.2.2"]
 url = "https://packages.typst.org/preview/alexandria-0.2.2.tar.gz"
 hash = "sha256-clsmCK//tcdWUeEOqQl+yyDdRONN6JWF23ZaUeOg5IM="
@@ -1126,6 +1225,20 @@ license = [
 ]
 homepage = "https://github.com/Raunak12775/aloecius-aip"
 
+[altacv."1.5.0"]
+url = "https://packages.typst.org/preview/altacv-1.5.0.tar.gz"
+hash = "sha256-9mT79OTp47a0grwQeP2gUU9t3qVh1MB+TzOhSERpL+Q="
+typstDeps = [
+    "fontawesome_0_6_1",
+    "gairm-import_0_8_1",
+    "zebra_0_1_0",
+]
+description = "Curriculum vitae driven by a JSON Resume-style data dict"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/alta-typst"
+
 [alterlang."1.0.0"]
 url = "https://packages.typst.org/preview/alterlang-1.0.0.tar.gz"
 hash = "sha256-5FmtkZaDePj9DjPqYdMdmzWdjMVM4CNm6NtuxS5Xrks="
@@ -1237,6 +1350,18 @@ license = [
     "MIT",
 ]
 
+[ankify."0.1.0"]
+url = "https://packages.typst.org/preview/ankify-0.1.0.tar.gz"
+hash = "sha256-sbSV4jvc6VVeLIe8j/knpNJ1Z8R426bXqnpUTX38icY="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "Generate and sync Anki flashcards from your Typst documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nvlang/ankify"
+
 [anr-aapg-fanmade."0.1.0"]
 url = "https://packages.typst.org/preview/anr-aapg-fanmade-0.1.0.tar.gz"
 hash = "sha256-wUiQczOQwvzZtXHd6uPuezMRyuF6mXQEYWs6TBtmBn0="
@@ -1247,6 +1372,26 @@ license = [
 ]
 homepage = "https://gitlab.com/gasche/anr-aapg-fanmade-typst-template/"
 
+[ansi-render."0.9.1"]
+url = "https://packages.typst.org/preview/ansi-render-0.9.1.tar.gz"
+hash = "sha256-f0AG5ligVnMTLI837yqiKgAcxZW9i17VuOKvfss0vss="
+typstDeps = []
+description = "provides a simple way to render text with ANSI escape sequences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/8LWXpg/typst-ansi-render"
+
+[ansi-render."0.9.0"]
+url = "https://packages.typst.org/preview/ansi-render-0.9.0.tar.gz"
+hash = "sha256-SfVb7o7VaR/MnBZCObvc57zl3BUcwlR1HqXJMwoj1gE="
+typstDeps = []
+description = "provides a simple way to render text with ANSI escape sequences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/8LWXpg/typst-ansi-render"
+
 [ansi-render."0.8.0"]
 url = "https://packages.typst.org/preview/ansi-render-0.8.0.tar.gz"
 hash = "sha256-JAtWsp1lvhY+J9OIf5x+4ihEN2kcCoXg2R5HFI9r0nY="
@@ -1618,6 +1763,30 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[approximate-acmsmall."0.2.0"]
+url = "https://packages.typst.org/preview/approximate-acmsmall-0.2.0.tar.gz"
+hash = "sha256-+lRXEzmDpXAdKXdGnJ5stWL+5IJPXFRbKLqSWJYO67w="
+typstDeps = [
+    "bullseye_0_1_0",
+]
+description = "An imitation of the 'acmart' LaTeX document class from ACM, with the 'acmsmall' option"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/gasche/approximate-acmsmall-typst-template"
+
+[approximate-acmsmall."0.1.0"]
+url = "https://packages.typst.org/preview/approximate-acmsmall-0.1.0.tar.gz"
+hash = "sha256-7a9kEfKYQR6woqdQobhy2Xdohlc9T8zOtp7ZPHhE8fs="
+typstDeps = [
+    "bullseye_0_1_0",
+]
+description = "An imitation of the 'acmart' LaTeX document class from ACM, with the 'acmsmall' option"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/gasche/approximate-acmsmall-typst-template"
+
 [arborly."0.3.3"]
 url = "https://packages.typst.org/preview/arborly-0.3.3.tar.gz"
 hash = "sha256-/zBYHcjZ9l9UbwY+kkqSY5jD6FiLiTC19d1cVQX0eAM="
@@ -1702,6 +1871,18 @@ license = [
 ]
 homepage = "https://github.com/pearcebasmanm/arborly"
 
+[arch-plotter."0.2.0"]
+url = "https://packages.typst.org/preview/arch-plotter-0.2.0.tar.gz"
+hash = "sha256-mROSGTe8VTIDlKOuk4ygrHzpREGOuK7DZoNWBCVs4+k="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A parametric 2D CAD and land surveying engine for architectural drafting, built on CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/amitsinghg1/arch-plotter"
+
 [arch-plotter."0.1.0"]
 url = "https://packages.typst.org/preview/arch-plotter-0.1.0.tar.gz"
 hash = "sha256-JjitUWARsttvyDTrgtyNB0EDND4R9U7O9GA0WWUMlk8="
@@ -1877,6 +2058,16 @@ license = [
 ]
 homepage = "https://github.com/AnvarAtayev/astro"
 
+[athena-tu-darmstadt-exercise."0.3.0"]
+url = "https://packages.typst.org/preview/athena-tu-darmstadt-exercise-0.3.0.tar.gz"
+hash = "sha256-AJZ7qtMbxY8fDzFahBCo1sJDKuvb9FqCHLtk9NZrSkw="
+typstDeps = []
+description = "Exercise template for TU Darmstadt (Technische Universität Darmstadt"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tuda-typst/tuda-typst-templates"
+
 [athena-tu-darmstadt-exercise."0.2.0"]
 url = "https://packages.typst.org/preview/athena-tu-darmstadt-exercise-0.2.0.tar.gz"
 hash = "sha256-dtDAL9DwtJStoXylWkSWIfYJcV24lB5kw9fC9YXwJME="
@@ -1985,6 +2176,15 @@ license = [
 ]
 homepage = "https://github.com/manemajef/typst-auto-lang"
 
+[auto-bihua."0.1.0"]
+url = "https://packages.typst.org/preview/auto-bihua-0.1.0.tar.gz"
+hash = "sha256-0r29S4af1939qQP1kBIK3TzghKHAUo8RO859IfbXQNs="
+typstDeps = []
+description = "Stroke count, stroke order, and stroke-based sort for Chinese characters"
+license = [
+    "MIT",
+]
+
 [auto-canto."0.2.3"]
 url = "https://packages.typst.org/preview/auto-canto-0.2.3.tar.gz"
 hash = "sha256-/Dd0lzYAO9eyBEpCPFz8iwJRU33iVTXu7dj6mOgtu0Y="
@@ -2602,6 +2802,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-based"
 
+[basho."0.1.0"]
+url = "https://packages.typst.org/preview/basho-0.1.0.tar.gz"
+hash = "sha256-21yRPKLeLrQv0zu9nx8lY6GoiUeuRGA7ZOKAPShCdW4="
+typstDeps = []
+description = "Render vertical Japanese text (tategaki"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KoyaTofu42/typst-basho"
+
 [basic-academic-letter."0.2.0"]
 url = "https://packages.typst.org/preview/basic-academic-letter-0.2.0.tar.gz"
 hash = "sha256-WxChp5dF4sal0MsHS2tVSigMA5mayTq66hzVsDUq6F0="
@@ -2654,6 +2864,18 @@ license = [
 ]
 homepage = "https://codeberg.org/GrossKahn/basic-typst-postcard-template"
 
+[basic-report."0.5.0"]
+url = "https://packages.typst.org/preview/basic-report-0.5.0.tar.gz"
+hash = "sha256-p4MBWJspVShuqp3oJoNvEVyG47Pk1EFCqEYLwXc54fM="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "A simple template for reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/basic-report-typst-template"
+
 [basic-report."0.4.0"]
 url = "https://packages.typst.org/preview/basic-report-0.4.0.tar.gz"
 hash = "sha256-t37OUsuPiQNpr0u9C59j5ptUy7Q5yp6ClOB5Hnnxqlc="
@@ -2908,6 +3130,16 @@ license = [
 ]
 homepage = "https://github.com/Tikitikitikidesuka/typst-upm-report"
 
+[beautiframe."0.3.0"]
+url = "https://packages.typst.org/preview/beautiframe-0.3.0.tar.gz"
+hash = "sha256-qbP+FBj/cxgjPTgrFCJF1Wg7jgOtDvlNoUqiIfWjsXQ="
+typstDeps = []
+description = "Beautiful theorem-like environments for Typst with 9 styles and French math preset"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautiframe"
+
 [beautiframe."0.1.0"]
 url = "https://packages.typst.org/preview/beautiframe-0.1.0.tar.gz"
 hash = "sha256-iPDcvqgkb8SyAUjGqbgAzNVeT/WIVH2poMH2JbZhXMY="
@@ -2928,6 +3160,36 @@ license = [
 ]
 homepage = "https://github.com/judgeNotFound/beautiful-abs"
 
+[beautitled."0.2.7"]
+url = "https://packages.typst.org/preview/beautitled-0.2.7.tar.gz"
+hash = "sha256-j+uWUfKIBPzR2Qm82r9IqY6osLEqNlWyJxilKylY7Mg="
+typstDeps = []
+description = "Beautiful title styling for documents with 19 distinctive print-friendly themes for chapters, sections, and table of contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautitled"
+
+[beautitled."0.2.6"]
+url = "https://packages.typst.org/preview/beautitled-0.2.6.tar.gz"
+hash = "sha256-xOmOpv0MhaBp2NNX6BwDpN2IL+Za9fjHaGuM0wQmF98="
+typstDeps = []
+description = "Beautiful title styling for documents with 19 distinctive print-friendly themes for chapters, sections, and table of contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautitled"
+
+[beautitled."0.2.0"]
+url = "https://packages.typst.org/preview/beautitled-0.2.0.tar.gz"
+hash = "sha256-T3gHn2dAd6GrCamB+c0CQnRfvcbcunDdULKTzO27SEo="
+typstDeps = []
+description = "Beautiful title styling for documents with 19 distinctive print-friendly themes for chapters, sections, and table of contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautitled"
+
 [beautitled."0.1.0"]
 url = "https://packages.typst.org/preview/beautitled-0.1.0.tar.gz"
 hash = "sha256-IeCkQhS6t+9cu3gaUpuJaWnG1PjPp0vq/zvAt3qe+uA="
@@ -2996,6 +3258,46 @@ license = [
 ]
 homepage = "https://github.com/Nasenbaer39/benplate"
 
+[bhs-school-bundle."0.3.0"]
+url = "https://packages.typst.org/preview/bhs-school-bundle-0.3.0.tar.gz"
+hash = "sha256-IfAONCfpzsuxlK0eHO3qdajbp4nOUqO+ymWu7u785Cs="
+typstDeps = [
+    "mmdr_0_2_2",
+]
+description = "Professional thesis template for vocational high schools in Austria following formal requirements of HAK/HAS and Kolleg Imst (Austria), easily customizable for other schools. The Template contains necassary headlines and examples for images, tables, citations, etc"
+license = [
+    "MIT",
+]
+
+[bhs-school-bundle."0.2.0"]
+url = "https://packages.typst.org/preview/bhs-school-bundle-0.2.0.tar.gz"
+hash = "sha256-nQGCvmVyePfyz4X44WSodNHi1/0/4MUUlrNvFrxHEkM="
+typstDeps = []
+description = "Professional thesis template for HAK/HAS and Kolleg Imst (Austria) following formal requirements, easily customizable for other schools"
+license = [
+    "MIT",
+]
+
+[biaoge."0.1.1"]
+url = "https://packages.typst.org/preview/biaoge-0.1.1.tar.gz"
+hash = "sha256-dVPjDvCoUQCU6UzqHTVYu80ndyN63EYxoBeMjZT6ynU="
+typstDeps = []
+description = "表哥 — Table toolkit for CSV grouping, cell merging, column splitting, and summary tables"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-biaoge"
+
+[biaoge."0.1.0"]
+url = "https://packages.typst.org/preview/biaoge-0.1.0.tar.gz"
+hash = "sha256-sE/FhxrMZjDulRnhR+yI0KCID0NblpsY8d7bQtY71Qs="
+typstDeps = []
+description = "表哥 — Table toolkit for CSV grouping, cell merging, column splitting, and summary tables"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/typst-biaoge"
+
 [biceps."0.0.1"]
 url = "https://packages.typst.org/preview/biceps-0.0.1.tar.gz"
 hash = "sha256-w72oSOKuw72q7hK5mF78nwRsWVnI/mAXQvFWtdp89KM="
@@ -3109,6 +3411,15 @@ license = [
 ]
 homepage = "https://github.com/garethwebber/business-report"
 
+[black-angular-frame."0.1.0"]
+url = "https://packages.typst.org/preview/black-angular-frame-0.1.0.tar.gz"
+hash = "sha256-uKeMIFv7qvGGhxhLFkUWgaiAHjWI2RVZaqC91ufr+8U="
+typstDeps = []
+description = "Formal academic slide decks"
+license = [
+    "MIT",
+]
+
 [blind-cvpr."0.7.0"]
 url = "https://packages.typst.org/preview/blind-cvpr-0.7.0.tar.gz"
 hash = "sha256-yfKFWeV6ptz2c8S9KxpfS9GRPwvxoYUfq6kORUDx3KE="
@@ -3250,6 +3561,18 @@ license = [
 ]
 homepage = "https://github.com/daleione/blockcell"
 
+[blockst."0.2.1"]
+url = "https://packages.typst.org/preview/blockst-0.2.1.tar.gz"
+hash = "sha256-7wufSSdzfR6fGlFrORDuqFyaf670Ae2j/um0W94mKu0="
+typstDeps = [
+    "manifesto_0_2_0",
+]
+description = "Render Scratch-style blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
 [blockst."0.2.0"]
 url = "https://packages.typst.org/preview/blockst-0.2.0.tar.gz"
 hash = "sha256-CPJfG++y2NXbdFRsMxjE2MyGjywVd4CpP9NCnVTONc0="
@@ -3503,6 +3826,42 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."4.0.1"]
+url = "https://packages.typst.org/preview/bookly-4.0.1.tar.gz"
+hash = "sha256-PiIYSw+Ih7Kkc4774BGBvUWKNH02T3jZGaXCaVNcYj0="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."4.0.0"]
+url = "https://packages.typst.org/preview/bookly-4.0.0.tar.gz"
+hash = "sha256-MMoE0T19B7GsPQgir059EGxpMLMZK7ZMZiEvGuW6HDw="
+typstDeps = [
+    "equate_0_3_3",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "A clean, customizable template for writing and publishing structured books with front matter, chapters, and consistent styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [bookly."3.1.1"]
 url = "https://packages.typst.org/preview/bookly-3.1.1.tar.gz"
 hash = "sha256-Vn6lpfnmposJzEpMph/Ev9KfiBELfTrAD23V51fLXzE="
@@ -3841,6 +4200,16 @@ license = [
 ]
 homepage = "https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z3bYXx6FurPtAURke7sUV8ktrtFNt"
 
+[briefs."0.3.0"]
+url = "https://packages.typst.org/preview/briefs-0.3.0.tar.gz"
+hash = "sha256-KwcoVABAl6yLHCyEtqeOYIOm/dEKcrbwkDQbpbGXHXQ="
+typstDeps = []
+description = "A simple template for letters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tndrle/briefs"
+
 [briefs."0.2.0"]
 url = "https://packages.typst.org/preview/briefs-0.2.0.tar.gz"
 hash = "sha256-HjWI3xDSscORV+M81lWVk2HrxjMShFRdle7wCK45Y78="
@@ -4096,6 +4465,15 @@ license = [
 ]
 homepage = "https://github.com/hzkonor/bubble-template"
 
+[bubble-sysu."0.1.0"]
+url = "https://packages.typst.org/preview/bubble-sysu-0.1.0.tar.gz"
+hash = "sha256-AL3mLJ5ChImThx8ZGAJfA4NBkD0pDTWS5rd8uSagRpc="
+typstDeps = []
+description = "Reports at Sun Yat-Sen University"
+license = [
+    "MIT-0",
+]
+
 [bubble-zju."0.1.0"]
 url = "https://packages.typst.org/preview/bubble-zju-0.1.0.tar.gz"
 hash = "sha256-AjBPrxEEk6OhhyFkXEBkXNobhWf1QzfR7xrrN8N3XHQ="
@@ -4109,6 +4487,26 @@ license = [
 ]
 homepage = "https://github.com/inuEbisu/bubble-zju"
 
+[bulb."0.2.1"]
+url = "https://packages.typst.org/preview/bulb-0.2.1.tar.gz"
+hash = "sha256-IUTeL0NnS7dlBe/L4idLw94186WOYQ8WxbpvnDANU7Y="
+typstDeps = []
+description = "Image dithering plugin, powered by WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mielpeeters/bulb-typst"
+
+[bulb."0.2.0"]
+url = "https://packages.typst.org/preview/bulb-0.2.0.tar.gz"
+hash = "sha256-GvjJFX9VwdS9HwAjNXCjBkGITh+q7hSq6MZaLv1a00Q="
+typstDeps = []
+description = "Image dithering plugin, powered by WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mielpeeters/bulb-typst"
+
 [bulb."0.1.0"]
 url = "https://packages.typst.org/preview/bulb-0.1.0.tar.gz"
 hash = "sha256-ceMswzauGRrkhprhNQvixgNbplfskvNFMbWIKqdxmJg="
@@ -4189,6 +4587,32 @@ license = [
 ]
 homepage = "https://github.com/DJDuque/bye-ubc"
 
+[bypst."0.4.0"]
+url = "https://packages.typst.org/preview/bypst-0.4.0.tar.gz"
+hash = "sha256-LO9dL4QnGJC0XCKMf46D48DJPa/b1PGxkxsvLl4ahOo="
+typstDeps = [
+    "codetastic_0_2_2",
+    "touying_0_7_4",
+]
+description = "Create BIPS-branded academic presentations with Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bips-hb/bips-typst"
+
+[bypst."0.3.0"]
+url = "https://packages.typst.org/preview/bypst-0.3.0.tar.gz"
+hash = "sha256-9T8vc8e9gjXiz7KlSNeC9ptIWICDOHF/2415WzXVUq0="
+typstDeps = [
+    "codetastic_0_2_2",
+    "touying_0_7_3",
+]
+description = "Create BIPS-branded academic presentations with Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bips-hb/bips-typst"
+
 [bypst."0.2.0"]
 url = "https://packages.typst.org/preview/bypst-0.2.0.tar.gz"
 hash = "sha256-gIIAxWTrfEBV12RY6YMtqH1+dybMk8jqwPMP71ZTjPY="
@@ -4345,6 +4769,26 @@ license = [
 ]
 homepage = "https://github.com/cu1ch3n/caidan"
 
+[calendaring."0.1.0"]
+url = "https://packages.typst.org/preview/calendaring-0.1.0.tar.gz"
+hash = "sha256-5EowObkFy0jBHI2Q+8RZLE2sMeIIqGDR2JSccX1SnM4="
+typstDeps = []
+description = "Lay out month calendar grids from a year and month"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TAJD/calendaring"
+
+[calepin."0.0.1"]
+url = "https://packages.typst.org/preview/calepin-0.0.1.tar.gz"
+hash = "sha256-W81to8aoLmCYjPucu2XVW/XcSYVTmzypwcTqsLI/cx4="
+typstDeps = []
+description = "Write computational notebooks with executable code chunks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vincentarelbundock/calepin"
+
 [caletz."0.1.0"]
 url = "https://packages.typst.org/preview/caletz-0.1.0.tar.gz"
 hash = "sha256-rrUpyTzDJl9ut6klrD1JIpujzG2WOzusY2uCT869ICw="
@@ -4496,6 +4940,16 @@ license = [
 ]
 homepage = "https://github.com/YHan228/calmly-touying"
 
+[campanile."0.1.0"]
+url = "https://packages.typst.org/preview/campanile-0.1.0.tar.gz"
+hash = "sha256-KR16C9vmwcjp7AYidWTIDQyA72QxjJNDPozJPss34/M="
+typstDeps = []
+description = "Master's thesis and PhD dissertation at UC Berkeley (Unofficial"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/buggy213/campanile"
+
 [canonical-nthu-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/canonical-nthu-thesis-0.2.0.tar.gz"
 hash = "sha256-W58iv2XIWSUmMSjNzrW8fV0ZwDvaGZ4StHM3kEmMUW4="
@@ -4526,6 +4980,18 @@ license = [
 ]
 homepage = "https://github.com/VincentTam/pycantonese-parser"
 
+[cap-able."0.1.1"]
+url = "https://packages.typst.org/preview/cap-able-0.1.1.tar.gz"
+hash = "sha256-a6YeNLDeVfmYF38PGiMKASq/JszPMcJUrhf91oxcRBw="
+typstDeps = [
+    "tablem_0_3_0",
+]
+description = "Professional three-line tables and figures with bilingual captions, continued tables/figures, subfigures, and 25+ language support for academic documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-cap-able"
+
 [cap-able."0.1.0"]
 url = "https://packages.typst.org/preview/cap-able-0.1.0.tar.gz"
 hash = "sha256-HYKhutXlxFYdkSu5+BpynmyaUnNWCx2emHWRDc8ARmg="
@@ -4614,6 +5080,19 @@ license = [
 ]
 homepage = "https://github.com/jiang131072/casual-szu-report"
 
+[catiche."0.1.0"]
+url = "https://packages.typst.org/preview/catiche-0.1.0.tar.gz"
+hash = "sha256-w6odvmwn4ouT7Vx4A1kWg47eob1Xlv/dz85SZM9jjv8="
+typstDeps = [
+    "glossarium_0_5_10",
+    "transl_0_2_0",
+]
+description = "Unofficial template for University of Lille internship reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gzordrai/catiche"
+
 [catppuccin."1.1.0"]
 url = "https://packages.typst.org/preview/catppuccin-1.1.0.tar.gz"
 hash = "sha256-RObfMMr+Y1ETiNgGaULQND4AAFLRyzCrwleuWs18dmk="
@@ -4724,6 +5203,30 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/cetramed-polylux"
 
+[cetz."0.5.2"]
+url = "https://packages.typst.org/preview/cetz-0.5.2.tar.gz"
+hash = "sha256-UV6cirE61a8MOthqdcT9daKHawncARq7sHi7b46M0CM="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Drawing with Typst made easy, providing an API inspired by TikZ and Processing"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz"
+
+[cetz."0.5.1"]
+url = "https://packages.typst.org/preview/cetz-0.5.1.tar.gz"
+hash = "sha256-qqYcK/qrjU0T1X2+1g0CZHbzB3L5QVefmiL+XSyuCrY="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Drawing with Typst made easy, providing an API inspired by TikZ and Processing"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz"
+
 [cetz."0.5.0"]
 url = "https://packages.typst.org/preview/cetz-0.5.0.tar.gz"
 hash = "sha256-PYN6oSrgLX6S1WKAI8AiSnrkIzMom7POFNFKMcdcJaY="
@@ -4920,6 +5423,18 @@ license = [
 ]
 homepage = "https://github.com/johannes-wolf/typst-canvas"
 
+[cetz-plot."0.1.4"]
+url = "https://packages.typst.org/preview/cetz-plot-0.1.4.tar.gz"
+hash = "sha256-KqqWc7CRaLL3LioE87y20Uw6wj4pvM//tWhjbHb9jS8="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Plotting module for CeTZ"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz-plot"
+
 [cetz-plot."0.1.3"]
 url = "https://packages.typst.org/preview/cetz-plot-0.1.3.tar.gz"
 hash = "sha256-xBGfCTiSkHyVcP4WFYj2kfIbowA8YEuHFe18oSg9LDY="
@@ -4968,6 +5483,18 @@ license = [
 ]
 homepage = "https://github.com/cetz-package/cetz-plot"
 
+[cetz-venn."0.2.0"]
+url = "https://packages.typst.org/preview/cetz-venn-0.2.0.tar.gz"
+hash = "sha256-nOy6Ndg6ofJaqWmGDqJh3C7OVDNGPaagRjdoejVWtN0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "CeTZ library for drawing venn diagrams for two or three sets"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/johannes-wolf/cetz-venn"
+
 [cetz-venn."0.1.4"]
 url = "https://packages.typst.org/preview/cetz-venn-0.1.4.tar.gz"
 hash = "sha256-opsDdUB3F5mpo3185Zyt20bCT0Qb/t8zWRg+PFa/Xk4="
@@ -5268,6 +5795,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/typst-chem-par"
 
+[chemformula."0.1.3"]
+url = "https://packages.typst.org/preview/chemformula-0.1.3.tar.gz"
+hash = "sha256-/OczRyPuagTEWLSU94eUhGWMgiCkPok+Cw1qKGarpck="
+typstDeps = []
+description = "Extensible chemical formula formatter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/chemformula"
+
 [chemformula."0.1.2"]
 url = "https://packages.typst.org/preview/chemformula-0.1.2.tar.gz"
 hash = "sha256-ThOic6g0s6qEf0VGIvF6cG+9iMVTyMBFlKkq0qdZvCY="
@@ -5312,6 +5849,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/chemicoms-paper"
 
+[cheq."0.4.0"]
+url = "https://packages.typst.org/preview/cheq-0.4.0.tar.gz"
+hash = "sha256-fHTSMP4WSXOISc4TS09LFYDUp40+WAhoXiF4tn3qfhY="
+typstDeps = []
+description = "Write markdown-like checklist easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OrangeX4/typst-cheq"
+
 [cheq."0.3.1"]
 url = "https://packages.typst.org/preview/cheq-0.3.1.tar.gz"
 hash = "sha256-ZvBXeudBgoDhLcRfLiQO1WyDZylvXzNxQe66qsqVNB8="
@@ -5455,6 +6002,18 @@ license = [
 ]
 homepage = "https://github.com/skyzh/chicv"
 
+[chicv-ripoff."1.1.4"]
+url = "https://packages.typst.org/preview/chicv-ripoff-1.1.4.tar.gz"
+hash = "sha256-zWdOz7K1zty6KSOzAX7L3cQCsMDoI43FSMNPpP1k++4="
+typstDeps = [
+    "fontawesome_0_6_2",
+]
+description = "Minimal, customizable CVs with compact entries"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/matchy233/typst-chi-cv-template"
+
 [chomp."0.1.0"]
 url = "https://packages.typst.org/preview/chomp-0.1.0.tar.gz"
 hash = "sha256-wNy3ZZV0+ho1T8yyrL5BM/9NFIoJDioMWowz+73fUWk="
@@ -5859,6 +6418,16 @@ license = [
 ]
 homepage = "https://github.com/retroflexivity/typst-citesugar"
 
+[citrus."0.2.1"]
+url = "https://packages.typst.org/preview/citrus-0.2.1.tar.gz"
+hash = "sha256-IdiIlNh/Jcrs84peZb1R1YgO5lZVVzqEUyViMzITvfE="
+typstDeps = []
+description = "Fresh citations — format bibliographies with standard CSL styles, plus CSL-M support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/citeproc-typst"
+
 [citrus."0.2.0"]
 url = "https://packages.typst.org/preview/citrus-0.2.0.tar.gz"
 hash = "sha256-jzBMbowfUkrjBySGw9MmZpUGASq6tqvvB5q8aXd0kQQ="
@@ -5879,6 +6448,16 @@ license = [
 ]
 homepage = "https://github.com/pku-typst/citeproc-typst"
 
+[cjk-spacer."0.2.1"]
+url = "https://packages.typst.org/preview/cjk-spacer-0.2.1.tar.gz"
+hash = "sha256-sWVOY7+7eO2+yCSonLmRliAmJuTOeYeNzacaMahFDuQ="
+typstDeps = []
+description = "Improves spacing between characters when typesetting Japanese (CJK characters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/cjk-spacer"
+
 [cjk-spacer."0.2.0"]
 url = "https://packages.typst.org/preview/cjk-spacer-0.2.0.tar.gz"
 hash = "sha256-6vZi4AOIBDBg/MtB4zlD8RtqMLR4HjEk4iicXPRhFtU="
@@ -6291,6 +6870,23 @@ license = [
 ]
 homepage = "https://git.thebread.dev/thebreadcompany/clean-barm"
 
+[clean-cnam-template."1.6.6"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.6.6.tar.gz"
+hash = "sha256-m6G3iwxgKFk5lgGxeFvGJMuIaVqf442DPwOO5NmXUiE="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+    "linguify_0_5_0",
+    "orchid_0_1_0",
+]
+description = "A modular and organized template for creating professional documents using CNAM branding and styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TomPlanche/clean-cnam-template"
+
 [clean-cnam-template."1.6.4"]
 url = "https://packages.typst.org/preview/clean-cnam-template-1.6.4.tar.gz"
 hash = "sha256-34CKrY9mkuYN3ewmWW75W//OV/AHIPpV38m36Vb+ASw="
@@ -6413,6 +7009,20 @@ license = [
 ]
 homepage = "https://github.com/TomPlanche/clean-cnam-template"
 
+[clean-dhbw."0.5.0"]
+url = "https://packages.typst.org/preview/clean-dhbw-0.5.0.tar.gz"
+hash = "sha256-tx5RLraOj+CQXMAnXxUL+WQcKIMymNldv9N/r8iBmFc="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_2",
+]
+description = "A Typst Template for DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
+
 [clean-dhbw."0.4.0"]
 url = "https://packages.typst.org/preview/clean-dhbw-0.4.0.tar.gz"
 hash = "sha256-YuKtATVD96E7qU0rQSgjacpRdY4l/joGiCLMetdafX4="
@@ -6661,6 +7271,20 @@ license = [
 ]
 homepage = "https://github.com/testspieler09/clean-hwr-template"
 
+[clean-math-paper."0.2.7"]
+url = "https://packages.typst.org/preview/clean-math-paper-0.2.7.tar.gz"
+hash = "sha256-uUEhyGLPFGUjMKeTxzUxtRcvix5ObNS7a+M4bUOUUMk="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "i-figured_0_2_4",
+    "rich-counters_0_2_2",
+]
+description = "A simple and good looking template for mathematical papers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JoshuaLampert/clean-math-paper"
+
 [clean-math-paper."0.2.6"]
 url = "https://packages.typst.org/preview/clean-math-paper-0.2.6.tar.gz"
 hash = "sha256-dIf5FE7Rqt564CI+YqUT94zeEX3oDei58YqKM5u9gdE="
@@ -6879,6 +7503,20 @@ license = [
 ]
 homepage = "https://github.com/sebaseb98/clean-math-thesis"
 
+[clean-othaw."0.3.5"]
+url = "https://packages.typst.org/preview/clean-othaw-0.3.5.tar.gz"
+hash = "sha256-s9Z8RY6FKA6GhVzrBx3dGhXW1eqjesNtxEU0eCAG2qA="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_6",
+    "hydra_0_6_1",
+]
+description = "Thesis at OTH Amberg-Weiden"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/ruebe5w/clean-othaw"
+
 [clean-othaw."0.3.4"]
 url = "https://packages.typst.org/preview/clean-othaw-0.3.4.tar.gz"
 hash = "sha256-NJU8fIQovZDPNajUPygO5WDA35/jD0xQs+QuIVQhX14="
@@ -7123,6 +7761,16 @@ license = [
 ]
 homepage = "https://gitlab.com/hartang/typst/cloudy"
 
+[cmarker."0.1.9"]
+url = "https://packages.typst.org/preview/cmarker-0.1.9.tar.gz"
+hash = "sha256-wsNigPwNVFzEPYa1f78PNbJ73lvs3g/Zcio215URyEc="
+typstDeps = []
+description = "Transpile CommonMark Markdown to Typst, from within Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SabrinaJewson/cmarker.typ"
+
 [cmarker."0.1.8"]
 url = "https://packages.typst.org/preview/cmarker-0.1.8.tar.gz"
 hash = "sha256-gM9Rz5rBuz+AbN9nxAKcDhhaMmxMd09oQ8hMa4lK6Ow="
@@ -7378,6 +8026,36 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-codelst"
 
+[codepoint."0.2.1"]
+url = "https://packages.typst.org/preview/codepoint-0.2.1.tar.gz"
+hash = "sha256-RedHx+9KR32bXdBZ4tOZJESKqGitcX0pm6VWTHK8QBw="
+typstDeps = []
+description = "Utilities for creating programming labs and exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oseda-dev/codepoint"
+
+[codepoint."0.2.0"]
+url = "https://packages.typst.org/preview/codepoint-0.2.0.tar.gz"
+hash = "sha256-24U0Bc+mXZDrR6M5JMK4Rvzp5qYvcIsSzsDpqOx7Q2o="
+typstDeps = []
+description = "Utilities for creating programming labs and exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oseda-dev/codepoint"
+
+[codepoint."0.1.1"]
+url = "https://packages.typst.org/preview/codepoint-0.1.1.tar.gz"
+hash = "sha256-rtQWDSq0PlQE0oBlP+wcsm2MNe7kJgBESs2P7pIiD9s="
+typstDeps = []
+description = "Utilities for creating programming labs and exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oseda-dev/codepoint"
+
 [codetastic."0.2.2"]
 url = "https://packages.typst.org/preview/codetastic-0.2.2.tar.gz"
 hash = "sha256-I5UEcPe76Ud5gYVfaTkZBpKYgZFFnIEvyv3Qn8wqe7s="
@@ -7819,6 +8497,56 @@ license = [
     "MIT",
 ]
 
+[community-itu-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/community-itu-thesis-0.2.0.tar.gz"
+hash = "sha256-r0nxwkPQ1IMRBWN5K+vLmriE2yz4rT4XmMZ3seAMDCc="
+typstDeps = []
+description = "İstanbul Teknik Üniversitesi (İTÜ) lisansüstü tez şablonu — Thesis template for Istanbul Technical University graduate theses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hmzsnc96/itu-thesis"
+
+[community-ostfalia-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/community-ostfalia-thesis-0.2.1.tar.gz"
+hash = "sha256-PJI7iilC5OAinWg8l7UuBiPHuBoeyDQaO/WUFGq2pRQ="
+typstDeps = [
+    "cheq_0_3_1",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "fractusist_0_3_2",
+    "glossarium_0_5_10",
+    "icu-datetime_0_2_2",
+    "muchpdf_0_1_2",
+    "wordometer_0_1_5",
+]
+description = "A thesis template for a bachelors thesis at the Ostfalia University of Applied Sciences, faculty informatics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shonk-software/community-ostfalia-thesis"
+
+[community-ostfalia-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/community-ostfalia-thesis-0.2.0.tar.gz"
+hash = "sha256-QGyBhuGvonXzdDtIXjHkEDEDHWcvXk18O0CIS/EEHZo="
+typstDeps = [
+    "cheq_0_3_1",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "fractusist_0_3_2",
+    "glossarium_0_5_10",
+    "icu-datetime_0_2_2",
+    "muchpdf_0_1_2",
+    "wordometer_0_1_5",
+]
+description = "A thesis template for a bachelors thesis at the Ostfalia University of Applied Sciences, faculty informatics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/shonk-software/community-ostfalia-thesis"
+
 [community-ostfalia-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/community-ostfalia-thesis-0.1.0.tar.gz"
 hash = "sha256-em8AmALMOvMv3x/XdyTTWOjWAGpwOjlfTbE9ZuQTi1c="
@@ -7869,6 +8597,32 @@ license = [
 ]
 homepage = "https://gitlab.com/giacomogallina/commute"
 
+[complete-unsaac."0.2.3"]
+url = "https://packages.typst.org/preview/complete-unsaac-0.2.3.tar.gz"
+hash = "sha256-pCWDgXlFu//d3cRN8EGKVTLotqH/o6JmWRBN45y04uQ="
+typstDeps = [
+    "gantty_0_5_1",
+    "touying_0_7_4",
+]
+description = "Collection of academic document templates for UNSAAC University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daniel-alegria3/typst-complete-unsaac"
+
+[complete-unsaac."0.2.2"]
+url = "https://packages.typst.org/preview/complete-unsaac-0.2.2.tar.gz"
+hash = "sha256-Ozy6Y70VeBxNhkouZqw438Zbj4hsjVdPtXukxzunqG8="
+typstDeps = [
+    "gantty_0_5_1",
+    "touying_0_7_3",
+]
+description = "Collection of academic document templates for UNSAAC University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daniel-alegria3/typst-complete-unsaac"
+
 [conch."0.1.0"]
 url = "https://packages.typst.org/preview/conch-0.1.0.tar.gz"
 hash = "sha256-51loloarpJygA/JPssSXygGpzxQDgBx7MRmkJDv+yE4="
@@ -8027,6 +8781,16 @@ license = [
 ]
 homepage = "https://github.com/E-Paroxysme/Typst_Visual"
 
+[coquille-st-jacques."0.1.0"]
+url = "https://packages.typst.org/preview/coquille-st-jacques-0.1.0.tar.gz"
+hash = "sha256-37bAALhAXVw72xjpaVnlwjgHPMfXva2VU0NsFrqwvpk="
+typstDeps = []
+description = "Illustrated course handout for French school teachers of St Jacque Hazebrouck Institution"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/dmetzler/un-cours-avec-l-ia"
+
 [corkscrew."0.1.0"]
 url = "https://packages.typst.org/preview/corkscrew-0.1.0.tar.gz"
 hash = "sha256-hE+2q9yspm23+4cyJRxFu7nSd11KU+VEPArP98MIBcA="
@@ -8204,6 +8968,26 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/ctheorems"
 
+[cthesis."0.1.0"]
+url = "https://packages.typst.org/preview/cthesis-0.1.0.tar.gz"
+hash = "sha256-iiyZpR2oFzUxOLtMOfuzMivZafohOHuXu/2NW6mxFKo="
+typstDeps = []
+description = "Unofficial thesis template for Chalmers University of Technology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ElliotMS/cthesis"
+
+[ctxjs."0.5.0"]
+url = "https://packages.typst.org/preview/ctxjs-0.5.0.tar.gz"
+hash = "sha256-vvO4PCYfdRqC/Fpm8ECRxWkBAUAJHanKvkUMqRvwToQ="
+typstDeps = []
+description = "Run javascript in contexts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-ctxjs-package"
+
 [ctxjs."0.4.1"]
 url = "https://packages.typst.org/preview/ctxjs-0.4.1.tar.gz"
 hash = "sha256-MmaQTbEWLDaJQyrKxHa7Hc37kAwUn+WlY4JpXRu+NEg="
@@ -8985,6 +9769,34 @@ license = [
 ]
 homepage = "https://github.com/Jeomhps/datify-core"
 
+[deal-us-tfc-template."1.2.1"]
+url = "https://packages.typst.org/preview/deal-us-tfc-template-1.2.1.tar.gz"
+hash = "sha256-4E1zLurhn+/Ec32T6zKBMNXT/3Ip0zWyzchg/v2VbZc="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_1",
+    "fancy-tiling_1_0_0",
+    "hydra_0_6_2",
+]
+description = "Template for TFCs at ETSII directed by the DEAL group"
+license = [
+    "MIT-0",
+]
+
+[deal-us-tfc-template."1.2.0"]
+url = "https://packages.typst.org/preview/deal-us-tfc-template-1.2.0.tar.gz"
+hash = "sha256-wzwIeHXv8H81CJy1I9y5zD2q3co/GUANmd2qUKvUxAI="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_1",
+    "fancy-tiling_1_0_0",
+    "hydra_0_6_2",
+]
+description = "Template for TFCs at ETSII directed by the DEAL group"
+license = [
+    "MIT-0",
+]
+
 [deal-us-tfc-template."1.1.1"]
 url = "https://packages.typst.org/preview/deal-us-tfc-template-1.1.1.tar.gz"
 hash = "sha256-MA0TaARGT4PMYZYPhPKVSBEIYPLKiwYB/p4teJd22z8="
@@ -9283,6 +10095,26 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/definitely-not-tuw-thesis"
 
+[deixis."0.1.1"]
+url = "https://packages.typst.org/preview/deixis-0.1.1.tar.gz"
+hash = "sha256-SKpRFOYAJFOvV6vmsCfqvPR6ZNKmQGG3R1Ofg5NEduU="
+typstDeps = []
+description = "Typeset decoupled notes, connectors, and spatial highlights"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/typst-deixis"
+
+[deixis."0.1.0"]
+url = "https://packages.typst.org/preview/deixis-0.1.0.tar.gz"
+hash = "sha256-C4lxUpMZ32tVlgu5RwBJHoTFLMN4UpJRSXbG3Jjn9iA="
+typstDeps = []
+description = "Typeset decoupled notes, connectors, and spatial highlights"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/typst-deixis"
+
 [delegis."0.4.0"]
 url = "https://packages.typst.org/preview/delegis-0.4.0.tar.gz"
 hash = "sha256-2K5uz7EdswQPndM8iHhINPRreMyO6r2cJIJntG3ZomY="
@@ -9575,6 +10407,16 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/diagraph-layout.git"
 
+[diatypst."0.9.3"]
+url = "https://packages.typst.org/preview/diatypst-0.9.3.tar.gz"
+hash = "sha256-2qE/ajmbf2qIS9RUGYhlmBnMDNLyIzuMW/1P7K+ZNuI="
+typstDeps = []
+description = "easy slides in typst - sensible defaults, easy syntax, well styled"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/skriptum/Diatypst"
+
 [diatypst."0.9.1"]
 url = "https://packages.typst.org/preview/diatypst-0.9.1.tar.gz"
 hash = "sha256-nnm6/+piI0uhJU9eP4K65gyhmP2fmMinvGAIwV2L1L0="
@@ -9791,6 +10633,18 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/dining-table"
 
+[diorama."0.1.0"]
+url = "https://packages.typst.org/preview/diorama-0.1.0.tar.gz"
+hash = "sha256-TMf9bDeoybmLIm/3pq1JHAnLxbfxS7FoHe1EKsrhKRY="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Illustrated cetz scene elements for word problem figures — terrain, vehicles, structures, creatures, luna park, and annotation tools"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-diorama"
+
 [discount."0.1.0"]
 url = "https://packages.typst.org/preview/discount-0.1.0.tar.gz"
 hash = "sha256-ndq9d6V5fyaugVkfEwD8VI/v5VfDQ8rZhTs9q3HaxiA="
@@ -9801,6 +10655,34 @@ license = [
 ]
 homepage = "https://codeberg.org/fgolke/typst-discount"
 
+[distro."0.2.0"]
+url = "https://packages.typst.org/preview/distro-0.2.0.tar.gz"
+hash = "sha256-TEu6MH5QyN4ws12Iu7dUT3EFkCT1JoHve7n31CA/m6U="
+typstDeps = [
+    "simple-plot_0_8_0",
+    "suiji_0_5_1",
+    "tidy_0_4_3",
+]
+description = "Defines random distributions and their properties"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/stochastical/distro"
+
+[distro."0.1.0"]
+url = "https://packages.typst.org/preview/distro-0.1.0.tar.gz"
+hash = "sha256-6j0/t3qv0x54UcvjFS6zOCafoN3SmZuFrDnyyev+DyE="
+typstDeps = [
+    "simple-plot_0_8_0",
+    "suiji_0_5_1",
+    "tidy_0_4_3",
+]
+description = "Defines random distributions and their properties"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/stochastical/distro"
+
 [diverential."0.3.0"]
 url = "https://packages.typst.org/preview/diverential-0.3.0.tar.gz"
 hash = "sha256-Z/AT1EQLvok2R1oevMeIbM6iUPXNqe28aPYxIOJVjvc="
@@ -9963,6 +10845,18 @@ license = [
 ]
 homepage = "https://github.com/coljac/typst-dnd5e"
 
+[drawmatrix."0.1.0"]
+url = "https://packages.typst.org/preview/drawmatrix-0.1.0.tar.gz"
+hash = "sha256-aMWkEi8ITTdEI50kWCtOa2YrQvYPTYNxYAsdb5864ZI="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Visualize matrices inside of equations. Inspired by the LaTeX package of the same name"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jonas-schulze/drawmatrix-typst"
+
 [droplet."0.3.1"]
 url = "https://packages.typst.org/preview/droplet-0.3.1.tar.gz"
 hash = "sha256-ngKk23tUePES0KJ8ywikO1xSDmYkJyr1VANLxV3ILVY="
@@ -10023,6 +10917,16 @@ license = [
 ]
 homepage = "https://github.com/rice8y/dtree"
 
+[dudi-colorful-slides."0.1.0"]
+url = "https://packages.typst.org/preview/dudi-colorful-slides-0.1.0.tar.gz"
+hash = "sha256-AHz9/3jhN61JZ/DEta9FjEcDZOvLpqbHtSi4h61l/6c="
+typstDeps = []
+description = "Presentation (16:9 slides) with triangle patterns as decoration"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dudi0D/dudi-colorful-template"
+
 [dvdtyp."1.0.1"]
 url = "https://packages.typst.org/preview/dvdtyp-1.0.1.tar.gz"
 hash = "sha256-vXA3xTFLRB6LVLKCjK6nt/tQS4Cl0btWrAhmVJpiJMQ="
@@ -10049,6 +10953,38 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/dvdtyp"
 
+[easy-abi-ausarbeitung."0.1.0"]
+url = "https://packages.typst.org/preview/easy-abi-ausarbeitung-0.1.0.tar.gz"
+hash = "sha256-UyrNdnu35NxweUyly1fkIPsvtTdQzrTzs/yumkJ/YxA="
+typstDeps = []
+description = "Exposé template for the 5th component of the German Abitur in Berlin"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kn0kh/easy-abi-ausarbeitung"
+
+[easy-hgb-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/easy-hgb-thesis-0.1.0.tar.gz"
+hash = "sha256-J4Vw3/4nD8qjz+3D3xzrSKALbmaMWtCVFc6m8JZPEbY="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Opinionated bachelor's, master's thesis or protocols for the FH Upper Austria, especially campus Hagenberg"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/TimerErTim/hagenberg-thesis-typst"
+
+[easy-paper."0.2.2"]
+url = "https://packages.typst.org/preview/easy-paper-0.2.2.tar.gz"
+hash = "sha256-zt7ui+1b+4LeqPAFXb2SZ04guoOm+foITYnwEKPoWLs="
+typstDeps = []
+description = "A ready-to-use Typst template for Chinese papers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dawnfz-Lenfeng/easy-paper"
+
 [easy-paper."0.2.1"]
 url = "https://packages.typst.org/preview/easy-paper-0.2.1.tar.gz"
 hash = "sha256-NOcoWFFT5Qk6hEY5ttw5RCh7v9lXz7va4xxVLlIgmDA="
@@ -10144,6 +11080,18 @@ license = [
 ]
 homepage = "https://github.com/monaqa/typst-easytable"
 
+[echarm."0.4.0"]
+url = "https://packages.typst.org/preview/echarm-0.4.0.tar.gz"
+hash = "sha256-6Nm3PeRkWV/HsH44JxUZCna+jsUdOGzMx1DRXLZEKm0="
+typstDeps = [
+    "ctxjs_0_5_0",
+]
+description = "Run echarts with the use of CtxJS"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-echarm-package"
+
 [echarm."0.3.1"]
 url = "https://packages.typst.org/preview/echarm-0.3.1.tar.gz"
 hash = "sha256-h9vnpZUI8IpXk7gQEMnNAc7wZc1v08airX//2GYb3+U="
@@ -10228,6 +11176,26 @@ license = [
 ]
 homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
 
+[econ-working-paper."0.5.1"]
+url = "https://packages.typst.org/preview/econ-working-paper-0.5.1.tar.gz"
+hash = "sha256-ZhAU5bm+U9f5Q8Xym8ErZqKsc+5KI521NTfu2GQZnSI="
+typstDeps = []
+description = "Working-paper template for SSRN and social science manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/statzhero/econ-working-paper"
+
+[econ-working-paper."0.4.0"]
+url = "https://packages.typst.org/preview/econ-working-paper-0.4.0.tar.gz"
+hash = "sha256-iJ/fzOXeyvopOcUDSqjGBadkPFKi4pRJJt1beike6mA="
+typstDeps = []
+description = "Working-paper template for SSRN and social science manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/statzhero/econ-working-paper"
+
 [econ-working-paper."0.3.1"]
 url = "https://packages.typst.org/preview/econ-working-paper-0.3.1.tar.gz"
 hash = "sha256-JcnAjmH5taUtzrK6gfzuKlmkUcOhxAEVvqjpDBTjhQs="
@@ -10370,6 +11338,20 @@ license = [
     "MIT",
 ]
 
+[eggs."0.8.0"]
+url = "https://packages.typst.org/preview/eggs-0.8.0.tar.gz"
+hash = "sha256-FWRd2YA6zMFiVzSwZ3eokiWh0c7vllsuhB2GtSGa6N4="
+typstDeps = [
+    "elembic_1_1_1",
+    "headcount_0_1_1",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.7.0"]
 url = "https://packages.typst.org/preview/eggs-0.7.0.tar.gz"
 hash = "sha256-vcgg3bVIGTPe1YDh2LZtcRlNIFiCE14lHboHSFItwoY="
@@ -10550,6 +11532,23 @@ license = [
 ]
 homepage = "https://github.com/ctypst/elegant-paper-typst"
 
+[elegant-polimi-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/elegant-polimi-thesis-0.2.1.tar.gz"
+hash = "sha256-t/oESkrsQp4ixG6GLXQPVUGv2rhBkBn+Uqugavu2aD8="
+typstDeps = [
+    "great-theorems_0_1_2",
+    "headcount_0_1_1",
+    "metalogo_1_2_0",
+    "smartaref_0_1_0",
+    "tidy_0_4_3",
+    "touying_0_7_4",
+]
+description = "Unofficial theses and summaries templates for the Polytechnic University of Milan"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/PoliMi-PhD-Thesis"
+
 [elegant-polimi-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/elegant-polimi-thesis-0.2.0.tar.gz"
 hash = "sha256-bVwhNct/vguHHxH+ytdmPpT/qwvTkU3h5QEs5PS7aak="
@@ -10634,6 +11633,19 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/elembic"
 
+[elsearticle."3.1.0"]
+url = "https://packages.typst.org/preview/elsearticle-3.1.0.tar.gz"
+hash = "sha256-3Uyziw8bYdhDKczErED9ouk5ifdpIVTisPUSKzRAtHU="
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
 [elsearticle."3.0.0"]
 url = "https://packages.typst.org/preview/elsearticle-3.0.0.tar.gz"
 hash = "sha256-h1hInT2dBFuu8hftVNxVOI6CA6kI+CPuUS6CLLx9zXc="
@@ -11005,6 +12017,16 @@ license = [
 ]
 homepage = "https://github.com/bkorecic/enunciado-facil-fcfm"
 
+[epsi-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/epsi-thesis-0.1.0.tar.gz"
+hash = "sha256-Oaaj9/z88YWw7wOaII+uKj9MUb2+IAXv0l8ui9K5rjk="
+typstDeps = []
+description = "Master's and doctoral thesis at the University of Minho (UMinho"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/luiscunha13/epsi-thesis"
+
 [epsilon."0.1.0"]
 url = "https://packages.typst.org/preview/epsilon-0.1.0.tar.gz"
 hash = "sha256-kdvynZ4VwCz7ejJ4vCp3l5OlPP7Gw8mE0zfrN6JEpCE="
@@ -11065,6 +12087,16 @@ license = [
 ]
 homepage = "https://github.com/7ijme/eqalc"
 
+[eqrun."0.1.1"]
+url = "https://packages.typst.org/preview/eqrun-0.1.1.tar.gz"
+hash = "sha256-yuqctjvPZTXReZ8tvqBMuVFXK3BEnTPNID3arTHMKDo="
+typstDeps = []
+description = "Evaluate equations, use the results in further equations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/snlxnet/eqrun"
+
 [eqrun."0.1.0"]
 url = "https://packages.typst.org/preview/eqrun-0.1.0.tar.gz"
 hash = "sha256-nGpz7rKbIIRVImqKneVfM4993c+LuTFaF3ddeqPTZMc="
@@ -11075,6 +12107,18 @@ license = [
 ]
 homepage = "https://github.com/snlxnet/eqrun"
 
+[equate."0.3.3"]
+url = "https://packages.typst.org/preview/equate-0.3.3.tar.gz"
+hash = "sha256-6z9UYOYG1Dtaiqp87Hhn4IaVCYMXDnyo/FDpXykpF9I="
+typstDeps = [
+    "unichar_0_4_0",
+]
+description = "Various enhancements for mathematical expressions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/EpicEricEE/typst-equate"
+
 [equate."0.3.2"]
 url = "https://packages.typst.org/preview/equate-0.3.2.tar.gz"
 hash = "sha256-WogaNLFpCsysRfkwnxph0OVFJGs9CTKQYYAG9+7xKhA="
@@ -11288,6 +12332,16 @@ license = [
 ]
 homepage = "https://github.com/gmborjasb/euler-math"
 
+[examify."0.1.2"]
+url = "https://packages.typst.org/preview/examify-0.1.2.tar.gz"
+hash = "sha256-QEiZEFgeMlVqMR0n9VujShiPUvS+NFwUsTlrbp/7pLU="
+typstDeps = []
+description = "Question papers for modern classrooms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tarunjana/examify"
+
 [examify."0.1.1"]
 url = "https://packages.typst.org/preview/examify-0.1.1.tar.gz"
 hash = "sha256-1dgSCLdqpxvX9/eVDAG83hkwlMpJfyrWEk2SqNFHjYQ="
@@ -11339,6 +12393,23 @@ license = [
     "MIT",
 ]
 
+[examora."0.2.0"]
+url = "https://packages.typst.org/preview/examora-0.2.0.tar.gz"
+hash = "sha256-FCor7zvI0YDfHpSddu58p/V/8d2/DVilY2wvExq+MWc="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cetz_0_4_0",
+    "cetz-plot_0_1_2",
+    "codly_1_3_0",
+    "cuti_0_4_0",
+    "suiji_0_5_1",
+]
+description = "Template for examination paper: 考试试题模板"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pdcxs/examora"
+
 [examora."0.1.0"]
 url = "https://packages.typst.org/preview/examora-0.1.0.tar.gz"
 hash = "sha256-9Rmduuom0ed3YwKXdl68xVGZz8mTfOxUah8UBP6/qJM="
@@ -11364,6 +12435,26 @@ license = [
     "Unlicense",
 ]
 
+[exercise-bank."0.5.1"]
+url = "https://packages.typst.org/preview/exercise-bank-0.5.1.tar.gz"
+hash = "sha256-PyVOfoV212hTb8DFaiTkzwVQaJutXgfcNzF8WC0MyeM="
+typstDeps = []
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
+[exercise-bank."0.5.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.5.0.tar.gz"
+hash = "sha256-/ffMEeOebhCsnR4WmFBFhyJ+JIEh8T70UO5KWIYjTUI="
+typstDeps = []
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.4.0"]
 url = "https://packages.typst.org/preview/exercise-bank-0.4.0.tar.gz"
 hash = "sha256-fb7Sn57zdqFt0j4USdXpTACbbfqmc3o5EnKsBVfLd2E="
@@ -11400,6 +12491,18 @@ license = [
 ]
 homepage = "https://gitlab.com/nathan-ed/typst-package-exercise-bank"
 
+[exercism."1.1.0"]
+url = "https://packages.typst.org/preview/exercism-1.1.0.tar.gz"
+hash = "sha256-cmW+p5Tn4ZduBG7d2zpTGKh2NUZ5BAYPO7bwuKzXWYI="
+typstDeps = [
+    "digestify_0_2_0",
+]
+description = "Organise exercises and defer their solutions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mkorje/typst-exercism"
+
 [exercism."1.0.0"]
 url = "https://packages.typst.org/preview/exercism-1.0.0.tar.gz"
 hash = "sha256-mXdQ7mXg/oRbnUBh3k/dS4i3OoF6+XyhzcZ7KDUpen8="
@@ -11432,6 +12535,17 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-xml-table-parser"
 
+[exzellenz-tum-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/exzellenz-tum-thesis-0.2.1.tar.gz"
+hash = "sha256-Pf2StcgjknXNI4JbpNnEnv4O2N+e2tAQiYVJV6zm3q0="
+typstDeps = [
+    "glossarium_0_5_10",
+]
+description = "Customizable template for a thesis at the TU Munich"
+license = [
+    "MIT-0",
+]
+
 [exzellenz-tum-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/exzellenz-tum-thesis-0.2.0.tar.gz"
 hash = "sha256-ksyueegKQ3qEOo3XxGIZI24p5N8f92K4FufsCGJ75X4="
@@ -11916,6 +13030,18 @@ license = [
 ]
 homepage = "https://github.com/dei-layborer/o-rly-typst"
 
+[fdu-bubble."0.1.0"]
+url = "https://packages.typst.org/preview/fdu-bubble-0.1.0.tar.gz"
+hash = "sha256-qBxC9Ko4Lhhc/Q9AIE4JQACCTt3ECGblyEdulYh0JWc="
+typstDeps = [
+    "codly_1_3_0",
+]
+description = "Unofficial FDU-style Chinese report"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yangyuchenhahaha/-typst-"
+
 [ferrmat."0.1.2"]
 url = "https://packages.typst.org/preview/ferrmat-0.1.2.tar.gz"
 hash = "sha256-qiMKwxldWpW0nPtggaGu/TISLPJ5W5hTVPmWriySDzo="
@@ -11960,6 +13086,18 @@ license = [
 ]
 homepage = "https://github.com/leiserfg/fervojo"
 
+[feyndrawgram."1.0.0"]
+url = "https://packages.typst.org/preview/feyndrawgram-1.0.0.tar.gz"
+hash = "sha256-T7UeMuZz9dN0kBE9IoDwoB6P0XrmtsJkx82ZH3AgyKU="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Render Feynman diagrams exported from FeynDrawGram web app (https://mbarbieri.it/feyndrawgram"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/mbar02/FeynDrawGram"
+
 [fh-joanneum-iit-thesis."2.4.0"]
 url = "https://packages.typst.org/preview/fh-joanneum-iit-thesis-2.4.0.tar.gz"
 hash = "sha256-cc8rwRrNzEoU6t6JJSIDVUpvqzSI4C4yPm/IjJ0E/dc="
@@ -12099,6 +13237,54 @@ license = [
 ]
 homepage = "https://github.com/itpyi/typst-plot"
 
+[fine-lncs."0.6.5"]
+url = "https://packages.typst.org/preview/fine-lncs-0.6.5.tar.gz"
+hash = "sha256-ln2y5DD9+hbOXXKMBFiz9sxeA5NozyCBwUaMhNWwGOE="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "A Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
+[fine-lncs."0.6.4"]
+url = "https://packages.typst.org/preview/fine-lncs-0.6.4.tar.gz"
+hash = "sha256-L7OWrJU9rlOr/VEXc0p3cWSeKfFvJLN255tYsE7eKfI="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "A Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
+[fine-lncs."0.6.3"]
+url = "https://packages.typst.org/preview/fine-lncs-0.6.3.tar.gz"
+hash = "sha256-7nwE7yOhGEGrqDtnxPrj4AGuESA7uImlKXD2sPO284s="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
+[fine-lncs."0.6.0"]
+url = "https://packages.typst.org/preview/fine-lncs-0.6.0.tar.gz"
+hash = "sha256-l+8AE2Ks8VLXpDOoE0m22Owdfno8AtjAeuOg8QX9mNQ="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
 [fine-lncs."0.5.1"]
 url = "https://packages.typst.org/preview/fine-lncs-0.5.1.tar.gz"
 hash = "sha256-5i6itNAeT7qsoL3x/u4VOVFto0BYOc+8aG2CcITwT8o="
@@ -12746,6 +13932,21 @@ license = [
 ]
 homepage = "https://github.com/flol3622/git-trace"
 
+[flyingcircus."4.0.1"]
+url = "https://packages.typst.org/preview/flyingcircus-4.0.1.tar.gz"
+hash = "sha256-ryNnGuwrFa6BIIpSwRwGKqKC2XEs29f7k9lI8GnFb/o="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "cuti_0_4_0",
+    "flyingcircus_4_0_0",
+]
+description = "For creating homebrew documents with the same fancy style as the Flying Circus book? Provides simple commands to generate a whole aircraft stat page, vehicle, or even ship"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tetragramm/flying-circus-typst-template"
+
 [flyingcircus."4.0.0"]
 url = "https://packages.typst.org/preview/flyingcircus-4.0.0.tar.gz"
 hash = "sha256-TJJ61CHcanZtaPvFfViiK1LXEeMdRPgGGF3HyfeFaks="
@@ -12816,6 +14017,28 @@ license = [
 ]
 homepage = "https://github.com/Tetragramm/flying-circus-typst-template"
 
+[folio."0.0.1"]
+url = "https://packages.typst.org/preview/folio-0.0.1.tar.gz"
+hash = "sha256-wCRThoLVnUnlfGHnHg4lhNMpnER+sdcjwOmOc2hHxVQ="
+typstDeps = [
+    "gantty_0_5_1",
+]
+description = "A universal project management document generator based on a single source of truth"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Yrrrrrf/folio"
+
+[folklore."0.2.0"]
+url = "https://packages.typst.org/preview/folklore-0.2.0.tar.gz"
+hash = "sha256-ldPb6FME4Gd0QCLj3O7xE5Nl3MsAPp6czyy115EAqt4="
+typstDeps = []
+description = "Typeset fiction novels, with facilities for author commentary"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wade-cheng/folklore"
+
 [folklore."0.1.0"]
 url = "https://packages.typst.org/preview/folklore-0.1.0.tar.gz"
 hash = "sha256-fgQlBk6QjRBDOWGIY5bKuo+265j1gIPY/NIgTD1aX+M="
@@ -12825,6 +14048,26 @@ license = [
     "MIT",
 ]
 
+[fontawesome."0.6.2"]
+url = "https://packages.typst.org/preview/fontawesome-0.6.2.tar.gz"
+hash = "sha256-vvvHWfXoeQhk1ceKv/IDZAtqgrfXFLKPRnXznYtG8mM="
+typstDeps = []
+description = "A package for Font Awesome icons through the desktop fonts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/duskmoon314/typst-fontawesome"
+
+[fontawesome."0.6.1"]
+url = "https://packages.typst.org/preview/fontawesome-0.6.1.tar.gz"
+hash = "sha256-tYw/l43OEamaMQoOYU5QxOOA9a1pS4ReiLmHbGa6JoM="
+typstDeps = []
+description = "A package for Font Awesome icons through the desktop fonts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/duskmoon314/typst-fontawesome"
+
 [fontawesome."0.6.0"]
 url = "https://packages.typst.org/preview/fontawesome-0.6.0.tar.gz"
 hash = "sha256-17IcZiVwT6xCucSIi5kfMDqWG1a503vVyLiiaTyoASU="
@@ -12915,6 +14158,22 @@ license = [
 ]
 homepage = "https://github.com/teismar/typst-forensix"
 
+[formal."0.2.0"]
+url = "https://packages.typst.org/preview/formal-0.2.0.tar.gz"
+hash = "sha256-1CJxmpSm2jfgheILRdeAy2ZVLXDCa81ruqsrHPCk+WU="
+typstDeps = [
+    "colorful-boxes_1_4_3",
+    "drafting_0_2_2",
+    "fontawesome_0_6_0",
+    "lilaq_0_6_0",
+    "physica_0_9_8",
+]
+description = "Elegant documents for academic and professional use"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vsheg/formal"
+
 [formal."0.1.0"]
 url = "https://packages.typst.org/preview/formal-0.1.0.tar.gz"
 hash = "sha256-OaJGUsIntg35UNeq0qYlDnjlPxE4HoGeT8RpYpBi4o0="
@@ -13201,6 +14460,16 @@ license = [
 ]
 homepage = "https://github.com/marc-thieme/frame-it"
 
+[framefit."0.1.0"]
+url = "https://packages.typst.org/preview/framefit-0.1.0.tar.gz"
+hash = "sha256-+3bwUUcuA6G+znEHyej7fJSRPoVt2mPl6yTHwFjFFkw="
+typstDeps = []
+description = "Fit text to fixed frames by adjusting its size"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Hyperrick/typst-framefit"
+
 [frederic."0.1.0"]
 url = "https://packages.typst.org/preview/frederic-0.1.0.tar.gz"
 hash = "sha256-THkJDFR7IWe8FrUI4DqG6c/lPNdVpRhVBwWOAa4zzAM="
@@ -13286,6 +14555,17 @@ license = [
 ]
 homepage = "https://github.com/confusedkernel/fubell"
 
+[fun-article."0.1.0"]
+url = "https://packages.typst.org/preview/fun-article-0.1.0.tar.gz"
+hash = "sha256-rCPEg97okVZKaaqrmmnZZZOMNNMPdoDz3HHSSk1kKTQ="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "Playful two-column research article"
+license = [
+    "MIT",
+]
+
 [funarray."0.4.0"]
 url = "https://packages.typst.org/preview/funarray-0.4.0.tar.gz"
 hash = "sha256-PSl/2p8rEH7KxYuzs/gnUcUfWTQUHj9wODNwv8xmwlk="
@@ -13321,6 +14601,15 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/typst-funarray"
 
+[furiruby."0.1.0"]
+url = "https://packages.typst.org/preview/furiruby-0.1.0.tar.gz"
+hash = "sha256-jV0hvG8+awQ1RPDEGEzirIHTh61Za9tgfhlUN2U9SL0="
+typstDeps = []
+description = "Ruby implementation for furigana annotation in Typst"
+license = [
+    "MIT",
+]
+
 [fuzzy-cnoi-statement."0.1.3"]
 url = "https://packages.typst.org/preview/fuzzy-cnoi-statement-0.1.3.tar.gz"
 hash = "sha256-EfMSqNURTDIh84oP0RlvJjRxYsDa48qvD/4u6wXZP/k="
@@ -13519,6 +14808,16 @@ license = [
 ]
 homepage = "https://github.com/MatheSchool/typst-g-exam"
 
+[gairm-import."0.8.1"]
+url = "https://packages.typst.org/preview/gairm-import-0.8.1.tar.gz"
+hash = "sha256-FGxwc/a7Jq29jjBvNtkuR7JcSkmJg9CULQ5IWSzzY/k="
+typstDeps = []
+description = "Parses and validates JSON against JSON Schema and returns a normalised dict; built in support for JSON Resumes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/smur89/gairm-import"
+
 [gakusyun-doc."1.0.0"]
 url = "https://packages.typst.org/preview/gakusyun-doc-1.0.0.tar.gz"
 hash = "sha256-RgfRcdlV0tb65QHVLEU7lEosKiVHNyNqV7FO+xl7EvQ="
@@ -13532,6 +14831,16 @@ license = [
 ]
 homepage = "https://github.com/gakusyun/gakusyun-doc"
 
+[gallus-hsg."1.1.0"]
+url = "https://packages.typst.org/preview/gallus-hsg-1.1.0.tar.gz"
+hash = "sha256-cUzMIazuMbCm9N2MKZ+RDwy7E+KTvu3UtWuuuKGP3k8="
+typstDeps = []
+description = "Thesis at the University of St. Gallen (HSG"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/joshuabeny1999/unisg-thesis-template-typst"
+
 [gallus-hsg."1.0.1"]
 url = "https://packages.typst.org/preview/gallus-hsg-1.0.1.tar.gz"
 hash = "sha256-9BtFdepNeJ8mQJSgKhb+vH5IK8Lde8LyHDUCR0uQR+U="
@@ -13738,6 +15047,18 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.11.0"]
+url = "https://packages.typst.org/preview/genotypst-0.11.0.tar.gz"
+hash = "sha256-elu67JVgoMCl462d3tpcDFBM1wmu7dK1tW+sTiFa2vg="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.10.0"]
 url = "https://packages.typst.org/preview/genotypst-0.10.0.tar.gz"
 hash = "sha256-0IQS3A7P14ZFxcFmki1tUEN6Suk8IkY4RUntHBr1idA="
@@ -14352,6 +15673,18 @@ license = [
 ]
 homepage = "https://github.com/slashformotion/glossarium"
 
+[glossy."0.9.2"]
+url = "https://packages.typst.org/preview/glossy-0.9.2.tar.gz"
+hash = "sha256-pnnspQuxMSXOdgVL2ttKjHeyXrTyJxrnx41HUHNrNJs="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "A very simple glossary system with easily customizable output"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/swaits-typst-packages/glossy/"
+
 [glossy."0.9.1"]
 url = "https://packages.typst.org/preview/glossy-0.9.1.tar.gz"
 hash = "sha256-dIg4SYfnblRtwgRVDZLZj1eNApQPFZQ8/X9ls7UfsIY="
@@ -14548,6 +15881,27 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[glotter."0.1.0"]
+url = "https://packages.typst.org/preview/glotter-0.1.0.tar.gz"
+hash = "sha256-LjRgm9x+qX9J/hkGNBIi8H5FKE/6CDVsJYCnl/8Yl9Y="
+typstDeps = []
+description = "Detect languages from text fragments"
+license = [
+    "MIT",
+    "CC-BY-SA-3.0",
+]
+homepage = "https://github.com/rice8y/glotter"
+
+[golixp-resume-zh-cn."0.1.2"]
+url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.2.tar.gz"
+hash = "sha256-3FD3O8yoin37hSjQbS4BFtQY+po2Zd/ZhIo7l4wBBV4="
+typstDeps = []
+description = "面向简体中文的模块化 Typst 简历模板，支持自定义主题色、字体和排版配置"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/golixp/typst-resume-zh-cn"
+
 [golixp-resume-zh-cn."0.1.1"]
 url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.1.tar.gz"
 hash = "sha256-IX4TmqdBHfURbR+3l9o1D7ScZ8NeV9LFpLmgESbErnc="
@@ -14568,6 +15922,35 @@ license = [
 ]
 homepage = "https://github.com/golixp/typst-resume-zh-cn"
 
+[govern."0.2.1"]
+url = "https://packages.typst.org/preview/govern-0.2.1.tar.gz"
+hash = "sha256-Q8BB7IqIwoYPS3P4UNywZsJDuv7WDB2llr9Bom7q0tU="
+typstDeps = []
+description = "A clean, traditional template for formal governance documents, bylaws, and articles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carbophile/govern-typ"
+
+[govern."0.2.0"]
+url = "https://packages.typst.org/preview/govern-0.2.0.tar.gz"
+hash = "sha256-dB+yjJywATsTL0kB5uVmRTHTtY+4NV4cH65as8TBiaY="
+typstDeps = []
+description = "A clean, traditional template for formal governance documents, bylaws, and articles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carbophile/govern-typ"
+
+[govern."0.1.0"]
+url = "https://packages.typst.org/preview/govern-0.1.0.tar.gz"
+hash = "sha256-xyfPZGrMcKdIFlXUNolzsRcQkT1f2Kpt9143dfzAhPk="
+typstDeps = []
+description = "A clean, traditional template for formal governance documents, bylaws, and articles"
+license = [
+    "MIT",
+]
+
 [gqe-lemoulon-presentation."0.0.7"]
 url = "https://packages.typst.org/preview/gqe-lemoulon-presentation-0.0.7.tar.gz"
 hash = "sha256-fM9fVRzsWx4h6g0FeXqHluRIuUsu3dsOXCOESNQVT0M="
@@ -14741,6 +16124,16 @@ license = [
 ]
 homepage = "https://github.com/euwbah/graph-gen"
 
+[grayness."0.7.0"]
+url = "https://packages.typst.org/preview/grayness-0.7.0.tar.gz"
+hash = "sha256-F/JBSNRTGez4YNpcGjqOXbeXqAKtY6na9jASb+rbdRE="
+typstDeps = []
+description = "Simple image editing capabilities like converting to grayscale and cropping via a WASM plugin"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/grayness"
+
 [grayness."0.6.0"]
 url = "https://packages.typst.org/preview/grayness-0.6.0.tar.gz"
 hash = "sha256-Ie7xVAHvba8x8yIJE2zA3J4AH62aAN/gzAAk8usN8GY="
@@ -14841,6 +16234,66 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-great-theorems"
 
+[gribouille."0.4.1"]
+url = "https://packages.typst.org/preview/gribouille-0.4.1.tar.gz"
+hash = "sha256-TfS+Np6uXSR1YiPr0NUMfx+SD3SllyTzDruIXGKnInc="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
+[gribouille."0.3.0"]
+url = "https://packages.typst.org/preview/gribouille-0.3.0.tar.gz"
+hash = "sha256-IBXAvUZVHzS9G8sq6mpcDMIgVBM2MbbF4f2ey8oziaU="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
+[gribouille."0.2.1"]
+url = "https://packages.typst.org/preview/gribouille-0.2.1.tar.gz"
+hash = "sha256-f+0RD9018eV5eT6oti90aOILhb3bpfgv7egEArOa/pg="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
+[gribouille."0.1.1"]
+url = "https://packages.typst.org/preview/gribouille-0.1.1.tar.gz"
+hash = "sha256-oSAfh/n6uFI8dp9hreK6WPw1bxWW98QpGNWsCrKmzKI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
+[gribouille."0.1.0"]
+url = "https://packages.typst.org/preview/gribouille-0.1.0.tar.gz"
+hash = "sha256-w+ES+IRuqWFHj4JynPWZcqALkfVx4mwXbue/5zQ6tKk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create elegant graphics with the Grammar of Graphics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mcanouil/gribouille"
+
 [griddle."0.2.1"]
 url = "https://packages.typst.org/preview/griddle-0.2.1.tar.gz"
 hash = "sha256-PRRuRiCeohdspe8m2m9MV1t4M7f3h13O4eLhhLUr3pY="
@@ -15130,6 +16583,44 @@ license = [
 ]
 homepage = "https://codeberg.org/Sekoia/gviz-typst"
 
+[gwanak-snu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/gwanak-snu-thesis-0.1.0.tar.gz"
+hash = "sha256-eeIDDjDfWgRO8DEC0GsdAmV1AITCfOY3hlvUXAyx5Qg="
+typstDeps = []
+description = "Unofficial SNU thesis for bachelor's, master's, and Ph.D. degrees"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/JaeyeongYang/gwanak-snu-thesis"
+
+[gzu-thesis-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/gzu-thesis-unofficial-0.1.0.tar.gz"
+hash = "sha256-k/OC9gTY01YxIXvY0z8l59vbW8/zV3HDGkI9VeYcfwM="
+typstDeps = [
+    "cjk-unbreak_0_2_3",
+    "kouhu_0_2_0",
+    "numbly_0_1_0",
+    "pointless-size_0_1_2",
+    "tidy_0_4_3",
+]
+description = "贵州大学本科生毕业论文（设计）模板（社区版）/ Undergraduate thesis template for Guizhou University (community-maintained"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chengwu26/gzu-thesis-unofficial.git"
+
+[h-brs-thesis-unofficial."0.1.2"]
+url = "https://packages.typst.org/preview/h-brs-thesis-unofficial-0.1.2.tar.gz"
+hash = "sha256-pZxrNLz0NhO2U11AsKQlA5lvt6yVLne9UwcFhgf+20w="
+typstDeps = [
+    "abbr_0_3_0",
+]
+description = "Unofficial thesis template for Hochschule Bonn-Rhein-Sieg"
+license = [
+    "MIT",
+]
+
 [h-brs-thesis-unofficial."0.1.1"]
 url = "https://packages.typst.org/preview/h-brs-thesis-unofficial-0.1.1.tar.gz"
 hash = "sha256-vZ83btyh+1VEF63Vw4zGmdcb1noDtrP5QIhRQR0tzLw="
@@ -15164,6 +16655,18 @@ license = [
 ]
 homepage = "https://github.com/fogsong233/h-graph"
 
+[habaneraa-one-page-resume-zh."0.1.0"]
+url = "https://packages.typst.org/preview/habaneraa-one-page-resume-zh-0.1.0.tar.gz"
+hash = "sha256-haHlkp8Sfj2QitjWboRTuaZ7Vr24TDkIT3qU4L8F8dk="
+typstDeps = [
+    "nerd-icons_0_2_0",
+]
+description = "Fit your resume perfectly on one page by tuning one parameter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/habaneraa/typst-resume-one-page"
+
 [hagakiii."0.1.0"]
 url = "https://packages.typst.org/preview/hagakiii-0.1.0.tar.gz"
 hash = "sha256-cIJ562PgOM0flVEhS+7tyuMX+SH/2rxlifpqI5PBr+E="
@@ -15293,6 +16796,16 @@ license = [
 ]
 homepage = "https://codeberg.org/hannesknoll/hannes-thesis"
 
+[hanqing."0.1.0"]
+url = "https://packages.typst.org/preview/hanqing-0.1.0.tar.gz"
+hash = "sha256-kkcAIcgZGDIZtwMa0yV0+adilI3tiXcM8XI1VUyCGRE="
+typstDeps = []
+description = "A manual/handbook template with full Chinese typography support (CJK fonts, custom cover pages, flexible TOC styles"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/hanqing"
+
 [hanzi-calligraphy."0.2.0"]
 url = "https://packages.typst.org/preview/hanzi-calligraphy-0.2.0.tar.gz"
 hash = "sha256-W/9sSTP8Jp86892jJDcco9WekjMFe15g3XQMNDwh5QU="
@@ -16045,6 +17558,16 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[headcount."0.1.1"]
+url = "https://packages.typst.org/preview/headcount-0.1.1.tar.gz"
+hash = "sha256-JYGxieiq9W3I/EJUt1XOUlkNcB3vSTt7UwV2Ruxg2r4="
+typstDeps = []
+description = "Make counters inherit from the heading counter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jbirnick/typst-headcount"
+
 [headcount."0.1.0"]
 url = "https://packages.typst.org/preview/headcount-0.1.0.tar.gz"
 hash = "sha256-LGvD9y3np3EI8C9hruxrSASG2/+oChvq8nShbunajS8="
@@ -16055,6 +17578,19 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-headcount"
 
+[hei-synd-report."0.4.0"]
+url = "https://packages.typst.org/preview/hei-synd-report-0.4.0.tar.gz"
+hash = "sha256-igFD94gO28c8cHZzkq/ZSoBB6/6EzjHQ6TrWxOG8z8E="
+typstDeps = [
+    "fractusist_0_3_2",
+    "hei-synd-thesis_0_4_0",
+]
+description = "A report and project template tailored to the Systems Engineering (Synd) program at the HEI-Vs School of Engineering, Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hei-templates/hei-synd-report"
+
 [hei-synd-report."0.3.0"]
 url = "https://packages.typst.org/preview/hei-synd-report-0.3.0.tar.gz"
 hash = "sha256-FKHcrQvP5eUML3nc34CS+M6P/zOFzsRV6UMaz6AQ8Ug="
@@ -16550,6 +18086,22 @@ license = [
 ]
 homepage = "https://github.com/HTL3R-Typst/htl3r-da"
 
+[htlium."1.6.0"]
+url = "https://packages.typst.org/preview/htlium-1.6.0.tar.gz"
+hash = "sha256-TnwPVeTR0Qw/ELA8yliSm/FUSXUTmlU7oSYYCSosP/E="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "heroic_0_1_2",
+    "icu-datetime_0_2_2",
+    "showybox_2_0_4",
+]
+description = "A template for school protocols, designed for HTL Salzburg, but adaptable to other schools as well"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DeltaAT/htl-protocol"
+
 [htlium."1.1.1"]
 url = "https://packages.typst.org/preview/htlium-1.1.1.tar.gz"
 hash = "sha256-xwd8R9qyhLGEyv01Yp+NfKumH6APpbnkGHMuQ+WvWdI="
@@ -16689,6 +18241,18 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/hy-dro-gen"
 
+[hydra."0.6.3"]
+url = "https://packages.typst.org/preview/hydra-0.6.3.tar.gz"
+hash = "sha256-83UAfqbr4MUTKjMo4jBmGDvuio0fLUpERKG/GydUWd4="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Query and display headings in your documents and templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tingerrr/hydra"
+
 [hydra."0.6.2"]
 url = "https://packages.typst.org/preview/hydra-0.6.2.tar.gz"
 hash = "sha256-umnjqplojf5gpPh6JzgMwStBo0HDqVj++gTIWOh599Q="
@@ -17352,6 +18916,26 @@ license = [
 ]
 homepage = "https://codeberg.org/foxy/illc-mol-thesis"
 
+[ilm."2.1.1"]
+url = "https://packages.typst.org/preview/ilm-2.1.1.tar.gz"
+hash = "sha256-Wg8FUKaysGXXMB/FiIAUMgaTM9yBtyD7hPtwXCERv7k="
+typstDeps = []
+description = "Versatile and minimal template for non-fiction writing. Ideal for class notes, reports, and books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/talal/ilm"
+
+[ilm."2.1.0"]
+url = "https://packages.typst.org/preview/ilm-2.1.0.tar.gz"
+hash = "sha256-SdZDQBi1MPFno1CMyIAt24fvSgw/4jPA3WH8DwuKBgs="
+typstDeps = []
+description = "Versatile and minimal template for non-fiction writing. Ideal for class notes, reports, and books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/talal/ilm"
+
 [ilm."2.0.0"]
 url = "https://packages.typst.org/preview/ilm-2.0.0.tar.gz"
 hash = "sha256-ktTWrjedo8eSelXwJQO/0qgBAEbM3qdSed4JWA/+apc="
@@ -17804,6 +19388,16 @@ license = [
     "MIT",
 ]
 
+[infodoc-unr10."0.1.0"]
+url = "https://packages.typst.org/preview/infodoc-unr10-0.1.0.tar.gz"
+hash = "sha256-if8bcfjcrVzGouQIiBQ+XXLSWqK7uW/QJMXRbrHfPrU="
+typstDeps = []
+description = "Information Document (Beschreibungsbogen) for UN-R 10 EMC type approval of electric/electronic sub-assemblies"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/woodleader/infodoc-unr10"
+
 [inknertia."0.1.0"]
 url = "https://packages.typst.org/preview/inknertia-0.1.0.tar.gz"
 hash = "sha256-Ymrk5MQYliGCO42eMCOgeLVCyeQlsYLxIqMUFGXEs+0="
@@ -17860,6 +19454,16 @@ license = [
 ]
 homepage = "https://github.com/VincentTam/intsketcher"
 
+[inv-cmarker."0.1.0"]
+url = "https://packages.typst.org/preview/inv-cmarker-0.1.0.tar.gz"
+hash = "sha256-DwqWj/Zdz4QxJ1OzhDNcJNZarCyjm+pBf/+l8W5FSV4="
+typstDeps = []
+description = "Convert content to CommonMark"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ck3d/typst2commonmark"
+
 [invicta-thesis."1.1.0"]
 url = "https://packages.typst.org/preview/invicta-thesis-1.1.0.tar.gz"
 hash = "sha256-VJAA89Y1si6Tt0r/QygREJTDYQglXzpEBYSqe3AxDb0="
@@ -17890,6 +19494,36 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.3.2"]
+url = "https://packages.typst.org/preview/invoice-pro-0.3.2.tar.gz"
+hash = "sha256-2CAjqosq3NDdIznNjVNmo6hNNyeQmK3tkpgu6HPwRp0="
+typstDeps = [
+    "ibanator_0_1_0",
+    "letter-pro_3_0_0",
+    "loom_0_1_1",
+    "sepay_0_1_1",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations and EPC-QR-Code (GiroCode) support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
+[invoice-pro."0.3.1"]
+url = "https://packages.typst.org/preview/invoice-pro-0.3.1.tar.gz"
+hash = "sha256-qW5suA7GI22GFTPwe0ta64A9gHRYe94CfXXO2765JJI="
+typstDeps = [
+    "ibanator_0_1_0",
+    "letter-pro_3_0_0",
+    "loom_0_1_1",
+    "sepay_0_1_1",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations and EPC-QR-Code (GiroCode) support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
 [invoice-pro."0.3.0"]
 url = "https://packages.typst.org/preview/invoice-pro-0.3.0.tar.gz"
 hash = "sha256-rRLJOZ5MZCFf77l5lt22ckeqs0vME64xJb+vl5uNsrE="
@@ -18038,6 +19672,57 @@ license = [
     "MIT-0",
 ]
 
+[isc-hei-bthesis."0.8.1"]
+url = "https://packages.typst.org/preview/isc-hei-bthesis-0.8.1.tar.gz"
+hash = "sha256-3gjOmuxOe+35+h+9xWozylbTKOZ9DwAmuGmnai5foXk="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-bthesis."0.8.0"]
+url = "https://packages.typst.org/preview/isc-hei-bthesis-0.8.0.tar.gz"
+hash = "sha256-/PduwCx0lswxuvQOIXt7eev43GVaG4BjqADlMcuym2g="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-bthesis."0.7.9"]
+url = "https://packages.typst.org/preview/isc-hei-bthesis-0.7.9.tar.gz"
+hash = "sha256-bR2FhNw+7EjOL8CUu4lOPVMRpGq11YmlnucP4meVJ4o="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-bthesis."0.7.1"]
 url = "https://packages.typst.org/preview/isc-hei-bthesis-0.7.1.tar.gz"
 hash = "sha256-GRTXIhnEY77gQBFtrG+CNkqlGXyUhj2f5ekK8ZNZtoc="
@@ -18130,6 +19815,54 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[isc-hei-document."0.8.1"]
+url = "https://packages.typst.org/preview/isc-hei-document-0.8.1.tar.gz"
+hash = "sha256-M2K/taIguZ+DGI4liq7fszkmHDN0FaplNa6FwCOd7P0="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "A simple document template for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-document."0.8.0"]
+url = "https://packages.typst.org/preview/isc-hei-document-0.8.0.tar.gz"
+hash = "sha256-X9tHkaRpOmuxO/CYY3Yo2uk8KeMqjBgEtEoyAgzpOwM="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "A simple document template for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-document."0.7.9"]
+url = "https://packages.typst.org/preview/isc-hei-document-0.7.9.tar.gz"
+hash = "sha256-ed8hVGfk77Ja/bf+GKNT9qk1BaJJpxU+IhAuXNnRzbE="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "A simple document template for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-document."0.7.1"]
 url = "https://packages.typst.org/preview/isc-hei-document-0.7.1.tar.gz"
 hash = "sha256-+zO73upsWHojW6ZKVgPW/Tm0ZVadVjkW6vfflDmijZE="
@@ -18160,6 +19893,57 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
 
+[isc-hei-exec-summary."0.8.1"]
+url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.8.1.tar.gz"
+hash = "sha256-qyuOps5eMXVnKzi4wKNq8hY4iECPsLtty2CPKXsvYB4="
+typstDeps = [
+    "cetz_0_5_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official executive summary for the bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-exec-summary."0.8.0"]
+url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.8.0.tar.gz"
+hash = "sha256-lGfqbrQnzQR//dI8AaBv/ISQfPWExtFxu+x5QCwFqRo="
+typstDeps = [
+    "cetz_0_5_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official executive summary for the bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-exec-summary."0.7.9"]
+url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.7.9.tar.gz"
+hash = "sha256-+IJ1RcX3zsblAp51cWsrSLWVS4ez5GpI0LU6OaloZ5E="
+typstDeps = [
+    "cetz_0_5_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official executive summary for the bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-exec-summary."0.7.1"]
 url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.7.1.tar.gz"
 hash = "sha256-lBumGXqYlXKW+KsmZ2bnFzYcUAm1EH8EyfB47s9WNcs="
@@ -18242,6 +20026,108 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
 
+[isc-hei-poster."0.8.1"]
+url = "https://packages.typst.org/preview/isc-hei-poster-0.8.1.tar.gz"
+hash = "sha256-s26KqC0MxfYWo4/JvqQSEoAJP3gTgUiTVyUu4AChLD4="
+typstDeps = [
+    "cetz_0_5_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official A1 poster template (portrait and landscape) for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-poster."0.8.0"]
+url = "https://packages.typst.org/preview/isc-hei-poster-0.8.0.tar.gz"
+hash = "sha256-UCkT/NKxM76XYtgZRyVj0I/G5nRD6gSjNcqi8eCtHKE="
+typstDeps = [
+    "cetz_0_5_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official A1 poster template (portrait and landscape) for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-poster."0.7.9"]
+url = "https://packages.typst.org/preview/isc-hei-poster-0.7.9.tar.gz"
+hash = "sha256-raiDkknCbBRRzABMS23PbK/Ieq93fd0JIKcwXa9X0S8="
+typstDeps = [
+    "cetz_0_5_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official A1 poster template (portrait and landscape) for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-report."0.8.1"]
+url = "https://packages.typst.org/preview/isc-hei-report-0.8.1.tar.gz"
+hash = "sha256-peapGYR4jwXllqJyV+41pusPKwIqB7VlBD5DWzF/nLM="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official report at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-report."0.8.0"]
+url = "https://packages.typst.org/preview/isc-hei-report-0.8.0.tar.gz"
+hash = "sha256-uccsivo3duZjxMkKEU/KA3VWl6jgLofyTuERQtx+4fM="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official report at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-report."0.7.9"]
+url = "https://packages.typst.org/preview/isc-hei-report-0.7.9.tar.gz"
+hash = "sha256-EK1XxoBRoT9jgmUXsPJ5LHVgEAIJlqTEZGCjXfzZ9ho="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official report at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-report."0.7.1"]
 url = "https://packages.typst.org/preview/isc-hei-report-0.7.1.tar.gz"
 hash = "sha256-oqTz7AMMhOv4bG0SUR8MTLm4+UeTbMn0s3xV2Z6IgZM="
@@ -18392,6 +20278,54 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[isc-hei-tb-assignment."0.8.1"]
+url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.8.1.tar.gz"
+hash = "sha256-5VJMBgckjcyIGWoZPIW9owj0j9gOOgsTVtR4P0m7Z94="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official bachelor thesis assignment description ('Données du travail de bachelor') for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-tb-assignment."0.8.0"]
+url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.8.0.tar.gz"
+hash = "sha256-vQkYs4vNCDmkC1Tdby18QxdOGhCamJV6SFPqgbBq+fE="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official bachelor thesis assignment description ('Données du travail de bachelor') for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
+[isc-hei-tb-assignment."0.7.9"]
+url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.7.9.tar.gz"
+hash = "sha256-DIbiSftVGdackmrqB2Qt2/VDpmekr94q0av22+D4AWk="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+    "tiaoma_0_3_0",
+]
+description = "Official bachelor thesis assignment description ('Données du travail de bachelor') for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-tb-assignment."0.7.1"]
 url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.7.1.tar.gz"
 hash = "sha256-Xar605mJxmgIDDFiKXYA7elSW/OEpHmisiUcgwOGG2A="
@@ -18570,6 +20504,20 @@ license = [
 ]
 homepage = "https://github.com/kimushun1101/typst-jabiz"
 
+[jaconf."0.7.1"]
+url = "https://packages.typst.org/preview/jaconf-0.7.1.tar.gz"
+hash = "sha256-+MQ87tVwaLKroZhPu6c7CwfAceTuzZwg/P8pJmK3sc0="
+typstDeps = [
+    "cjk-unbreak_0_2_3",
+    "codly_1_3_0",
+    "ctheorems_1_1_3",
+]
+description = "Template for Japanese academic conference papers. 日本語の学会論文テンプレート"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kimushun1101/typst-jaconf"
+
 [jaconf."0.7.0"]
 url = "https://packages.typst.org/preview/jaconf-0.7.0.tar.gz"
 hash = "sha256-E6cKOUQymRljXYQmPgYLEiaN5szmj0hkA6KDxT8Az/M="
@@ -18987,6 +20935,26 @@ license = [
 ]
 homepage = "https://git.kb28.ch/HEL/jumble"
 
+[jurlstify."0.2.1"]
+url = "https://packages.typst.org/preview/jurlstify-0.2.1.tar.gz"
+hash = "sha256-pCZttmCDBcQ4yudN21txfliTC/rTh2W0EpUm8ZSeNG4="
+typstDeps = []
+description = "URL typesetting with line-break opportunities, inspired by LaTeX's url package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-jurlstify"
+
+[jurlstify."0.2.0"]
+url = "https://packages.typst.org/preview/jurlstify-0.2.0.tar.gz"
+hash = "sha256-Gpa//ERP75aC0lEuuAsnrMBtcuJ4BgNUc5I++2/eluQ="
+typstDeps = []
+description = "URL typesetting with line-break opportunities, inspired by LaTeX's url package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-jurlstify"
+
 [jurlstify."0.1.0"]
 url = "https://packages.typst.org/preview/jurlstify-0.1.0.tar.gz"
 hash = "sha256-mnUFYSegR1Ytx3nI0JsSp8KxNTbwUnjy00lKgxAPdRk="
@@ -19006,6 +20974,24 @@ license = [
     "MIT",
 ]
 
+[justwhitee-notes."0.2.2"]
+url = "https://packages.typst.org/preview/justwhitee-notes-0.2.2.tar.gz"
+hash = "sha256-9ZCPb6xoWOcTgcNDYjtCfXmYtXTnwQHkBRLxsvfnWMY="
+typstDeps = []
+description = "Modern justwhitee-like template for notes"
+license = [
+    "AGPL-3.0-or-later",
+]
+
+[justwhitee-notes."0.2.1"]
+url = "https://packages.typst.org/preview/justwhitee-notes-0.2.1.tar.gz"
+hash = "sha256-HgCftTvKU1EujtXqlKBguVwGpLW7wXlZ/hY7I5FfQzQ="
+typstDeps = []
+description = "Modern justwhitee-like template for notes"
+license = [
+    "AGPL-3.0-or-later",
+]
+
 [justwhitee-notes."0.2.0"]
 url = "https://packages.typst.org/preview/justwhitee-notes-0.2.0.tar.gz"
 hash = "sha256-OVj1QQxYthR2aYGJ9HDK4R6j5C6vQu+dTn3/6kQFDRM="
@@ -19033,6 +21019,17 @@ license = [
     "AGPL-3.0-or-later",
 ]
 
+[juti."0.1.0"]
+url = "https://packages.typst.org/preview/juti-0.1.0.tar.gz"
+hash = "sha256-vwofcakl0Ouiq6jY2aNTAc4pFywpTYnOgUG5xbpr5v0="
+typstDeps = [
+    "numbly_0_1_0",
+]
+description = "Template for writing articles for JUTI: Jurnal Ilmiah Teknologi Informasi"
+license = [
+    "MIT",
+]
+
 [juti."0.0.3"]
 url = "https://packages.typst.org/preview/juti-0.0.3.tar.gz"
 hash = "sha256-z3OllgBctVj++hEOV3Gz4l/idgmw3+ry/yFWcOadzKA="
@@ -19130,6 +21127,18 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/kantan"
 
+[karnaugh-express."0.1.1"]
+url = "https://packages.typst.org/preview/karnaugh-express-0.1.1.tar.gz"
+hash = "sha256-UjYw8ikCcHcjdeacCFpKwIWNNtUBCsEvWdO6DPtF2YY="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A package for creating highly customizable karnaugh maps"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/uzzlius/typst-karnaugh-express"
+
 [karnaugh-express."0.1.0"]
 url = "https://packages.typst.org/preview/karnaugh-express-0.1.0.tar.gz"
 hash = "sha256-TYkisIfI9uiLg37Yd2OfR+tONWf0mksmDc1ZWPIUAJg="
@@ -19142,6 +21151,29 @@ license = [
 ]
 homepage = "https://github.com/uzzlius/typst-karnaugh-express"
 
+[kauderwelsch."0.1.0"]
+url = "https://packages.typst.org/preview/kauderwelsch-0.1.0.tar.gz"
+hash = "sha256-FTno2TRT3sVxxv3g8bCBvQzjCMe64XTGRennUudNZC4="
+typstDeps = []
+description = "An organic, multilingual dummy text and document generator inspired by the LaTeX blindtext package. Supports English, German, French, and Latin with structured layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benediktschfr/kauderwelsch"
+
+[kdl-unofficial-template."0.1.1"]
+url = "https://packages.typst.org/preview/kdl-unofficial-template-0.1.1.tar.gz"
+hash = "sha256-AVdUZ4mCrVOLG/kdNuX1rkmv+00SwoYMd/Fa6u4iKe8="
+typstDeps = [
+    "cetz_0_5_2",
+    "droplet_0_3_1",
+    "suiji_0_5_1",
+]
+description = "An unofficial template for community scenarios for the TTRPG 'KULT: divinity lost"
+license = [
+    "MIT",
+]
+
 [kdl-unofficial-template."0.1.0"]
 url = "https://packages.typst.org/preview/kdl-unofficial-template-0.1.0.tar.gz"
 hash = "sha256-GDTzRTc+9O/8QJ50qZZZlXUxhVYPzq2NRym6yKZ/3v4="
@@ -19189,6 +21221,19 @@ license = [
 ]
 homepage = "https://github.com/williambdean/keepsake"
 
+[keyle."0.3.0"]
+url = "https://packages.typst.org/preview/keyle-0.3.0.tar.gz"
+hash = "sha256-bLo/nn6JJBYX8mSJSX3dd34GcyRlKaGcG7/NZLpN8Bg="
+typstDeps = [
+    "codelst_2_0_2",
+    "mantys_1_0_2",
+]
+description = "This package provides a simple way to style keyboard shortcuts in your documentation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wesleyel/keyle"
+
 [keyle."0.2.0"]
 url = "https://packages.typst.org/preview/keyle-0.2.0.tar.gz"
 hash = "sha256-RhC88JBzKG1muu+hoWB/Y8Q6/KUyeU72EU0OzllpUBA="
@@ -19228,6 +21273,16 @@ license = [
 ]
 homepage = "https://github.com/magicwenli/keyle"
 
+[keyless."0.1.0"]
+url = "https://packages.typst.org/preview/keyless-0.1.0.tar.gz"
+hash = "sha256-8L77UjyJDKcbXGJHhne31jRZdtHweuhFw70VicdmksE="
+typstDeps = []
+description = "Key out selected colors from raster images and turn them transparent"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mkpoli/typst-keyless"
+
 [kinase."0.1.0"]
 url = "https://packages.typst.org/preview/kinase-0.1.0.tar.gz"
 hash = "sha256-WRGyitKZga3XdXwF2MKgE81iVhAJCPJFd1Q+MWCv/6o="
@@ -19431,6 +21486,39 @@ license = [
 ]
 homepage = "https://github.com/Harry-Chen/kouhu"
 
+[kthesis."0.1.7"]
+url = "https://packages.typst.org/preview/kthesis-0.1.7.tar.gz"
+hash = "sha256-5lj6fk+LR7ySDT0CwK4wAy1OrwtEOkJAuoLonDuOxpY="
+typstDeps = [
+    "glossarium_0_5_10",
+    "headcount_0_1_1",
+    "hydra_0_6_3",
+    "linguify_0_5_0",
+    "valkyrie_0_2_2",
+]
+description = "Unofficial thesis template for KTH Royal Institute of Technology"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/RafDevX/kthesis-typst"
+
+[kthesis."0.1.6"]
+url = "https://packages.typst.org/preview/kthesis-0.1.6.tar.gz"
+hash = "sha256-4b2Vri6Wdi2sAW6xDsOa/JzeKzwan5DEPxMeToyGyHM="
+typstDeps = [
+    "glossarium_0_5_10",
+    "headcount_0_1_0",
+    "hydra_0_6_2",
+    "linguify_0_5_0",
+]
+description = "Unofficial thesis template for KTH Royal Institute of Technology"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/RafDevX/kthesis-typst"
+
 [kthesis."0.1.5"]
 url = "https://packages.typst.org/preview/kthesis-0.1.5.tar.gz"
 hash = "sha256-C7NMgKP6LUfjbu73gSSx9UUZ/eXGCi24AEBzjMCYBMs="
@@ -19628,6 +21716,27 @@ license = [
 ]
 homepage = "https://github.com/lace-wing/lacy-ubc-math-project"
 
+[lambda."0.1.0"]
+url = "https://packages.typst.org/preview/lambda-0.1.0.tar.gz"
+hash = "sha256-jBcn3HIFsa8b3YVMGW1OZntkYkk8q0z6Znv0OmPbik8="
+typstDeps = [
+    "abbr_0_3_1",
+]
+description = "A clean two-column scientific thesis and article template with an optional cover page, title block, abstract, and table of contents"
+license = [
+    "MIT",
+]
+
+[lambdabe."0.1.0"]
+url = "https://packages.typst.org/preview/lambdabe-0.1.0.tar.gz"
+hash = "sha256-NHOGtNhMm144z9GZap1bUJfRZIm9Yo1WteoxsuEajPE="
+typstDeps = []
+description = "Parse and visualize lambda calculus expressions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/iuy1/lambda"
+
 [lambdabus."0.1.0"]
 url = "https://packages.typst.org/preview/lambdabus-0.1.0.tar.gz"
 hash = "sha256-+6YRgcUR930JrAkv27NSM5fEKw4jC84wBCQXNBgSGuY="
@@ -20045,6 +22154,30 @@ license = [
 ]
 homepage = "https://github.com/Marmare314/lemmify"
 
+[lemming."0.3.1"]
+url = "https://packages.typst.org/preview/lemming-0.3.1.tar.gz"
+hash = "sha256-XmJzsktyzupCcHoGo76NVe8MgbFc7ZJYIrtgP0adP34="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Math environments working similar to native elements"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://codeberg.org/fgolke/typst-lemming"
+
+[lemming."0.3.0"]
+url = "https://packages.typst.org/preview/lemming-0.3.0.tar.gz"
+hash = "sha256-Ive3tXPkbHwmwKb391pW+wDOvUe+X2w5WkNUR9p8zQ0="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Math environments working similar to native elements"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://codeberg.org/fgolke/typst-lemming"
+
 [lemming."0.2.0"]
 url = "https://packages.typst.org/preview/lemming-0.2.0.tar.gz"
 hash = "sha256-g9mEhXhOtxu4ETuJ/kNylsegauyDnD67NL33DONA3jU="
@@ -20703,6 +22836,17 @@ license = [
 ]
 homepage = "https://codeberg.org/mononym/typst-ulb-phd-cover"
 
+[luminar-cv."0.1.0"]
+url = "https://packages.typst.org/preview/luminar-cv-0.1.0.tar.gz"
+hash = "sha256-9nfeONomkaAC4uwIZx8h61sHjgv/IC5aWbE27twMO3Y="
+typstDeps = [
+    "fontawesome_0_6_1",
+]
+description = "A clean, modular CV template with FontAwesome icons, customizable colors, and support for academic publications"
+license = [
+    "MIT",
+]
+
 [lure."0.2.0"]
 url = "https://packages.typst.org/preview/lure-0.2.0.tar.gz"
 hash = "sha256-ruRclPuzCf8v7rnFjJolVgn3mG3LgK8ZwJ6mtw/sHKc="
@@ -20812,6 +22956,16 @@ license = [
 ]
 homepage = "https://github.com/Moka-Reads/machiatto"
 
+[magic-isprs."0.1.0"]
+url = "https://packages.typst.org/preview/magic-isprs-0.1.0.tar.gz"
+hash = "sha256-qi6zaeVo+ZD+Yzrqq3HPwgRe2ZylZ1bQINqrHuCvaOo="
+typstDeps = []
+description = "Paper for the International Society for Photogrammetry and Remote Sensing (ISPRS"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/alexandre-bry/ISPRS-Typst-Template"
+
 [magnificent-misq."0.1.0"]
 url = "https://packages.typst.org/preview/magnificent-misq-0.1.0.tar.gz"
 hash = "sha256-u67icuKSV3fIc62ihGL6slNEOX+vxU/DyeLUK/FbISE="
@@ -20929,6 +23083,18 @@ license = [
 ]
 homepage = "https://github.com/l0uisgrange/manifesto"
 
+[mannot."0.4.0"]
+url = "https://packages.typst.org/preview/mannot-0.4.0.tar.gz"
+hash = "sha256-mXRk+vGrEh4Dwjz9Ow8TqvB0dOlmArsB4kYRfOw9IpM="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "A package for marking and annotating in math blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/mannot"
+
 [mannot."0.3.3"]
 url = "https://packages.typst.org/preview/mannot-0.3.3.tar.gz"
 hash = "sha256-J/3lXe+tRQ9kDma1mplsMPQ0UKtikk8pTMde1QwdsSg="
@@ -21207,6 +23373,16 @@ license = [
 ]
 homepage = "https://github.com/senaalem/ISMIN_reports_template"
 
+[maquette."0.1.1"]
+url = "https://packages.typst.org/preview/maquette-0.1.1.tar.gz"
+hash = "sha256-y9mtIyb4LzX1Fp4eIeZth3OVgC+Jnf4iB3DE6XasQdA="
+typstDeps = []
+description = "🫖 Render 3D models (PLY, STL, OBJ) as SVG or PNG images"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/maquette"
+
 [maquette."0.1.0"]
 url = "https://packages.typst.org/preview/maquette-0.1.0.tar.gz"
 hash = "sha256-XNBn6AqG/4jG23pCrplht8L4/sqMANRfVZ6OILsTSEA="
@@ -21493,6 +23669,18 @@ license = [
 ]
 homepage = "https://github.com/Carlos-Mero/may"
 
+[mazed."0.1.1"]
+url = "https://packages.typst.org/preview/mazed-0.1.1.tar.gz"
+hash = "sha256-J3NgsRHkwIkNl+pcoynxqKeSZ56GU+/RTeCt5VmtYnc="
+typstDeps = [
+    "suiji_0_5_1",
+]
+description = "Maze generator"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/beling/mazed"
+
 [mazed."0.1.0"]
 url = "https://packages.typst.org/preview/mazed-0.1.0.tar.gz"
 hash = "sha256-BKS52/P0WVjDv9MayZM70iT0sHQbgchEX9WHoT9Wnsc="
@@ -21589,6 +23777,26 @@ license = [
 ]
 homepage = "https://github.com/1zumiSagiri/mcx"
 
+[meander."0.4.4"]
+url = "https://packages.typst.org/preview/meander-0.4.4.tar.gz"
+hash = "sha256-AhHfssbVmLbX/74YwMRCJaIiJtjOtiaQVxg11czUDYo="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
+[meander."0.4.3"]
+url = "https://packages.typst.org/preview/meander-0.4.3.tar.gz"
+hash = "sha256-CYFK0WUC8WN/kfFkedUhzHzd6hzvShHu+8tu5FbejzI="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
 [meander."0.4.2"]
 url = "https://packages.typst.org/preview/meander-0.4.2.tar.gz"
 hash = "sha256-2b15mv36R2LQe2n6bc9NK/L6gr5BZNXnFMkHV/DRs3I="
@@ -21798,6 +24006,18 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/mephistypsteles"
 
+[meppp."0.2.2"]
+url = "https://packages.typst.org/preview/meppp-0.2.2.tar.gz"
+hash = "sha256-h0oBRPVrcxz9ByQUnNmAOVpBuZYvbvia2s7D1KuP2YM="
+typstDeps = [
+    "cuti_0_2_1",
+]
+description = "Template for modern physics experiment reports at the Physics School of PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/meppp"
+
 [meppp."0.2.1"]
 url = "https://packages.typst.org/preview/meppp-0.2.1.tar.gz"
 hash = "sha256-tvLTyqXGm9S51yXFuHglYjZc2c4CYsW5CA3qv95pnFI="
@@ -21860,6 +24080,17 @@ license = [
 ]
 homepage = "https://github.com/bernsteining/mercator/"
 
+[merman."0.1.0"]
+url = "https://packages.typst.org/preview/merman-0.1.0.tar.gz"
+hash = "sha256-NR7ElPGfLkLHlURHtNhzWkBftDSkqDtPnwiVl5fCENc="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
 [messeji."0.3.0"]
 url = "https://packages.typst.org/preview/messeji-0.3.0.tar.gz"
 hash = "sha256-vqIQjUdm4KvrDNTr5SnWqzVwSkG/dRVvQy/0W6o0P/g="
@@ -21997,6 +24228,16 @@ license = [
 ]
 homepage = "https://github.com/patrixr/metronic-cv"
 
+[metropole-report."0.1.0"]
+url = "https://packages.typst.org/preview/metropole-report-0.1.0.tar.gz"
+hash = "sha256-JMKL+VVl+Oap2MHSdbCYyhXmn6E/id9Hia1msiggJOk="
+typstDeps = []
+description = "Modern reports with a strong typographic hierarchy"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/haydn/metropole-report"
+
 [metropolis-polylux."0.1.0"]
 url = "https://packages.typst.org/preview/metropolis-polylux-0.1.0.tar.gz"
 hash = "sha256-2e/etvchGyyih2CsOwBBeQYxe6Ak/H3o25k6wApEMWg="
@@ -22060,6 +24301,18 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/min-article"
 
+[min-book."1.5.0"]
+url = "https://packages.typst.org/preview/min-book-1.5.0.tar.gz"
+hash = "sha256-tVxJ0vJ3/oZWz3B6wvtQ4RVOsqYT2cHTW1uBRNqGW0o="
+typstDeps = [
+    "min-manual_1_4_0",
+]
+description = "Simple and complete books without introducing new syntax"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/mayconfmelo/min-book"
+
 [min-book."1.4.0"]
 url = "https://packages.typst.org/preview/min-book-1.4.0.tar.gz"
 hash = "sha256-BDf71gU+9LPFdi3iDei3TuEqirev65ywTKy2ITPcsvI="
@@ -22262,6 +24515,20 @@ license = [
 ]
 homepage = "https://github.com/Dav1com/minerva-report-fcfm"
 
+[minerva-thesis."0.2.2"]
+url = "https://packages.typst.org/preview/minerva-thesis-0.2.2.tar.gz"
+hash = "sha256-4cBh4CjYwfSq06mnx1wzsi5yl5TAJWzYQQWPGx5230Y="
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
 [minerva-thesis."0.2.1"]
 url = "https://packages.typst.org/preview/minerva-thesis-0.2.1.tar.gz"
 hash = "sha256-u80YYYEXtvZ1GkCg1LLiKiEHsQS6SrVCseUMPcd6Nvw="
@@ -22953,6 +25220,20 @@ license = [
 ]
 homepage = "https://github.com/mosrat/modern-bnu-thesis"
 
+[modern-buaa-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/modern-buaa-thesis-0.3.0.tar.gz"
+hash = "sha256-8j2ty7eFPROZOABsC6qqW2otByUupHy5pYHRaodkcC0="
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
 [modern-buaa-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/modern-buaa-thesis-0.2.0.tar.gz"
 hash = "sha256-AwXlmsb8Nitn+DhxHhK3W/O4/9B1du/x/8tv7CeQ938="
@@ -23594,6 +25875,18 @@ license = [
 ]
 homepage = "https://github.com/Paulkm2006/modern-hust-cs-report"
 
+[modern-hust-cse-report."0.1.3"]
+url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.3.tar.gz"
+hash = "sha256-gdXbTYA5tIk8xgkbivuaUKoLyOQEMbYYEEjUCdZyJh8="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial lab report template for the School of Cyber Science and Engineering at HUST"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/DzmingLi/hust-cse-report"
+
 [modern-hust-cse-report."0.1.2"]
 url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.2.tar.gz"
 hash = "sha256-eCo7GG7YjSSuDYCjh9L9dAQ28Vw23wgKkoHv+/BAUpM="
@@ -24120,6 +26413,19 @@ license = [
 ]
 homepage = "https://github.com/peterpf/modern-typst-resume"
 
+[modern-ruc-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/modern-ruc-thesis-0.1.3.tar.gz"
+hash = "sha256-eVVMnuQ5KGjudLhRhK5J3mAPuHE0iKKRT1xrVAm9xSk="
+typstDeps = [
+    "cuti_0_4_0",
+    "pointless-size_0_1_2",
+]
+description = "中国人民大学本科生毕业论文 Typst 模板。Modern Renmin University of China Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ruc-thesis/modern-ruc-thesis"
+
 [modern-ruc-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/modern-ruc-thesis-0.1.2.tar.gz"
 hash = "sha256-6EScOO3q5Z1qeU8WoWe/Hfahup/i/f+geE9Gga8+2RY="
@@ -24622,6 +26928,21 @@ license = [
 ]
 homepage = "https://github.com/Duolei-Wang/sustech-thesis-typst"
 
+[modern-swjtu-thesis."0.1.4"]
+url = "https://packages.typst.org/preview/modern-swjtu-thesis-0.1.4.tar.gz"
+hash = "sha256-tPRSBcHMyLFZc6lkHcOqPbw6XOGyYwi1XO/I6XtIpKY="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+    "pinit_0_2_2",
+    "tablex_0_0_9",
+]
+description = "A modern thesis template for Southwest Jiaotong University (SWJTU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/somnus0917/modern-swjtu-thesis"
+
 [modern-swjtu-thesis."0.1.3"]
 url = "https://packages.typst.org/preview/modern-swjtu-thesis-0.1.3.tar.gz"
 hash = "sha256-QDBoy3Qf/JrKV3MpIZ7fuU/122tOOFiY2oMBpQTVKPE="
@@ -24853,6 +27174,37 @@ license = [
     "MIT",
 ]
 
+[modern-tongji-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-tongji-thesis-0.2.0.tar.gz"
+hash = "sha256-1pBFLwSX+ckcoPw+R4QUfrUxE2EIoAQOmDoGuuDR8mc="
+typstDeps = [
+    "algo_0_3_6",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "equate_0_3_3",
+    "gb7714-bilingual_0_2_3",
+    "theorion_0_6_0",
+    "wordometer_0_1_5",
+]
+description = "同济大学本科生毕业论文 Typst 模板 | Tongji University Undergraduate Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TJ-CSCCG/modern-tongji-thesis"
+
+[modern-tud-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/modern-tud-thesis-1.0.0.tar.gz"
+hash = "sha256-WPiAc5Aoy4qpk9vzyzquk63kcxTrXhmxJrE76qGpHf8="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Unofficial Thesis Template for Dresden University of Technology (TUD"
+license = [
+    "ISC",
+]
+homepage = "https://codeberg.org/gwehrle/modern-tud-thesis"
+
 [modern-tust-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-tust-thesis-0.1.0.tar.gz"
 hash = "sha256-KatLOewjQMGOgyEhXWi7KkJBFHk6vXA+YcnXxBc6fvY="
@@ -25110,6 +27462,18 @@ license = [
 ]
 homepage = "https://github.com/eduardz1/unito-typst-template"
 
+[modern-upc-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-upc-thesis-0.2.0.tar.gz"
+hash = "sha256-EoNB1birku5XVU5pEcxIQ9Ubi9s9bSDBuexEJvydSi4="
+typstDeps = [
+    "gb7714-bilingual_0_2_3",
+]
+description = "中国石油大学（华东）本科毕设论文模板。A template for bachelor's thesis of China University of Petroleum (East China"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ttOwwA/ts-upc-thesis-typst"
+
 [modern-upc-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-upc-thesis-0.1.0.tar.gz"
 hash = "sha256-KurwgQb1IyhSt8kasgysDUUoPkuoL+WbJCmiCQnfP3M="
@@ -25722,6 +28086,16 @@ license = [
 ]
 homepage = "https://github.com/jonathandip/modiagram"
 
+[modpattern."0.2.0"]
+url = "https://packages.typst.org/preview/modpattern-0.2.0.tar.gz"
+hash = "sha256-C1v2OIhLnGQj3KmBlCk3528+qObU6ZfsA4XVOYL3yJY="
+typstDeps = []
+description = "Fixing tilings/patterns on its edges"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ludwig-austermann/modpattern"
+
 [modpattern."0.1.0"]
 url = "https://packages.typst.org/preview/modpattern-0.1.0.tar.gz"
 hash = "sha256-v6B3MyZ2A15rjM/vQVrcViYNIduoW08KzrYyq9tkTRw="
@@ -25744,6 +28118,18 @@ license = [
 ]
 homepage = "https://github.com/Universitaet-Bremen/typst-template-slides"
 
+[molchemist."0.1.2"]
+url = "https://packages.typst.org/preview/molchemist-0.1.2.tar.gz"
+hash = "sha256-o2mhQLggGNnrC7nTNHGqcfk7W068RPMMzTYkA9Ni/IY="
+typstDeps = [
+    "alchemist_0_2_0",
+]
+description = "Render chemical structures from Molfile, SDF, and SMILES data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molchemist"
+
 [molchemist."0.1.1"]
 url = "https://packages.typst.org/preview/molchemist-0.1.1.tar.gz"
 hash = "sha256-mJxalsZnj9hO5X+c93sx+Ea9s1JNV6Mamc51+gwOloU="
@@ -25768,6 +28154,30 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[molfig."0.1.1"]
+url = "https://packages.typst.org/preview/molfig-0.1.1.tar.gz"
+hash = "sha256-iTn8VjxqjpeBdatua0Kunki0gRuw/x7BtfPI//teEM0="
+typstDeps = [
+    "maquette_0_1_0",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
+[molfig."0.1.0"]
+url = "https://packages.typst.org/preview/molfig-0.1.0.tar.gz"
+hash = "sha256-dgHXl0AZCiFlWD7FMKXogTeKV1R9Q+HeqHRPU7KrK6U="
+typstDeps = [
+    "maquette_0_1_0",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
 [monet-touying-cdu."1.0.0"]
 url = "https://packages.typst.org/preview/monet-touying-cdu-1.0.0.tar.gz"
 hash = "sha256-a6iTNOes9nMw5x9JeHZfUt9qPy7C7AoPteVaHsVHxrI="
@@ -26077,6 +28487,22 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/natrix"
 
+[navigator."0.1.6"]
+url = "https://packages.typst.org/preview/navigator-0.1.6.tar.gz"
+hash = "sha256-6QZ7Aluf0iVJnZlHSLxLm0/CDFLRQlxBZVIXyRNm4QY="
+typstDeps = [
+    "diatypst_0_9_3",
+    "polylux_0_4_0",
+    "presentate_0_2_6",
+    "touying_0_7_4",
+    "typslides_1_3_3",
+]
+description = "Navigation tools for presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-navigator"
+
 [navigator."0.1.5"]
 url = "https://packages.typst.org/preview/navigator-0.1.5.tar.gz"
 hash = "sha256-7VgIBF/oAoFaI8xoHqFvQtxzzFX4shbR528S4pBZZMY="
@@ -26179,6 +28605,32 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-cv."1.2.0"]
+url = "https://packages.typst.org/preview/neat-cv-1.2.0.tar.gz"
+hash = "sha256-MHUVLi5duTeGJjC/Ur8D1sjU6Y60nHrDDIDnOkOEYYM="
+typstDeps = [
+    "datify_1_0_1",
+    "fontawesome_0_6_1",
+]
+description = "A modern and elegant CV template, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
+[neat-cv."1.1.0"]
+url = "https://packages.typst.org/preview/neat-cv-1.1.0.tar.gz"
+hash = "sha256-YJFTXkR/21db96e19Ple6YrRbhOFUY8U2kgqLA/PklU="
+typstDeps = [
+    "datify_1_0_1",
+    "fontawesome_0_6_1",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
 [neat-cv."1.0.0"]
 url = "https://packages.typst.org/preview/neat-cv-1.0.0.tar.gz"
 hash = "sha256-dHwClZMBD5rCRfvgyGCOLF7vIrnT/70Wpaly4ZAXmWI="
@@ -26488,6 +28940,16 @@ license = [
 ]
 homepage = "https://github.com/mayconfmelo/nexus-tools"
 
+[nidaros-ntnu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/nidaros-ntnu-thesis-0.1.0.tar.gz"
+hash = "sha256-90fy/E1JclyGdfcSIJ0/MjCrlVN/Uq/SufuCn1XVjvY="
+typstDeps = []
+description = "Master's thesis at NTNU"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Lima98/nidaros-ntnu-thesis"
+
 [nifty-ntnu-thesis."0.1.3"]
 url = "https://packages.typst.org/preview/nifty-ntnu-thesis-0.1.3.tar.gz"
 hash = "sha256-GU/OcgxTdR4WgoOs6Sa9cmLT0emtGyci2dkhFXSViRg="
@@ -26586,6 +29048,16 @@ license = [
 ]
 homepage = "https://github.com/PentaPhi/nine-patch"
 
+[niram-css."0.2.0"]
+url = "https://packages.typst.org/preview/niram-css-0.2.0.tar.gz"
+hash = "sha256-UPdJwy88rPFcyPdq0yiT5HAsK6kr7VFgRIeXOaN7N10="
+typstDeps = []
+description = "Access all 147 standard CSS color names"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/niram-css"
+
 [niram-css."0.1.0"]
 url = "https://packages.typst.org/preview/niram-css-0.1.0.tar.gz"
 hash = "sha256-PHcYJreCtl76p9OOPEGQlZ1IZV650rJAOvQnONFoFc4="
@@ -26596,6 +29068,26 @@ license = [
 ]
 homepage = "https://github.com/nandac/niram-css"
 
+[nomos."0.1.0"]
+url = "https://packages.typst.org/preview/nomos-0.1.0.tar.gz"
+hash = "sha256-FmJ3agk35e7KzCAqLywNIXT5C5TTO3xRiGHPYvl/qyk="
+typstDeps = []
+description = "A nomenclature package for managing symbol descriptions, values, units, and domains of definition"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eiglss/nomos"
+
+[non-unlabeled."0.2.0"]
+url = "https://packages.typst.org/preview/non-unlabeled-0.2.0.tar.gz"
+hash = "sha256-C0SSSI3oMfNCtr682qi3FbTxFEw2b828Ymfgm9yTftg="
+typstDeps = []
+description = "Don't number unlabeled objects"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ravasioluca/packages"
+
 [non-unlabeled."0.1.0"]
 url = "https://packages.typst.org/preview/non-unlabeled-0.1.0.tar.gz"
 hash = "sha256-89+EAQrpMTjo7RHhr1HbkBQFq005up/A8OuFNiAymaI="
@@ -26605,6 +29097,16 @@ license = [
     "MIT",
 ]
 
+[nonodraw."1.0.0"]
+url = "https://packages.typst.org/preview/nonodraw-1.0.0.tar.gz"
+hash = "sha256-nwhM3WP83llAe+1MvxaVLKGVv2uk/GipAkTGtBanOW0="
+typstDeps = []
+description = "Functions for rendering nonogram puzzles in a customizable manner"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dayala1/nonodraw"
+
 [nonsense."0.1.0"]
 url = "https://packages.typst.org/preview/nonsense-0.1.0.tar.gz"
 hash = "sha256-MhY+xzfZ3HcdEd7NFVOIeGoip9+xZBTP4qt+Jo12lI4="
@@ -26625,6 +29127,16 @@ license = [
 ]
 homepage = "https://github.com/jonaspleyer/nordic-typst"
 
+[normale-internship."0.1.0"]
+url = "https://packages.typst.org/preview/normale-internship-0.1.0.tar.gz"
+hash = "sha256-ObVTSbU5jVwXg9TnKgxDH+8ZQ0SzIZBjfuSqFj4NwEY="
+typstDeps = []
+description = "A unofficial template for internship reports at ENS Paris-Saclay"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Gavroche1/typst-report-template-ens/"
+
 [not-jku-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/not-jku-thesis-0.2.0.tar.gz"
 hash = "sha256-73PcYUmXirUoOD2ya89J0GqI/lZtt9Z3FXcRqAqnwDk="
@@ -26758,6 +29270,19 @@ license = [
 ]
 homepage = "https://github.com/FlandiaYingman/note-me"
 
+[noteworthy."0.4.0"]
+url = "https://packages.typst.org/preview/noteworthy-0.4.0.tar.gz"
+hash = "sha256-QleTxxjKKuHG6qmHhBJS9ydphKF+VuVIbtPz6kxXxHc="
+typstDeps = [
+    "showybox_2_0_4",
+    "theoretic_0_3_1",
+]
+description = "Mathematics notes for modern classrooms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tarunjana/noteworthy"
+
 [noteworthy."0.3.0"]
 url = "https://packages.typst.org/preview/noteworthy-0.3.0.tar.gz"
 hash = "sha256-RneYtyLo7AiVYK33PswlnqwJCIe87Y6uCb1G42dD0fM="
@@ -26890,6 +29415,32 @@ license = [
     "MIT",
 ]
 
+[ntust-thesis-unofficial."1.1.0"]
+url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.1.0.tar.gz"
+hash = "sha256-vs29UEFyy8PGzge1eoHYQ9qbIBW5W18k2pSzm81Q4Bk="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cuti_0_4_0",
+]
+description = "臺灣科技大學論文模板。Thesis template for National Taiwan University of Science and Technology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/8LWXpg/ntust-thesis-unofficial-typst"
+
+[ntust-thesis-unofficial."1.0.2"]
+url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.0.2.tar.gz"
+hash = "sha256-pB8m2J+I768SFLyoBE9+/war0LnXLIEi2kPiaDq5zBY="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "cuti_0_4_0",
+]
+description = "臺灣科技大學論文模板。Thesis template for National Taiwan University of Science and Technology"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/8LWXpg/ntust-thesis-unofficial-typst"
+
 [ntust-thesis-unofficial."1.0.1"]
 url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.0.1.tar.gz"
 hash = "sha256-AKOT/+vE7C2QE2D//8faYmSba7Jme1nU6O0kaH3qPxQ="
@@ -26928,6 +29479,16 @@ license = [
 ]
 homepage = "https://github.com/j-mueller/typst-vegalite"
 
+[num2words."0.2.0"]
+url = "https://packages.typst.org/preview/num2words-0.2.0.tar.gz"
+hash = "sha256-/oTKNCxRuxAzOUrvEzsxA+Jjldyun42PuA7dVltPzmw="
+typstDeps = []
+description = "Convert numbers to their written word form"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/mariovagomarzal/typst-num2words"
+
 [num2words."0.1.0"]
 url = "https://packages.typst.org/preview/num2words-0.1.0.tar.gz"
 hash = "sha256-rImaIunyGukjRVf1Due8aff0C+SklvGmHRa+FP+76m8="
@@ -27221,6 +29782,18 @@ license = [
 ]
 homepage = "https://github.com/jdpieck/oasis-align"
 
+[obelisk."0.1.0"]
+url = "https://packages.typst.org/preview/obelisk-0.1.0.tar.gz"
+hash = "sha256-ea7LWzmv8tFT8ey/QgC/LAkVcboKjvCOaAtlYJUMeuE="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "A high-precision, print-ready, Bauhaus-inspired note-taking template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/atzlt/obelisk-template"
+
 [obsidius."0.1.1"]
 url = "https://packages.typst.org/preview/obsidius-0.1.1.tar.gz"
 hash = "sha256-+kc5cNaQMYbvMlnk7uROWS4bDMkHEiCPQsWOlzjJqXA="
@@ -27307,6 +29880,16 @@ license = [
 ]
 homepage = "https://github.com/huanhe4096/packages"
 
+[oicana."0.2.0"]
+url = "https://packages.typst.org/preview/oicana-0.2.0.tar.gz"
+hash = "sha256-06pjHFvmRc3Gr23cZJu7hT47UbKTXay2lw9bEjFdSCk="
+typstDeps = []
+description = "PDF templating across multiple platforms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oicana/oicana"
+
 [oicana."0.1.1"]
 url = "https://packages.typst.org/preview/oicana-0.1.1.tar.gz"
 hash = "sha256-HB+1D8Skq4yg/r5/klwJvRMQxTP5cPe2wPnn0nynvaI="
@@ -27636,6 +30219,16 @@ license = [
 ]
 homepage = "https://github.com/andrea-orione/orionotes"
 
+[ornamentalyst."0.1.0"]
+url = "https://packages.typst.org/preview/ornamentalyst-0.1.0.tar.gz"
+hash = "sha256-BY+T0CUtWbwNq7ICACNA9zDYAkpGpdC9HLBjQtCBE9w="
+typstDeps = []
+description = "Draw vector ornaments"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://codeberg.org/thuiop/ornamentalyst"
+
 [ose-pic."0.1.2"]
 url = "https://packages.typst.org/preview/ose-pic-0.1.2.tar.gz"
 hash = "sha256-fSpESjkmHggbvMRPF5h/Pe4+HpqXcZMDsEquD/2Hjfg="
@@ -28172,6 +30765,29 @@ license = [
 ]
 homepage = "https://github.com/sebmestrallet/typst-paris-saclay-thesis-flat"
 
+[parize."0.2.1"]
+url = "https://packages.typst.org/preview/parize-0.2.1.tar.gz"
+hash = "sha256-IlUprjImuJP6Vl9KilxdVwR2+ECY2fY9gBlO3vt2x0k="
+typstDeps = []
+description = "Make block-level elements to be part of paragraphs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tianyi-smile/parize"
+
+[parize."0.2.0"]
+url = "https://packages.typst.org/preview/parize-0.2.0.tar.gz"
+hash = "sha256-G/VeodWze6jOiJXLQYbnaLWJcaVicYkNRAeTlWNAr4w="
+typstDeps = [
+    "theorion_0_6_0",
+    "zebraw_0_6_3",
+]
+description = "Make block-level elements to be part of paragraphs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tianyi-smile/parize"
+
 [parize."0.1.0"]
 url = "https://packages.typst.org/preview/parize-0.1.0.tar.gz"
 hash = "sha256-7l2i0StYNFmESU8p2VQdj/mOXXGisoARLIv3HtXb5qM="
@@ -28182,6 +30798,21 @@ license = [
 ]
 homepage = "https://github.com/tianyi-smile/parize"
 
+[parsely."0.1.1"]
+url = "https://packages.typst.org/preview/parsely-0.1.1.tar.gz"
+hash = "sha256-cQdntwQekqxRsEzVLuI3eOQakeUzIp5Z/xR2w8ayyFc="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-venn_0_2_0",
+    "lilaq_0_6_0",
+    "pariman_0_2_2",
+]
+description = "Parse equations and content into expression trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jollywatt/typst-parsely"
+
 [parsely."0.1.0"]
 url = "https://packages.typst.org/preview/parsely-0.1.0.tar.gz"
 hash = "sha256-7KqZ9d+ZcAOXCg8/Hww3WGBYoNot014M3Qc8f+ejioI="
@@ -28873,6 +31504,45 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.5.11"]
+url = "https://packages.typst.org/preview/phonokit-0.5.11.tar.gz"
+hash = "sha256-T7Xg3XTfxYa3PMl0ossVJ6mhI24F9S67nR0uo8zmqUc="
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
+[phonokit."0.5.10"]
+url = "https://packages.typst.org/preview/phonokit-0.5.10.tar.gz"
+hash = "sha256-pRVI8KB+I4Xadt/16qXGzceBL+0PsaQU2TanAGFT02w="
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
+[phonokit."0.5.9"]
+url = "https://packages.typst.org/preview/phonokit-0.5.9.tar.gz"
+hash = "sha256-LhbFU+nw/Qpqd2g/vCf1kezp+Yc3r+uIXxbzq7HAF6o="
+typstDeps = [
+    "cetz_0_5_0",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.5.8"]
 url = "https://packages.typst.org/preview/phonokit-0.5.8.tar.gz"
 hash = "sha256-2jLw9i5b9S0un7T1p9ehm87i8DUTzL5u1TXIDXtXm5k="
@@ -29225,6 +31895,18 @@ license = [
 ]
 homepage = "https://github.com/Leedehai/typst-physics"
 
+[pi-games."0.1.0"]
+url = "https://packages.typst.org/preview/pi-games-0.1.0.tar.gz"
+hash = "sha256-o0f7Yge6O41+pFO85HVQkmPl2DYxwM1xnUV6jL0OpGM="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw normal-form and extensive-form game-theory diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/piotr-m-kuszewski/Pi_games_Typst"
+
 [pigmentpedia."0.3.3"]
 url = "https://packages.typst.org/preview/pigmentpedia-0.3.3.tar.gz"
 hash = "sha256-xPFb9o+dHTfWvV0Hs1wuhcTniZH6SnsC0zPSwDcPayo="
@@ -29343,6 +32025,16 @@ license = [
 ]
 homepage = "https://github.com/Mc-Zen/pillar"
 
+[pillole."0.1.0"]
+url = "https://packages.typst.org/preview/pillole-0.1.0.tar.gz"
+hash = "sha256-c3kpojX/Cb1PMTTEIBAkKjPmL+vLIvtoBjaORaSmjN4="
+typstDeps = []
+description = "Multi-line bi-colored GitLab-style scoped labels (pills"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/adrfantini/typst-scoped-pills"
+
 [pinit."0.2.2"]
 url = "https://packages.typst.org/preview/pinit-0.2.2.tar.gz"
 hash = "sha256-LrU47e/kXmEF5NIkpV07gNBQb8Rz+T81kiok48RspS4="
@@ -29532,6 +32224,18 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[pivot."0.1.0"]
+url = "https://packages.typst.org/preview/pivot-0.1.0.tar.gz"
+hash = "sha256-v9HEA7ab2OhF5WXY3Ry7D90/w2OTZOiPV7jo1etr3C0="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw diagrams for Cyber Threat Intelligence (CTI) analysis"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/cybermallard/typst-pivot"
+
 [pixel-family."0.2.1"]
 url = "https://packages.typst.org/preview/pixel-family-0.2.1.tar.gz"
 hash = "sha256-Tr7b0u7ZcuUH5Qt+xPi9xo7jXnZLLL3ibQYeNXeM7bQ="
@@ -29896,6 +32600,25 @@ license = [
 ]
 homepage = "https://github.com/dangh3014/postercise/"
 
+[povrayst."0.1.0"]
+url = "https://packages.typst.org/preview/povrayst-0.1.0.tar.gz"
+hash = "sha256-IcYqhugCYAOYP7jqJKwPH068zSUBGKGpRcPhpk8BFFI="
+typstDeps = []
+description = "🪩 Declarative raytracing"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/bernsteining/povrayst"
+
+[precis-upb-cs."0.1.0"]
+url = "https://packages.typst.org/preview/precis-upb-cs-0.1.0.tar.gz"
+hash = "sha256-C5tIBf5U1ub/xLPwQOJyKuG+gA86fj4FwrwZ7yyHNYo="
+typstDeps = []
+description = "Thesis template for the Faculty of Automatic Control and Computers at UNSTPB (Universitatea Națională de Știință și Tehnologie Politehnica București"
+license = [
+    "MIT",
+]
+
 [preprintx."0.1.0"]
 url = "https://packages.typst.org/preview/preprintx-0.1.0.tar.gz"
 hash = "sha256-BiNhERcjuSbBkT53vlGAaBEfdMo/u0shTLRQMfgoyPw="
@@ -29929,6 +32652,18 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.2.6"]
+url = "https://packages.typst.org/preview/presentate-0.2.6.tar.gz"
+hash = "sha256-cSE4OJZRBVgOuCFsX6ufkGfzoIP3rDyYGKEKepSeLek="
+typstDeps = [
+    "navigator_0_1_5",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [presentate."0.2.5"]
 url = "https://packages.typst.org/preview/presentate-0.2.5.tar.gz"
 hash = "sha256-zkqYaewrwUR+02Z6vA3ooxZRxRz/ynQ80BVPYvKBf6Y="
@@ -30003,6 +32738,36 @@ license = [
 ]
 homepage = "https://github.com/pacaunt/typst-presentate"
 
+[presio."0.2.1"]
+url = "https://packages.typst.org/preview/presio-0.2.1.tar.gz"
+hash = "sha256-RI9CHcMsTuCjMNB2faiwHe29CTzdL5oi7SLNeJWFlmw="
+typstDeps = []
+description = "Attach speaker notes and embedded media to PDF slides for presio.xyz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benedict-armstrong/presio-typst-package"
+
+[presio."0.2.0"]
+url = "https://packages.typst.org/preview/presio-0.2.0.tar.gz"
+hash = "sha256-7PJH7llBkHknodvQaT1UMAR6cLvzrAkJs8b1BEs3tLw="
+typstDeps = []
+description = "Attach speaker notes and embedded media to PDF slides for presio.xyz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benedict-armstrong/presio-typst-package"
+
+[presio."0.1.0"]
+url = "https://packages.typst.org/preview/presio-0.1.0.tar.gz"
+hash = "sha256-W11ZyzMbJTa1r4/x+6MTHQLS+Ano9OAfiIceOpgenN8="
+typstDeps = []
+description = "Attach speaker notes and embedded media to PDF slides for presio.xyz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benedict-armstrong/presio-typst-package"
+
 [pretty-hdm-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/pretty-hdm-thesis-0.1.1.tar.gz"
 hash = "sha256-wIT0YhzFOSCivAxr5Aij6ihClOQF9BAbGF552F/N93M="
@@ -30027,6 +32792,26 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.8.0"]
+url = "https://packages.typst.org/preview/primaviz-0.8.0.tar.gz"
+hash = "sha256-W4EDa/SL/UB/fGYhfWSpzwGzwZ6T8kLhyyN9xNJqghE="
+typstDeps = []
+description = "A charting library with 50+ chart types, 7 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.7.0"]
+url = "https://packages.typst.org/preview/primaviz-0.7.0.tar.gz"
+hash = "sha256-+LjIJcrChwJCLSelN+S5AFm4TEXV6wSZxi6WZi23ROk="
+typstDeps = []
+description = "A pure-Typst charting library with 50+ chart types, 6 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [primaviz."0.6.0"]
 url = "https://packages.typst.org/preview/primaviz-0.6.0.tar.gz"
 hash = "sha256-05PMc9jmuR0JwRswMqgW36171w269Xmq8kTQpnrsmaY="
@@ -30067,6 +32852,16 @@ license = [
 ]
 homepage = "https://github.com/phiat/primaviz"
 
+[primeone."1.0.0"]
+url = "https://packages.typst.org/preview/primeone-1.0.0.tar.gz"
+hash = "sha256-lUpxInJKvWzqhvNcYMHJIXiKzdK6lMZ0Cqygp0JlgdE="
+typstDeps = []
+description = "A modern template bringing themed UI components like cards, badges, and messages to your documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/simon-eller/primeone-typst"
+
 [prismath."0.1.0"]
 url = "https://packages.typst.org/preview/prismath-0.1.0.tar.gz"
 hash = "sha256-O7PaP1OUcba6j5MBMOmggdPAQDsQkJT5O8RgjP6qfjs="
@@ -30211,6 +33006,22 @@ license = [
 ]
 homepage = "https://github.com/david-davies/typst-prooftree"
 
+[proteograph."0.2.3"]
+url = "https://packages.typst.org/preview/proteograph-0.2.3.tar.gz"
+hash = "sha256-cwa/+WT8f9dV9CMTDYUv0Tr7y2zVk26h8y7/cA3QRBE="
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
 [proteograph."0.2.2"]
 url = "https://packages.typst.org/preview/proteograph-0.2.2.tar.gz"
 hash = "sha256-J64mp+6p7wLsg5/E6at/kO7XqWXVbS7Xv50R0qb6n2c="
@@ -30273,6 +33084,18 @@ license = [
 ]
 homepage = "https://codeberg.org/olangella/proteograph"
 
+[proxim."0.1.0"]
+url = "https://packages.typst.org/preview/proxim-0.1.0.tar.gz"
+hash = "sha256-avByERcngeCsrfW8Z8m6Sk3d5cwhzzQAYomp7wyaz0I="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Labeled rectangular nodes and routed edges for drawing block diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nils-TUD/typst-proxim"
+
 [psl-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/psl-thesis-0.1.0.tar.gz"
 hash = "sha256-MxuFFtr0ZQ74qipJ4W9mRGBl03ehXeTXF2INoFaFOcY="
@@ -30692,6 +33515,26 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/qooklet.git"
 
+[quan."0.2.1"]
+url = "https://packages.typst.org/preview/quan-0.2.1.tar.gz"
+hash = "sha256-QfRqmwT8hPpTRQymPtDi3OkAh5fjfsUDmIAfAGp9aMY="
+typstDeps = []
+description = "Circled numbers / 带圈数字"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-quan"
+
+[quan."0.2.0"]
+url = "https://packages.typst.org/preview/quan-0.2.0.tar.gz"
+hash = "sha256-yCXAY4KNfhMDF54HPexQm8UUUR2TRsD6H2PQiA+AAio="
+typstDeps = []
+description = "Circled numbers / 带圈数字"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-quan"
+
 [quan."0.1.0"]
 url = "https://packages.typst.org/preview/quan-0.1.0.tar.gz"
 hash = "sha256-fjw0vFO0gmqFPXuIUjyYH1BbSSNfHrUx8IPmocV82mI="
@@ -30962,6 +33805,16 @@ license = [
 ]
 homepage = "https://github.com/artomweb/Quick-Sip-Typst-Template"
 
+[quill."0.7.3"]
+url = "https://packages.typst.org/preview/quill-0.7.3.tar.gz"
+hash = "sha256-2N2Yamy405nzfIXFokgs++OHBppiM1+fnp8d44lIrXw="
+typstDeps = []
+description = "Effortlessly create quantum circuit diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mc-Zen/quill"
+
 [quill."0.7.2"]
 url = "https://packages.typst.org/preview/quill-0.7.2.tar.gz"
 hash = "sha256-LvDsUl4e8n9paScgV7rxMLMYBhLFw6kvHA84D980Ks0="
@@ -31118,6 +33971,18 @@ license = [
 ]
 homepage = "https://github.com/An-314/ratchet"
 
+[ratsch-bmim."0.3.0"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.3.0.tar.gz"
+hash = "sha256-tYSf6AIEbddl6SiZX+dq3Ba3cXM9rKUfbK3H45CuVkk="
+typstDeps = [
+    "touying_0_7_3",
+]
+description = "Template for exams/labs/poster/lectures/reports/workbooks/exercises by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
 [ratsch-bmim."0.2.0"]
 url = "https://packages.typst.org/preview/ratsch-bmim-0.2.0.tar.gz"
 hash = "sha256-aG9XVWA5pgf/bUz7Ujg0doWQriEravlzh38K4z6OcAA="
@@ -31326,6 +34191,18 @@ license = [
 ]
 homepage = "https://github.com/fky2015/resume-ng-typst"
 
+[retrofit."0.2.0"]
+url = "https://packages.typst.org/preview/retrofit-0.2.0.tar.gz"
+hash = "sha256-CFJM0ijykzXE5tYv1KYMhJHmkkzVLv/ubXepqqBSxCU="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Adds clickable backreferences to each bibliography entry, enabling custom formatting of all cited pages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xkevio/retrofit"
+
 [retrofit."0.1.2"]
 url = "https://packages.typst.org/preview/retrofit-0.1.2.tar.gz"
 hash = "sha256-pw/GkrP6An3P7hrX+2fkONXJKgs3L4AfLhmMpl+ibCk="
@@ -31362,6 +34239,23 @@ license = [
 ]
 homepage = "https://github.com/xkevio/retrofit"
 
+[revtyp."0.15.0"]
+url = "https://packages.typst.org/preview/revtyp-0.15.0.tar.gz"
+hash = "sha256-rtfQJrmE6pvbOQ6h/OgfKwNM/FRPdyRs1iEKlgeVGHE="
+typstDeps = [
+    "glossy_0_7_0",
+    "lilaq_0_6_0",
+    "physica_0_9_8",
+    "scienceicons_0_1_0",
+    "zero_0_6_1",
+]
+description = "Prepare papers in the style of the APS Physical Review journals"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/revtyp"
+
 [revtyp."0.14.0"]
 url = "https://packages.typst.org/preview/revtyp-0.14.0.tar.gz"
 hash = "sha256-asqeaqDTU3vqgbmBBLOlDBHuiICOj7FLdiZnISPIpKQ="
@@ -31501,6 +34395,16 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-rexllent"
 
+[rezvan-chalmers-cse-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/rezvan-chalmers-cse-thesis-0.2.0.tar.gz"
+hash = "sha256-HQ6uTDOuoR3WRgOzA3GIEgqPCJEDk2mYuCPVDQBL/r0="
+typstDeps = []
+description = "Master’s thesis at Chalmers/GU CSE"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rezaarezvan/rezvan-chalmers-cse-thesis"
+
 [rezvan-chalmers-cse-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/rezvan-chalmers-cse-thesis-0.1.0.tar.gz"
 hash = "sha256-XiWpDWIBS/ISUADgmRQnKUSJMvGQG4LyTjzN6sJzgKg="
@@ -31619,6 +34523,22 @@ license = [
 ]
 homepage = "https://github.com/hemisemidemipresent/riichinator"
 
+[rivet."0.3.1"]
+url = "https://packages.typst.org/preview/rivet-0.3.1.tar.gz"
+hash = "sha256-T6vtAJ0SJnUQRikncfLW1tc2X0tHVRjFp+YFmLNym+E="
+typstDeps = [
+    "cetz_0_3_4",
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+    "showybox_2_0_4",
+    "tidy_0_4_2",
+]
+description = "Register / Instruction Visualizer & Explainer Tool, using CeTZ"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://git.kb28.ch/HEL/rivet-typst"
+
 [rivet."0.3.0"]
 url = "https://packages.typst.org/preview/rivet-0.3.0.tar.gz"
 hash = "sha256-NywqmI2hFitxofTiILr0DijDaK8AUbC3xV8kK+OyyNA="
@@ -31709,6 +34629,16 @@ license = [
 ]
 homepage = "https://github.com/rose-pine/typst"
 
+[roster-cjk."0.1.0"]
+url = "https://packages.typst.org/preview/roster-cjk-0.1.0.tar.gz"
+hash = "sha256-idsIAPnr/S+BlhR6nLqUNs+EwMfbyDZq73PCRtwnTWs="
+typstDeps = []
+description = "Lay out lists of CJK (mainly Chinese and Japanese) names into tidy, column-aligned roster grids, with built-in support for Japanese furigana (ruby) and suffixes"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/308K/roster-cjk"
+
 [roumnd."0.1.0"]
 url = "https://packages.typst.org/preview/roumnd-0.1.0.tar.gz"
 hash = "sha256-88hlKZOGWtfCsub68UwpyZDNMXeoxOHpP6hJXD6Agxc="
@@ -32053,6 +34983,19 @@ license = [
 ]
 homepage = "https://github.com/sudanchapagain/sano-presentation-template"
 
+[sanor."0.2.1"]
+url = "https://packages.typst.org/preview/sanor-0.2.1.tar.gz"
+hash = "sha256-cL8DhlZw7ZZgGF4ch0n7v6WUU13cN/ZQf6744vuQM+I="
+typstDeps = [
+    "oxifmt_1_0_0",
+    "zebraw_0_6_3",
+]
+description = "Fast, small, presentation animation utility"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/sanor"
+
 [sanor."0.1.0"]
 url = "https://packages.typst.org/preview/sanor-0.1.0.tar.gz"
 hash = "sha256-YlQHwY84Cks/xV2bD/Bqn8uq3VZaKubqV/D1A+5uP9A="
@@ -32146,6 +35089,16 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.22.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.22.0.tar.gz"
+hash = "sha256-I8n6Wc2u3Ij7Wud1nad7NgavICGatRG7wSGbsE5Vm1U="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.21.0"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.21.0.tar.gz"
 hash = "sha256-ks/yX0OaJMLM2yis2y3rl646dQ5XkahGZeHfK4EMBLw="
@@ -32436,6 +35389,19 @@ license = [
 ]
 homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
 
+[scholia."0.1.0"]
+url = "https://packages.typst.org/preview/scholia-0.1.0.tar.gz"
+hash = "sha256-/G6qPnkCywD3FpFKnnPIE3v7tvwJoFM3xvvfnUYPEt4="
+typstDeps = [
+    "frame-it_2_0_0",
+    "marginalia_0_3_1",
+]
+description = "Fill-in study notes for STEM to aid active recall"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Eryc123Y/scholia"
+
 [scienceicons."0.1.0"]
 url = "https://packages.typst.org/preview/scienceicons-0.1.0.tar.gz"
 hash = "sha256-xbqURYis+fBX0Wozcv8Ld0CAZv0zH05pYqylJhSmYjQ="
@@ -32490,6 +35456,26 @@ license = [
 ]
 homepage = "https://github.com/justinbornais/typst-sheet-music"
 
+[scoryst."0.1.3"]
+url = "https://packages.typst.org/preview/scoryst-0.1.3.tar.gz"
+hash = "sha256-I0Yb/7mCYfRhGKPrSmIsELljuxvMHqeLw0gO8/dGpjw="
+typstDeps = []
+description = "🎼 Music engraving — render ABC, MusicXML, MEI, Humdrum, Volpiano, EsAC, PAE, and CMME notations"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/bernsteining/scoryst"
+
+[scoryst."0.1.2"]
+url = "https://packages.typst.org/preview/scoryst-0.1.2.tar.gz"
+hash = "sha256-L619S7/+w/pLlDSejSvEUlJvFadlLZ9UK03hir2RJ6M="
+typstDeps = []
+description = "🎼 Music engraving in Typst — render ABC, MusicXML, MEI, Humdrum, Volpiano, EsAC, PAE, and CMME notations"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/bernsteining/scoryst"
+
 [scoryst."0.1.1"]
 url = "https://packages.typst.org/preview/scoryst-0.1.1.tar.gz"
 hash = "sha256-ZVrgcpFE7Q0/p903r08EUCbi/SY6PIYnfThkyRbF4nU="
@@ -32763,6 +35749,27 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-exp-report"
 
+[sdu-touying-simpl."1.1.0"]
+url = "https://packages.typst.org/preview/sdu-touying-simpl-1.1.0.tar.gz"
+hash = "sha256-igfZhZaCmDdQrGmia11Y1o0hvo2xDEYxhFx3q3AuTGc="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_1_1_3",
+    "fletcher_0_5_8",
+    "gentle-clues_1_3_1",
+    "mitex_0_2_2",
+    "octique_0_1_1",
+    "showybox_2_0_4",
+    "timeliney_0_4_0",
+    "touying_0_7_3",
+]
+description = "A Touying-based presentation template designed for Shandong University (SDU"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
+
 [sdu-touying-simpl."1.0.1"]
 url = "https://packages.typst.org/preview/sdu-touying-simpl-1.0.1.tar.gz"
 hash = "sha256-9x0nPQibh58f3bys128w0GC0U2zVrpPI7bzsAfNE/IM="
@@ -32997,6 +36004,16 @@ license = [
 ]
 homepage = "https://github.com/MLNW/typst-packages"
 
+[sertyp."0.1.4"]
+url = "https://packages.typst.org/preview/sertyp-0.1.4.tar.gz"
+hash = "sha256-46z3xiSEM2CpGRRb/rbH68KbuTqPsIKC91g5KL+JWw8="
+typstDeps = []
+description = "Serialization and deserialization of most Typst types into sertyp CBOR format: This includes markup, math, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/sertyp"
+
 [sertyp."0.1.3"]
 url = "https://packages.typst.org/preview/sertyp-0.1.3.tar.gz"
 hash = "sha256-b4CucSbgq/sFaOnKr8U0M44iWu6glS0o+Xic84IRhOM="
@@ -33232,6 +36249,16 @@ license = [
 ]
 homepage = "https://github.com/rabuu/sheetstorm"
 
+[sheetwise."0.1.0"]
+url = "https://packages.typst.org/preview/sheetwise-0.1.0.tar.gz"
+hash = "sha256-rUB5WR2hxcRsFapYsIU2aF8nqWp3C0N7kNMwitXejI8="
+typstDeps = []
+description = "Arrange print items on press sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Hyperrick/typst-sheetwise"
+
 [shiroa."0.3.1"]
 url = "https://packages.typst.org/preview/shiroa-0.3.1.tar.gz"
 hash = "sha256-6VKLMKKWj5ZWQrDmcR7jt9S4P4wtPueFu5FhO2dD5PQ="
@@ -33525,6 +36552,18 @@ license = [
     "MIT",
 ]
 
+[shuimu-touying."0.4.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.4.0.tar.gz"
+hash = "sha256-zlmw1Y6ycGm22pnOqNULFVZ3trJk/g0/83V5V72atLQ="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A clean, Beamer-style presentation template for Tsinghua University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
 [shuimu-touying."0.3.0"]
 url = "https://packages.typst.org/preview/shuimu-touying-0.3.0.tar.gz"
 hash = "sha256-nB0kNST3RbYF9K8EjX8IAx0ZI7CKDMXreNfqoCD9rUA="
@@ -33698,6 +36737,16 @@ license = [
 ]
 homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
 
+[shuxuejuan."0.2.0"]
+url = "https://packages.typst.org/preview/shuxuejuan-0.2.0.tar.gz"
+hash = "sha256-I86909lmf1vmvDE93KBmazekKpWZ6WTvFxnEFvV70bg="
+typstDeps = []
+description = "Quiz, test, exam - focus on Chinese contexts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VWWVVW/shuxuejuan"
+
 [shuxuejuan."0.1.3"]
 url = "https://packages.typst.org/preview/shuxuejuan-0.1.3.tar.gz"
 hash = "sha256-hxob0sNSq0Tk2e68l6HnADgtWfPmPB7+AN5bMlvENPU="
@@ -34014,6 +37063,16 @@ license = [
 ]
 homepage = "https://github.com/stanlrt/typst-simple-cheatsheet"
 
+[simple-csp."0.1.0"]
+url = "https://packages.typst.org/preview/simple-csp-0.1.0.tar.gz"
+hash = "sha256-kVZAnvbemJv6rVM+0+yTMNVVixgghXXaGmO7EA12lzM="
+typstDeps = []
+description = "Common CSP operators"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DaraMac/simple-csp"
+
 [simple-cvut-report."0.2.0"]
 url = "https://packages.typst.org/preview/simple-cvut-report-0.2.0.tar.gz"
 hash = "sha256-kmtCoNO2j8pEXAk1wNaCwZzyNlh/aQbqZLVaugw5zDo="
@@ -34160,6 +37219,30 @@ license = [
 ]
 homepage = "https://github.com/torsteinnh/simple-ntnu-report"
 
+[simple-plot."0.9.0"]
+url = "https://packages.typst.org/preview/simple-plot-0.9.0.tar.gz"
+hash = "sha256-DlDIXdvnHVCugeyIhuseHpqnT6ew3uetMwGJ6HLViYU="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Simple, pgfplots-like function plotting for math and science"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
+[simple-plot."0.8.0"]
+url = "https://packages.typst.org/preview/simple-plot-0.8.0.tar.gz"
+hash = "sha256-FO+cvPd+DfpO8KIWwp/pkLmMCe3OtpTuhc6divdBHkI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Simple, pgfplots-like function plotting for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
 [simple-plot."0.3.0"]
 url = "https://packages.typst.org/preview/simple-plot-0.3.0.tar.gz"
 hash = "sha256-Id25SnAtCgdjJeNIkDIai5GYQiOVG0eqOgxWkTA/Gwk="
@@ -34306,6 +37389,16 @@ license = [
 ]
 homepage = "https://github.com/compera24/thesis-template-typst"
 
+[simple-todo."0.1.0"]
+url = "https://packages.typst.org/preview/simple-todo-0.1.0.tar.gz"
+hash = "sha256-uZ5wfIfTJmEFXqBkwlkQRtieh+wW8IifqK6E+gYaOaw="
+typstDeps = []
+description = "A simple TODO package providing TODO inline tags and a list of TODOs"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/rumpelsepp/typst-packages"
+
 [simple-tubs-letter."0.1.2"]
 url = "https://packages.typst.org/preview/simple-tubs-letter-0.1.2.tar.gz"
 hash = "sha256-xUDtps2CcFe4FO+2OaMgzZCGdJQKATHhe8PsZHivsNw="
@@ -34392,6 +37485,16 @@ license = [
 ]
 homepage = "https://github.com/HinnyTsang/simple-xd-resume"
 
+[simplebnf."0.2.0"]
+url = "https://packages.typst.org/preview/simplebnf-0.2.0.tar.gz"
+hash = "sha256-gTnxxEhrD/6Lv68a02Dr/rHffCKbA2CKgZLCHgri1Gs="
+typstDeps = []
+description = "A simple package to format Backus-Naur form (BNF"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Zeta611/simplebnf.typ"
+
 [simplebnf."0.1.2"]
 url = "https://packages.typst.org/preview/simplebnf-0.1.2.tar.gz"
 hash = "sha256-CPqNAnSZhc2Do85rGSzLKimA3H0R85rYoLoPXpV0krU="
@@ -34559,6 +37662,18 @@ license = [
 ]
 homepage = "https://github.com/Wybxc/slipst"
 
+[slr8."0.0.1"]
+url = "https://packages.typst.org/preview/slr8-0.0.1.tar.gz"
+hash = "sha256-Ce1hARaJtamOvT3N6hFTfSse/4ERQZKSSR6OInP2j3g="
+typstDeps = [
+    "diagraph_0_3_7",
+]
+description = "A package to visualize SLR parser steps"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lukinhasram/slr8"
+
 [slydst."0.1.5"]
 url = "https://packages.typst.org/preview/slydst-0.1.5.tar.gz"
 hash = "sha256-koBCXklTJgihnbiIquI0/Gy4qK2oOFHT/bA8vMNnLj0="
@@ -34663,6 +37778,18 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[sns-polylux-template."0.2.1"]
+url = "https://packages.typst.org/preview/sns-polylux-template-0.2.1.tar.gz"
+hash = "sha256-qHggoYervXfXn4BhWDii3mOHzhVq7ed/HNw16sXTOqo="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Unofficial template for slides in Polylux with SNS and UniPi colors"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/martino.barbieri/polylux-sns-template"
+
 [sns-polylux-template."0.2.0"]
 url = "https://packages.typst.org/preview/sns-polylux-template-0.2.0.tar.gz"
 hash = "sha256-Sxob5KGV6dfudpvd4vX0Qs8DA09A3BXoof5HtQpLRo8="
@@ -34711,6 +37838,16 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[solo-lu-df."2.1.0"]
+url = "https://packages.typst.org/preview/solo-lu-df-2.1.0.tar.gz"
+hash = "sha256-SmeesvtvZNfskiJ4WYmH+A5Y5GiPuWKAhkJa+QRJydM="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
 [solo-lu-df."2.0.0"]
 url = "https://packages.typst.org/preview/solo-lu-df-2.0.0.tar.gz"
 hash = "sha256-bOugsyzWgNZwE0bsuxWH049MkXou59E8ysV0r7a3gUI="
@@ -35067,6 +38204,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/splendid-mdpi"
 
+[spreet."0.2.0"]
+url = "https://packages.typst.org/preview/spreet-0.2.0.tar.gz"
+hash = "sha256-MR+ZGyU/Lg1ofrYxg+zyskU0nViCCity9rGu/5qylvY="
+typstDeps = []
+description = "Parse a spreadsheet"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-spreet-package"
+
 [spreet."0.1.0"]
 url = "https://packages.typst.org/preview/spreet-0.1.0.tar.gz"
 hash = "sha256-Nuze5zIh0iqOjH2BWW0tlYh2a6l97xP32tAoKfxOug0="
@@ -35096,6 +38243,36 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/springer-spaniel"
 
+[sprintf."0.1.0"]
+url = "https://packages.typst.org/preview/sprintf-0.1.0.tar.gz"
+hash = "sha256-9heRg++Qq76cp3LR02bL05M8XFU03hyGDw47mLa6k/4="
+typstDeps = []
+description = "`%`-style (printf) str format for typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nimtypst/sprintf"
+
+[spryst."0.1.1"]
+url = "https://packages.typst.org/preview/spryst-0.1.1.tar.gz"
+hash = "sha256-HWlaKCI1jTQxi0e7865nVmfGBnmTM6D5b/2UbNh2wK0="
+typstDeps = []
+description = "Slice a spritesheet into its individual sprites"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TimeTravelPenguin/spryst"
+
+[spryst."0.1.0"]
+url = "https://packages.typst.org/preview/spryst-0.1.0.tar.gz"
+hash = "sha256-ruofbaUxH43ZN4uPoZuJFW+gmfpBrJrDMJhC8jA6+aw="
+typstDeps = []
+description = "Slice a spritesheet into its individual sprites"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TimeTravelPenguin/spryst"
+
 [ssrn-scribe."0.9.1"]
 url = "https://packages.typst.org/preview/ssrn-scribe-0.9.1.tar.gz"
 hash = "sha256-RnkBzSVXeDqaX4UnsMp3LsOykgLydHPnxx3xMwLLiMU="
@@ -35606,6 +38783,26 @@ license = [
     "MIT",
 ]
 
+[structured-mse-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/structured-mse-thesis-0.1.1.tar.gz"
+hash = "sha256-q6HUrhh2ZXDAxEzy942Dpj+fsudxCj6724Xy6g7ePpY="
+typstDeps = []
+description = "Master’s thesis for HES-SO MSE"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/loicfontaine/mse-master-thesis-typst"
+
+[structured-mse-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/structured-mse-thesis-0.1.0.tar.gz"
+hash = "sha256-D8toyi/QM8O+jtu10Byvz3Lw62YfvurZKPOxFwowY24="
+typstDeps = []
+description = "Master’s thesis for HES-SO MSE"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/loicfontaine/mse-master-thesis-typst"
+
 [structured-uib."0.1.0"]
 url = "https://packages.typst.org/preview/structured-uib-0.1.0.tar.gz"
 hash = "sha256-7grAe2JRSNF4FWqhvGcJ8eFEbIO8TYO+cqCEYncLl2E="
@@ -35750,6 +38947,16 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/subpar"
 
+[sudokyst."0.1.0"]
+url = "https://packages.typst.org/preview/sudokyst-0.1.0.tar.gz"
+hash = "sha256-e1rVVTC+k+Jat14oJdCEVSIgtkInU5RWU/198Bnmr3s="
+typstDeps = []
+description = "Render and analyze Sudoku boards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kelvin-273/sudokyst"
+
 [suiji."0.5.1"]
 url = "https://packages.typst.org/preview/suiji-0.5.1.tar.gz"
 hash = "sha256-HLyLEXodi2r/Ac/kz1jrqXL9+rOO2sbkMOXsJtSsQcA="
@@ -36181,6 +39388,21 @@ license = [
 ]
 homepage = "https://github.com/DannySeidel/typst-dhbw-template"
 
+[supercharged-hm."1.0.0"]
+url = "https://packages.typst.org/preview/supercharged-hm-1.0.0.tar.gz"
+hash = "sha256-MZIUmgez6AYrNABhMrcPA9m4ApKrq936OHlxk1p86Kg="
+typstDeps = [
+    "codelst_2_0_2",
+    "drafting_0_2_2",
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+]
+description = "Unofficial Template for Munich University of Applied Sciences (HM"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/FelixSchladt/supercharged-hm"
+
 [supercharged-hm."0.1.2"]
 url = "https://packages.typst.org/preview/supercharged-hm-0.1.2.tar.gz"
 hash = "sha256-qt2HDUDZKTMJMjVViFQOAqPRdPjB/AL8WL6duhFdaNA="
@@ -36332,6 +39554,52 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-symbolx"
 
+[synapse."0.1.0"]
+url = "https://packages.typst.org/preview/synapse-0.1.0.tar.gz"
+hash = "sha256-4cGrN56M1i2JpeYMdqvb1pjZS5rMyRQFcm55IthhOAE="
+typstDeps = []
+description = "Synapse is a package offering an easy way to have every reference of a concept linked to its introduction throughout a document. This is heavily inspired by the knowledge package for LaTeX, but with a more idiomatic API"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/synapse"
+
+[synkit."0.0.41"]
+url = "https://packages.typst.org/preview/synkit-0.0.41.tar.gz"
+hash = "sha256-BJTzQ5JSgD7bjtfTuoDPttvSLQNZ12+gqL8Jw9b/VCM="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
+[synkit."0.0.4"]
+url = "https://packages.typst.org/preview/synkit-0.0.4.tar.gz"
+hash = "sha256-vRGSiTcO5wZRTyYLSV0dLC827fX9ILqNnCzvudh3PkE="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
+[synkit."0.0.3"]
+url = "https://packages.typst.org/preview/synkit-0.0.3.tar.gz"
+hash = "sha256-HpB5XxkOnTZFG+Fnjvle5SSC788PiJC5fXm7++cGbI8="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
 [synkit."0.0.2"]
 url = "https://packages.typst.org/preview/synkit-0.0.2.tar.gz"
 hash = "sha256-tmz3Xh8nTb0Ru/QKYoGzNVCdelk0OSl14VCT9D1JBNI="
@@ -36356,6 +39624,26 @@ license = [
 ]
 homepage = "https://github.com/guilhermegarcia/synkit"
 
+[syntree."0.3.1"]
+url = "https://packages.typst.org/preview/syntree-0.3.1.tar.gz"
+hash = "sha256-ldB2PBMlkWfw1oX+gCnmeQs2zdJJ+K+7DbWV7yOEhjw="
+typstDeps = []
+description = "Linguistics syntax/parse tree rendering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lynn/typst-syntree"
+
+[syntree."0.3.0"]
+url = "https://packages.typst.org/preview/syntree-0.3.0.tar.gz"
+hash = "sha256-OeouyZngleiVqc8d4KUfIYFLU1KsU1My0uYZmFD7pc4="
+typstDeps = []
+description = "Linguistics syntax/parse tree rendering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lynn/typst-syntree"
+
 [syntree."0.2.1"]
 url = "https://packages.typst.org/preview/syntree-0.2.1.tar.gz"
 hash = "sha256-rKNxgn7PtqeDPBnDH3hD9HQrB85JeO9uiM5g0m2LDPs="
@@ -36488,6 +39776,32 @@ license = [
 ]
 homepage = "https://github.com/typst-community/tabbyterms"
 
+[tableau-icons."0.344.0"]
+url = "https://packages.typst.org/preview/tableau-icons-0.344.0.tar.gz"
+hash = "sha256-PKwpmAd/H2eVcfnBTGE2UrftPwVeskienDNok021GoI="
+typstDeps = [
+    "shadowed_0_3_0",
+    "tidy_0_4_3",
+]
+description = "A handy little package for inserting Tabler.io icons into your document (version v3.44.0"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/joelvonrotz/tableau-icons"
+
+[tableau-icons."0.342.0"]
+url = "https://packages.typst.org/preview/tableau-icons-0.342.0.tar.gz"
+hash = "sha256-JvVjfUHRZuJgbY6aOogmL9aEq1vJ7Ff7fiNAhg6oNec="
+typstDeps = [
+    "shadowed_0_3_0",
+    "tidy_0_4_3",
+]
+description = "Tabler.io Icons v3.42.0 for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/joelvonrotz/tableau-icons"
+
 [tableau-icons."0.340.0"]
 url = "https://packages.typst.org/preview/tableau-icons-0.340.0.tar.gz"
 hash = "sha256-3GZCtyn8uSBAfMvX9vrAZd2oFUK5fTOi8YTGRg8UcPo="
@@ -37231,6 +40545,16 @@ license = [
 ]
 homepage = "https://gitlab.com/SolidTux/teig"
 
+[telereport."0.1.0"]
+url = "https://packages.typst.org/preview/telereport-0.1.0.tar.gz"
+hash = "sha256-dVi4ByiMQ2CKIugdYB1jrtaTxOI2cf9l7VuCb7yAqi0="
+typstDeps = []
+description = "Unofficial Télécom Paris report template"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/arsnm/typstelereport"
+
 [tenv."0.1.2"]
 url = "https://packages.typst.org/preview/tenv-0.1.2.tar.gz"
 hash = "sha256-QNpxcQZEJjqONwZBHaKAgcdnc0g1xC9VTzLTTFMPfto="
@@ -37283,6 +40607,18 @@ license = [
 ]
 homepage = "https://gitlab.com/hartang/typst/testyfy"
 
+[texam."0.1.0"]
+url = "https://packages.typst.org/preview/texam-0.1.0.tar.gz"
+hash = "sha256-Utj/cp8spIKdv8JQ0JWPqjW167npe8nJCFXUiPoijt8="
+typstDeps = [
+    "taskize_0_2_5",
+]
+description = "Exam document template with cover page, header/footer, evaluation table, and draft page"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-texam"
+
 [texst."0.1.2"]
 url = "https://packages.typst.org/preview/texst-0.1.2.tar.gz"
 hash = "sha256-4SoGp9sr68Wes7VvNCyLqc+RHGueB84LiSdI52idP2g="
@@ -37357,6 +40693,22 @@ license = [
 ]
 homepage = "https://github.com/Kioraga/TFGEI"
 
+[tfguf."0.0.5"]
+url = "https://packages.typst.org/preview/tfguf-0.0.5.tar.gz"
+hash = "sha256-441JfP7/gPXMMU1td8URwCx27pCfWUXmEyPi29aSr6k="
+typstDeps = [
+    "mmdr_0_2_2",
+    "physica_0_9_8",
+    "t4t_0_4_3",
+    "tablem_0_3_0",
+    "unify_0_8_1",
+]
+description = "This template is intended for writing Bachelor’s Degree Final Projects for the Physics Degree at UNIR University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pammacdotnet/TFGUF"
+
 [tfguf."0.0.4"]
 url = "https://packages.typst.org/preview/tfguf-0.0.4.tar.gz"
 hash = "sha256-G600td0sfhO1cUGhRchZMiU3yPnNV9xi4QX+rfD/T2s="
@@ -37899,6 +41251,18 @@ license = [
 ]
 homepage = "https://github.com/Jzzzi/slide-thu"
 
+[thwildau-telematics."0.1.0"]
+url = "https://packages.typst.org/preview/thwildau-telematics-0.1.0.tar.gz"
+hash = "sha256-F6VoY6JxTGV8NQA9fkycJH8YX1j6Fs/AQCn6cdDr1pU="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Thesis for telematics students at the Technische Hochschule Wildau"
+license = [
+    "MIT",
+]
+homepage = "https://git.th-wildau.de/cabe7261/typst-thwildau-thesis"
+
 [tiago."0.1.0"]
 url = "https://packages.typst.org/preview/tiago-0.1.0.tar.gz"
 hash = "sha256-6O4OFTacDz3o3G/tkrkREgMZ7ktIqge4XjJyQzVIVHU="
@@ -38035,6 +41399,18 @@ license = [
     "MIT",
 ]
 
+[tidymind."0.1.1"]
+url = "https://packages.typst.org/preview/tidymind-0.1.1.tar.gz"
+hash = "sha256-ipKzk1COSqNZeZPf/DWB43Chzci5Jwt2GX3rw71JE8E="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw tidy horizontal mind maps with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pierryangelo/tidymind"
+
 [tiefbubbles."0.1.0"]
 url = "https://packages.typst.org/preview/tiefbubbles-0.1.0.tar.gz"
 hash = "sha256-qHGwKITwkvsmDaGG1gkEkjoNyxjY7o6PWt2KrIi8tjQ="
@@ -38217,6 +41593,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.1.0"]
+url = "https://packages.typst.org/preview/timble-1.1.0.tar.gz"
+hash = "sha256-3XilfLpCbdr/VnxhKAdcbYxk6i8Q6jfuGtTDMjo3IQA="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timble."1.0.0"]
 url = "https://packages.typst.org/preview/timble-1.0.0.tar.gz"
 hash = "sha256-EcNRvyJW3QY6KF91ftFLSpigeVZXTFySa/isVhEzx0M="
@@ -38304,6 +41690,18 @@ license = [
 ]
 homepage = "https://github.com/pta2002/typst-timeliney"
 
+[tiny-bingo."0.1.0"]
+url = "https://packages.typst.org/preview/tiny-bingo-0.1.0.tar.gz"
+hash = "sha256-yRpw5I1H7v1duEHqGSwwDLDgmT8Yd7WtQFjgcR8peKw="
+typstDeps = [
+    "suiji_0_5_1",
+]
+description = "Generate randomized bingo boards"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/torsteinnh/tiny-bingo"
+
 [tinyset."0.1.0"]
 url = "https://packages.typst.org/preview/tinyset-0.1.0.tar.gz"
 hash = "sha256-dkcuBJ0tVV1ou7IEsaGSaaxysjbh1Lc9ABFBubp7SnQ="
@@ -38412,6 +41810,19 @@ license = [
     "MIT",
 ]
 
+[tntt."0.5.3"]
+url = "https://packages.typst.org/preview/tntt-0.5.3.tar.gz"
+hash = "sha256-P0MLPlJRtWY2PKg/+dhtGZ9t6NZ0SltWUDVudw3HOuI="
+typstDeps = [
+    "cuti_0_4_0",
+    "lovelace_0_3_1",
+]
+description = "Tntt is Not an official Typst Thesis Template for Tsinghua university (THU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
 [tntt."0.5.2"]
 url = "https://packages.typst.org/preview/tntt-0.5.2.tar.gz"
 hash = "sha256-PotjX2L4s5cfVD3xFyqYUpXxVYbACKLad2Mc6XO3Cfs="
@@ -38575,6 +41986,26 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/tntt"
 
+[to-stuff."1.1.0"]
+url = "https://packages.typst.org/preview/to-stuff-1.1.0.tar.gz"
+hash = "sha256-MxYFqsgcJ6L9oBqI3E6RFU6S6kfWBF2Lkmm099IYbeI="
+typstDeps = []
+description = "Safely parse string values into native data types: lengths, alignments, colors and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
+[to-stuff."1.0.0"]
+url = "https://packages.typst.org/preview/to-stuff-1.0.0.tar.gz"
+hash = "sha256-zfSok2HCquZNjg0Bt218NOAzTKbeht7NPaManPqz54k="
+typstDeps = []
+description = "Safely parse string values into native data types: lengths, alignments, colors and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
 [to-stuff."0.5.1"]
 url = "https://packages.typst.org/preview/to-stuff-0.5.1.tar.gz"
 hash = "sha256-jNHU43QRp/1022m739eAOH16+OVNetH0HLLE/Kr1VS4="
@@ -38751,6 +42182,23 @@ license = [
 ]
 homepage = "https://codeberg.org/a5s/toot"
 
+[touying."0.7.4"]
+url = "https://packages.typst.org/preview/touying-0.7.4.tar.gz"
+hash = "sha256-fp/EL3OKBPehbbwyXR8o1UladQk//g9M+loWcWBdEv4="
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
 [touying."0.7.3"]
 url = "https://packages.typst.org/preview/touying-0.7.3.tar.gz"
 hash = "sha256-fZpwl/9+UnmVRcNR+0VBb/kydTmbYZ8t5KCOFzPR5Yg="
@@ -39088,6 +42536,18 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-aqua."0.7.4"]
+url = "https://packages.typst.org/preview/touying-aqua-0.7.4.tar.gz"
+hash = "sha256-c46eo5PjIqgq5T4WUD/B2Ihb+fFDBMeOQh1k30FOQCU="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Aqua theme in Touying - a powerful package for creating presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying-aqua."0.7.3"]
 url = "https://packages.typst.org/preview/touying-aqua-0.7.3.tar.gz"
 hash = "sha256-kG10nMJh96xDGQ/ukb04wscUB+nekbPo42miNOtfE1U="
@@ -39292,6 +42752,28 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-au-community."0.2.0"]
+url = "https://packages.typst.org/preview/touying-au-community-0.2.0.tar.gz"
+hash = "sha256-dLa6D3G857Cx9dpJrYSNKBKpWw5aCCmMz6wMBt2iSiM="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Community Aarhus University style presentation, built with Touying"
+license = [
+    "MIT",
+]
+
+[touying-au-community."0.1.0"]
+url = "https://packages.typst.org/preview/touying-au-community-0.1.0.tar.gz"
+hash = "sha256-yg63HhNFasxWUpuZjhizwZr5cytGAwDHgCT9RokELFU="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Community Aarhus University style presentation, built with Touying"
+license = [
+    "MIT",
+]
+
 [touying-brandred-uobristol."0.2.0"]
 url = "https://packages.typst.org/preview/touying-brandred-uobristol-0.2.0.tar.gz"
 hash = "sha256-bowcsWjmkcUxZpanBztjPObvCu3FrU7FuAXSJbTOYZE="
@@ -39487,6 +42969,18 @@ license = [
 ]
 homepage = "https://github.com/inspiros/touying-greyc-ambrosia"
 
+[touying-htwk-stripes."1.0.1"]
+url = "https://packages.typst.org/preview/touying-htwk-stripes-1.0.1.tar.gz"
+hash = "sha256-TkEjtw6FI8MTNCobcj+ZeKvy5T2iouic2ZpwcnwTv18="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "Touying theme inspired by the presentation template of Leipzig University of Applied Sciences (HTWK Leipzig"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/klnsdr/touying-htwk-stripes"
+
 [touying-htwk-stripes."1.0.0"]
 url = "https://packages.typst.org/preview/touying-htwk-stripes-1.0.0.tar.gz"
 hash = "sha256-1Q23yIUtmfgA6Q62xIHCcZLsPUE85V/vvRbI+FJ2FNg="
@@ -39499,6 +42993,18 @@ license = [
 ]
 homepage = "https://github.com/klnsdr/touying-htwk-stripes"
 
+[touying-matcha."0.1.0"]
+url = "https://packages.typst.org/preview/touying-matcha-0.1.0.tar.gz"
+hash = "sha256-6b5lmQHCsk4B1l4Umm9lWnlK+5AGrT1BFYBjLkNwPJA="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A fresh matcha-green theme for the Touying presentation framework, featuring clean headers, slide counters, and focus slides"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/songwupei/touying-matcha"
+
 [touying-ppt-hustvn."0.1.0"]
 url = "https://packages.typst.org/preview/touying-ppt-hustvn-0.1.0.tar.gz"
 hash = "sha256-GoTSBixslKUMrn24VT3g/galjwOPKzBAkrJ1ImhyF+A="
@@ -39512,6 +43018,21 @@ license = [
 ]
 homepage = "https://github.com/btmxh/touying-ppt-hustvn"
 
+[touying-pres-uge."0.1.1"]
+url = "https://packages.typst.org/preview/touying-pres-uge-0.1.1.tar.gz"
+hash = "sha256-VzNg/cmmKz0YZqgnxSsaOp4LAmnYFDedGNDVEaTLM40="
+typstDeps = [
+    "codly_1_3_0",
+    "numbly_0_1_0",
+    "pinit_0_2_2",
+    "touying_0_7_3",
+]
+description = "Université Gustave Eiffel style slides for touying"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.inria.fr/ttoullie/touying-pres-uge"
+
 [touying-pres-uge."0.1.0"]
 url = "https://packages.typst.org/preview/touying-pres-uge-0.1.0.tar.gz"
 hash = "sha256-UU/5l6TMIC3J5/NtAkQ209POOhA8t3fwJD1JnK6gSC0="
@@ -39569,6 +43090,18 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_USTC_CS"
 
+[touying-quarto-clean."0.2.0"]
+url = "https://packages.typst.org/preview/touying-quarto-clean-0.2.0.tar.gz"
+hash = "sha256-c2sv8cVsQgog9NaPJoTBwdySt70VVsVzPcIhe1p1LQE="
+typstDeps = [
+    "touying_0_7_4",
+]
+description = "A Clean Slide Theme for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
+
 [touying-quarto-clean."0.1.4"]
 url = "https://packages.typst.org/preview/touying-quarto-clean-0.1.4.tar.gz"
 hash = "sha256-MF+G2z22j/7NEmXfovnGhYi8UjmMMUGfc9nxDS2D78Y="
@@ -39885,6 +43418,19 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/touying-sjtu"
 
+[touying-simpl-swufe."0.2.1"]
+url = "https://packages.typst.org/preview/touying-simpl-swufe-0.2.1.tar.gz"
+hash = "sha256-nVFqrKUMN4T0vTRb2sKtZHXbuW+73Cw2BMyd0fZc3+E="
+typstDeps = [
+    "shadowed_0_3_0",
+    "touying_0_7_4",
+]
+description = "Touying slide theme for SWUFE (Southwestern University of Finance and Economics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leichaol/touying-simpl-swufe"
+
 [touying-simpl-swufe."0.2.0"]
 url = "https://packages.typst.org/preview/touying-simpl-swufe-0.2.0.tar.gz"
 hash = "sha256-DRW8AZWUv1g/pubpJyFIkDc0kwhxKxjDJl/4ND8WE3o="
@@ -40302,6 +43848,19 @@ license = [
 ]
 homepage = "https://github.com/mkorje/typst-trivial"
 
+[trompet."0.1.1"]
+url = "https://packages.typst.org/preview/trompet-0.1.1.tar.gz"
+hash = "sha256-oRj0mjKLv7UQoGBYdgiHqess0Q5DviUMrtvw8X5Dppw="
+typstDeps = [
+    "lambdabus_0_1_0",
+    "tidy_0_4_3",
+]
+description = "Draw Tromp lambda diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CrowdingFaun624/trompet"
+
 [trompet."0.1.0"]
 url = "https://packages.typst.org/preview/trompet-0.1.0.tar.gz"
 hash = "sha256-+k8BaciQPep4Djb/vzCkGmrCSwVNMtbMZWEjhMPjtKs="
@@ -40433,6 +43992,20 @@ license = [
 ]
 homepage = "https://github.com/jomaway/typst-teacher-templates"
 
+[ttt-utils."0.3.0"]
+url = "https://packages.typst.org/preview/ttt-utils-0.3.0.tar.gz"
+hash = "sha256-NvvPP3ii52lDnT5bF1EYydN8rLlts9RIqeEIfyww7wk="
+typstDeps = [
+    "suiji_0_5_1",
+    "valkyrie_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "A collection of tools to make a teachers life easier"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-teacher-templates"
+
 [ttt-utils."0.2.0"]
 url = "https://packages.typst.org/preview/ttt-utils-0.2.0.tar.gz"
 hash = "sha256-FIBImdGulKmjyttWu5rM/reDgkUgYEI9lsBahLbykD8="
@@ -40528,6 +44101,36 @@ license = [
 ]
 homepage = "https://github.com/jakoblistabarth/tud-corporate-design-slides-typst"
 
+[tudelft-prime-presentation."0.1.3"]
+url = "https://packages.typst.org/preview/tudelft-prime-presentation-0.1.3.tar.gz"
+hash = "sha256-/hXoqKqLvEh/bXaoUQbBVaaeeCXijRz8u1b/4Uh/TrU="
+typstDeps = [
+    "fletcher_0_5_7",
+    "great-theorems_0_1_2",
+    "pinit_0_2_2",
+    "touying_0_6_3",
+]
+description = "Create presentations for PRIME courses at TU Delft"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.tudelft.nl/prime/primeslides/template"
+
+[tudelft-prime-presentation."0.1.2"]
+url = "https://packages.typst.org/preview/tudelft-prime-presentation-0.1.2.tar.gz"
+hash = "sha256-svyGhyt+33TkZDToCqGYzNfAGI9t7kc72ScXxOvJBiM="
+typstDeps = [
+    "fletcher_0_5_7",
+    "great-theorems_0_1_2",
+    "pinit_0_2_2",
+    "touying_0_6_3",
+]
+description = "Create presentations for PRIME courses at TU Delft"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.tudelft.nl/prime/primeslides/template"
+
 [tufte-memo."0.1.2"]
 url = "https://packages.typst.org/preview/tufte-memo-0.1.2.tar.gz"
 hash = "sha256-T98auoYpzMsAf+zDNxaYYIFkUI3WcZ/mMzMW6cAU/Fs="
@@ -40913,6 +44516,16 @@ license = [
 ]
 homepage = "https://github.com/sgomezsal/typ2anki"
 
+[typarium."0.1.1"]
+url = "https://packages.typst.org/preview/typarium-0.1.1.tar.gz"
+hash = "sha256-NTUY67zkwI+P5Gj914XBTHCi/MJlS0GWFoJSAUgRMyE="
+typstDeps = []
+description = "Build expressive font specimen cards with custom themes, custom renderers, and local font metadata extraction"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/typarium"
+
 [typarium."0.1.0"]
 url = "https://packages.typst.org/preview/typarium-0.1.0.tar.gz"
 hash = "sha256-rRKWJF/Bat+iZd32vu8Gl523R4BwNpM+o8lTy4u17Yk="
@@ -40923,6 +44536,28 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typarium"
 
+[typart."0.1.0"]
+url = "https://packages.typst.org/preview/typart-0.1.0.tar.gz"
+hash = "sha256-MywHvYO7E/X6/Ig79yWGKg+hhNv0/8MT/3gIespsBfw="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "SmartArt-style diagrams for posters and presentations"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/CRAG666/typart"
+
+[typcas."0.2.3"]
+url = "https://packages.typst.org/preview/typcas-0.2.3.tar.gz"
+hash = "sha256-t1ZSo3NFYRfzjVRygYFLYW4C8thcz6NFO+fBR8PQhhY="
+typstDeps = []
+description = "Task-centric symbolic CAS system with steps and domain metadata"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sihooleebd/typCAS"
+
 [typcas."0.2.1"]
 url = "https://packages.typst.org/preview/typcas-0.2.1.tar.gz"
 hash = "sha256-LETXer/gauB+dgLWHeKMJcwsUcFrBaromCaVl6t/4gY="
@@ -40963,6 +44598,97 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typed-smiles."0.4.2"]
+url = "https://packages.typst.org/preview/typed-smiles-0.4.2.tar.gz"
+hash = "sha256-dIToSSo57dl1g4c4rUlid7RW9oCWDKcdSt5ZFVmuGNk="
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
+[typed-smiles."0.4.1"]
+url = "https://packages.typst.org/preview/typed-smiles-0.4.1.tar.gz"
+hash = "sha256-qiT9gaD0D2TRQYIeKxBqPCdGV0FjNvSGLi6go7xB4sU="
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
+[typed-smiles."0.4.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.4.0.tar.gz"
+hash = "sha256-3hl2SPPy859R6u9GLeWJzEeUjv4jVEwTJpMWlhuUpuc="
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
+[typed-smiles."0.3.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.3.0.tar.gz"
+hash = "sha256-hMJr+Y3bwR4Bc+Zlx6I1BmEvFRKyNpJFzwrH5FsHrXE="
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
+[typed-smiles."0.2.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.2.0.tar.gz"
+hash = "sha256-lHGpgVgAyouxTKjzy5h58HiFIqtMGhMD3FEBBkiYabE="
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
+[typed-smiles."0.1.1"]
+url = "https://packages.typst.org/preview/typed-smiles-0.1.1.tar.gz"
+hash = "sha256-FMVft4gFZROsEa1lEpTPq7v7ftkhNBYQKliOxXnJq3g="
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
+[typed-smiles."0.1.0"]
+url = "https://packages.typst.org/preview/typed-smiles-0.1.0.tar.gz"
+hash = "sha256-n6rwzO8NymeVT9IDoUryec1Qx/PifVzFk8iiq7b5D3Q="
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
 [typewind."0.2.0"]
 url = "https://packages.typst.org/preview/typewind-0.2.0.tar.gz"
 hash = "sha256-VCfjVlgz5sJZOKOGCpea27KeqAB+xkKo7dHl3B0KeAY="
@@ -40983,6 +44709,16 @@ license = [
 ]
 homepage = "https://github.com/C4illin/typewind"
 
+[typhoon."0.1.2"]
+url = "https://packages.typst.org/preview/typhoon-0.1.2.tar.gz"
+hash = "sha256-rahgNOjqKXdDHJKuuLfBoIET7QiF9aK0pU6MzIQAu4Y="
+typstDeps = []
+description = "TailwindCSS for HTML exports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/wensimehrp/tailwindcss-typst"
+
 [typhorm."0.1.0"]
 url = "https://packages.typst.org/preview/typhorm-0.1.0.tar.gz"
 hash = "sha256-Q4yCy6Lr8Z0jWQUmR8+TANVSJcDXUjArSe8c0FfXzug="
@@ -40993,6 +44729,16 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/typhorm.git"
 
+[typixel."0.1.2"]
+url = "https://packages.typst.org/preview/typixel-0.1.2.tar.gz"
+hash = "sha256-KyOyV5bMbV8ntrLwTz4ybGAKmG/YpoG2r8xgt7mTYYo="
+typstDeps = []
+description = "Render pixel art from images or text grids with custom shapes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/typixel"
+
 [typixel."0.1.1"]
 url = "https://packages.typst.org/preview/typixel-0.1.1.tar.gz"
 hash = "sha256-Y8IClUoKd8gvClvcLZkP4egrrgWyKH1X9D95k6FyB9I="
@@ -41123,6 +44869,36 @@ license = [
 ]
 homepage = "https://github.com/TeddyHuang-00/typpuccino"
 
+[typshade."0.1.3"]
+url = "https://packages.typst.org/preview/typshade-0.1.3.tar.gz"
+hash = "sha256-l/KH2BBu9ze2hd5291SGPhgYxnFuQw/Ax6/s0E05ZnM="
+typstDeps = []
+description = "Visualize multiple-sequence alignments for bioinformatics"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/rice8y/typshade"
+
+[typshade."0.1.2"]
+url = "https://packages.typst.org/preview/typshade-0.1.2.tar.gz"
+hash = "sha256-HTAJhg4Jxk9Oi0vIDaWgMfgqAtBpRuCI8/aoyrspniU="
+typstDeps = []
+description = "Visualize multiple-sequence alignments for bioinformatics"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/rice8y/typshade"
+
+[typshade."0.1.1"]
+url = "https://packages.typst.org/preview/typshade-0.1.1.tar.gz"
+hash = "sha256-MdGyrvxdwKSW0PtTwT+ciwM7dTVcTAo5WejEnVadd5I="
+typstDeps = []
+description = "Visualize multiple-sequence alignments for bioinformatics"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/rice8y/typshade"
+
 [typshade."0.1.0"]
 url = "https://packages.typst.org/preview/typshade-0.1.0.tar.gz"
 hash = "sha256-Q5l5zb/lNn27bMXmTqs6Uy3BRYnGkk5MXClWJmGz2LQ="
@@ -41189,6 +44965,18 @@ license = [
 ]
 homepage = "https://github.com/Glomzzz/typsite"
 
+[typsium."0.3.2"]
+url = "https://packages.typst.org/preview/typsium-0.3.2.tar.gz"
+hash = "sha256-Wl/CI+CQGxXmW3YdzyUPfBFIMVRrl3cWNcNYIR2YVlo="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Typeset chemical formulas and reactions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/typsium"
+
 [typsium."0.3.1"]
 url = "https://packages.typst.org/preview/typsium-0.3.1.tar.gz"
 hash = "sha256-c34UIgODS9YpRwbOA4vVSGWIZ8p9asIvwsAJOEBeynU="
@@ -41292,6 +45080,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-ghs"
 
+[typsium-iso-7010."0.1.1"]
+url = "https://packages.typst.org/preview/typsium-iso-7010-0.1.1.tar.gz"
+hash = "sha256-YOsEuq72TmziEZ+cPrnZsh6XN42dyy/KuTELy7gITWU="
+typstDeps = []
+description = "Display Warning signs, Fire signs, Emergency signs, Mandatory signs, Prohibited signs following the ISO 7010 standard"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/typsium-iso-7010"
+
 [typsium-iso-7010."0.1.0"]
 url = "https://packages.typst.org/preview/typsium-iso-7010-0.1.0.tar.gz"
 hash = "sha256-At2mMp78LLfZ8KFC/X70Bq8/OuL/XCyWvPUqJ+dgJ5s="
@@ -41302,6 +45100,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-iso-7010"
 
+[typslides."1.3.4"]
+url = "https://packages.typst.org/preview/typslides-1.3.4.tar.gz"
+hash = "sha256-cCfNzFnFHiKjaSo56Z96gEOMzZbU5y4YKTrOqypp6uU="
+typstDeps = []
+description = "Minimalistic slides"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/manjavacas/typslides"
+
 [typslides."1.3.3"]
 url = "https://packages.typst.org/preview/typslides-1.3.3.tar.gz"
 hash = "sha256-SQjEYkgh5HcmPkVbp04IWdTmM6VsiHhFTMN0wTp2S1g="
@@ -41933,6 +45741,16 @@ license = [
 ]
 homepage = "https://github.com/sebastos1/unified-uia-thesis"
 
+[unify."0.8.1"]
+url = "https://packages.typst.org/preview/unify-0.8.1.tar.gz"
+hash = "sha256-oLUyDRwGHFF2KhkDFWqtr/EOLnLZdBQmsmkMuwewZWE="
+typstDeps = []
+description = "Format numbers, units, and ranges correctly"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ChHecker/unify"
+
 [unify."0.8.0"]
 url = "https://packages.typst.org/preview/unify-0.8.0.tar.gz"
 hash = "sha256-BeHRD+ZAF+K+C5Pl36/KrVKrVZ50kYncS5VOhlSsWy8="
@@ -42210,6 +46028,18 @@ license = [
 ]
 homepage = "https://github.com/bowentan/unofficial-cityuhk-thesis"
 
+[unofficial-eirb-report."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-eirb-report-0.1.1.tar.gz"
+hash = "sha256-J2dsvb4MfmEZKPOPzDWgM/aDxIaijbGmV7ha6/V9q8o="
+typstDeps = [
+    "subpar_0_2_2",
+]
+description = "An unofficial report template for Enseirb-Matmeca"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/floriandelage/report-eirb"
+
 [unofficial-eirb-report."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-eirb-report-0.1.0.tar.gz"
 hash = "sha256-OWXJnI5aupNPdgghp1udJvav66AUK8wvVE6NdgVep+c="
@@ -42464,6 +46294,18 @@ license = [
 ]
 homepage = "https://github.com/AnsgarLichter/unofficial-hka-thesis"
 
+[unofficial-hso-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-hso-thesis-0.1.0.tar.gz"
+hash = "sha256-IK0UQiMzgdrUyIXsxg4IHWvVHymFkvTazg4n1nkG4hw="
+typstDeps = [
+    "glossy_0_9_1",
+]
+description = "Bachelor's, Master's, or seminar thesis at Hochschule Offenburg"
+license = [
+    "MIT",
+    "MIT-0",
+]
+
 [unofficial-icl-doc-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-icl-doc-thesis-0.1.0.tar.gz"
 hash = "sha256-x7pTlMJhcegPQWeSYGYIhYY6GUkgxFRKcm9N8m4YZmw="
@@ -42506,6 +46348,21 @@ license = [
 ]
 homepage = "https://github.com/cseas002/kth-thesis-proposal"
 
+[unofficial-monash-touying."0.1.2"]
+url = "https://packages.typst.org/preview/unofficial-monash-touying-0.1.2.tar.gz"
+hash = "sha256-PiDIl1mZpyxvjZ2nTqo8GwEESpyE2urfJWkpl7fST+I="
+typstDeps = [
+    "frame-it_2_0_0",
+    "tidy_0_4_3",
+    "touying_0_7_3",
+    "zebraw_0_6_3",
+]
+description = "Monash-inspired academic slides for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Eryc123Y/unofficial-monash-slides-typst.git"
+
 [unofficial-monash-touying."0.1.1"]
 url = "https://packages.typst.org/preview/unofficial-monash-touying-0.1.1.tar.gz"
 hash = "sha256-wromtAxv9nlk3jlWvN7Q1SQn9B6KxKUiFtXqr7KXuCk="
@@ -42536,6 +46393,42 @@ license = [
 ]
 homepage = "https://github.com/Eryc123Y/unofficial-monash-slides-typst"
 
+[unofficial-ouc-bachelor-thesis."0.3.1"]
+url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.3.1.tar.gz"
+hash = "sha256-hQ4zMduq1GOaD0Jes6rzkxfpDqe2jkMb0aynriK99wU="
+typstDeps = [
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "itemize_0_2_0",
+    "lovelace_0_3_1",
+    "pointless-size_0_1_2",
+    "valkyrie_0_2_2",
+    "zebraw_0_6_3",
+]
+description = "Unofficial Bachelor thesis for Ocean University of China (OUC"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/ouc-bachelor-thesis"
+
+[unofficial-ouc-bachelor-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.3.0.tar.gz"
+hash = "sha256-mhRaEASuP2x/jbs+1TIDnZcAsrhHY03hBZ2ulhK/HGQ="
+typstDeps = [
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "itemize_0_2_0",
+    "lovelace_0_3_1",
+    "pointless-size_0_1_2",
+    "valkyrie_0_2_2",
+    "zebraw_0_6_3",
+]
+description = "Unofficial Bachelor thesis for Ocean University of China (OUC"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/ouc-bachelor-thesis"
+
 [unofficial-ouc-bachelor-thesis."0.2.1"]
 url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.2.1.tar.gz"
 hash = "sha256-z2T4NzFDIgfdqBwK2DsPaZIkHAwQahO3+nvQpc5E/+g="
@@ -42689,6 +46582,19 @@ license = [
 ]
 homepage = "https://github.com/GrooveWJH/unofficial-sdu-thesis"
 
+[unofficial-sorbonne-presentation."0.5.0"]
+url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.5.0.tar.gz"
+hash = "sha256-/9E3sZOksvEojOG0yt80tJFxMtpR5keiQAfBsx+IWj4="
+typstDeps = [
+    "cetz_0_5_2",
+    "navigator_0_1_6",
+    "presentate_0_2_6",
+]
+description = "A unofficial structured presentation theme for Sorbonne University and IPLESP, based on presentate and navigator"
+license = [
+    "MIT",
+]
+
 [unofficial-sorbonne-presentation."0.4.0"]
 url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.4.0.tar.gz"
 hash = "sha256-I+JjtKnUnEzKN87KgNP+AHErDCgEap4ifMRIDXasmpg="
@@ -42767,6 +46673,56 @@ license = [
     "MIT",
 ]
 
+[unofficial-stu-bachelor-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-stu-bachelor-thesis-0.1.0.tar.gz"
+hash = "sha256-ZN2QoFl1JnvgfEUe28IEB+RmigzaTeS25+7u2qfkruk="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+]
+description = "汕头大学本科生毕业论文模板。Undergraduate's thesis at the Shantou University(STU"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/weixinhum2023/shantou-university-thesis-typst-template"
+
+[unofficial-tyut-thesis."0.2.2"]
+url = "https://packages.typst.org/preview/unofficial-tyut-thesis-0.2.2.tar.gz"
+hash = "sha256-5j4HZRcaP8Xrx4zO28IdaSAicPhlORmprYQmE/SnyPw="
+typstDeps = [
+    "algo_0_3_6",
+    "codly_1_3_0",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "numbly_0_1_0",
+    "pointless-size_0_1_2",
+]
+description = "非官方太原理工大学本科毕业论文 typst 模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pdcxs/unofficial-tyut-thesis"
+
+[unofficial-tyut-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/unofficial-tyut-thesis-0.2.1.tar.gz"
+hash = "sha256-F2UCg7GOjwGmQi921+BGL+ktVp1OtGqIrppRErbZFl4="
+typstDeps = [
+    "algo_0_3_6",
+    "codly_1_3_0",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+    "pointless-size_0_1_2",
+]
+description = "非官方太原理工大学本科毕业论文 typst 模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pdcxs/unofficial-tyut-thesis"
+
 [unofficial-tyut-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/unofficial-tyut-thesis-0.1.1.tar.gz"
 hash = "sha256-6qzNBtseYo7TyFYLMcO+6yAriVhjwWlJNj/APnRUIf8="
@@ -42801,6 +46757,20 @@ license = [
 ]
 homepage = "https://github.com/pdcxs/unofficial-tyut-thesis"
 
+[unofficial-ucy-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-ucy-thesis-0.1.0.tar.gz"
+hash = "sha256-8ez7I377k/iSFjHOy5RyKd6md61NFXOrH9KRKBq0Ze4="
+typstDeps = [
+    "glossarium_0_5_10",
+    "headcount_0_1_1",
+    "linguify_0_5_0",
+]
+description = "Diploma thesis at the University of Cyprus (ADE guidelines"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cseas002/unofficial-ucy-thesis"
+
 [unofficial-ukim-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-ukim-thesis-0.1.0.tar.gz"
 hash = "sha256-D8YIx6C3FfZ87rfuJXXNbyYxNnQ3w82GDllLmCkNu8Q="
@@ -42845,6 +46815,18 @@ license = [
 ]
 homepage = "https://github.com/pamitabh/uo-dissertation-2024"
 
+[unofficial-whu-lab-report."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-whu-lab-report-0.1.0.tar.gz"
+hash = "sha256-8Ofk7uKGckOH3ggjin/Y7xs8wdaceeHiQAfZJipY4pI="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial course lab report template for Wuhan University (WHU). 武汉大学计算机学院本科生课程设计报告模板(非官方"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/whoisKIWIIZZZ/report_template"
+
 [untypsignia."0.1.1"]
 url = "https://packages.typst.org/preview/untypsignia-0.1.1.tar.gz"
 hash = "sha256-skdLt8VjBpWG4eWHArBgPnAxOPcknFrYHCNw7aeiBOE="
@@ -43620,6 +47602,54 @@ license = [
 ]
 homepage = "https://github.com/jassielof/typst-templates"
 
+[verseatile."0.2.1"]
+url = "https://packages.typst.org/preview/verseatile-0.2.1.tar.gz"
+hash = "sha256-XOCfhjbCBla1CAqZNRg2YdsekjKeH1TsQssga/749zM="
+typstDeps = [
+    "mantys_1_0_2",
+]
+description = "Easily set poetry"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/verseatile"
+
+[verseatile."0.2.0"]
+url = "https://packages.typst.org/preview/verseatile-0.2.0.tar.gz"
+hash = "sha256-k/ywtWJzZwxHXf9UUrE3qrmIi2WkjYwqzB2+LxzYuM8="
+typstDeps = [
+    "mantys_1_0_2",
+]
+description = "Easily set poetry"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/verseatile"
+
+[verseatile."0.1.1"]
+url = "https://packages.typst.org/preview/verseatile-0.1.1.tar.gz"
+hash = "sha256-uHNGNSdL03DBPt+pjB+/sU9KwMXyDthhE55zKEzI1as="
+typstDeps = [
+    "mantys_1_0_2",
+]
+description = "Easily set poetry"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/verseatile"
+
+[verseatile."0.1.0"]
+url = "https://packages.typst.org/preview/verseatile-0.1.0.tar.gz"
+hash = "sha256-UjmcHBubT1sWl8AN3jGYfFftxVlg1Yl39STjfHRA4Pk="
+typstDeps = [
+    "mantys_1_0_2",
+]
+description = "Easily set poetry"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/verseatile"
+
 [vibrant-color."0.2.1"]
 url = "https://packages.typst.org/preview/vibrant-color-0.2.1.tar.gz"
 hash = "sha256-5UIXU8aEuFfi1tViqDS+kN0bmqUIQATT2TG6AEcN0Xk="
@@ -43777,6 +47807,30 @@ license = [
 ]
 homepage = "https://github.com/3w36zj6/typst-vitis"
 
+[vivid-cv."0.1.1"]
+url = "https://packages.typst.org/preview/vivid-cv-0.1.1.tar.gz"
+hash = "sha256-0tmYI+0OGIUbDUKWO3w9Zt5x/IN7eahtKim8wME5kcE="
+typstDeps = [
+    "fontawesome_0_6_1",
+]
+description = "A colourful, ATS friendly, design-forward resume template with a profile picture"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/loicfontaine/vivid-cv"
+
+[vivid-cv."0.1.0"]
+url = "https://packages.typst.org/preview/vivid-cv-0.1.0.tar.gz"
+hash = "sha256-9dyAhlF6zIrpKgfb3earjmt75xlcj/bxJ7NZ0KGsVJQ="
+typstDeps = [
+    "fontawesome_0_6_1",
+]
+description = "A colourful, ATS friendly, design-forward resume template with a profile picture"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/loicfontaine/vivid-cv"
+
 [vlna."0.1.1"]
 url = "https://packages.typst.org/preview/vlna-0.1.1.tar.gz"
 hash = "sha256-g26sPFG6Jb92aI657KAW1sbgaCZzKqUMiCqvha1CdcU="
@@ -43941,6 +47995,15 @@ license = [
 ]
 homepage = "https://github.com/neruthes/typstpkg-vtzone"
 
+[vuln-calc."1.0.0"]
+url = "https://packages.typst.org/preview/vuln-calc-1.0.0.tar.gz"
+hash = "sha256-3ixcP3VKag9n0TIkkP2aeFqUj7sVJKvWwtdHgj+FSmk="
+typstDeps = []
+description = "Calculate CVSS v4.0 scores"
+license = [
+    "BSD-2-Clause",
+]
+
 [wavy."0.1.3"]
 url = "https://packages.typst.org/preview/wavy-0.1.3.tar.gz"
 hash = "sha256-iLh9y+2tL8G2RKQ7thYYfa9wyKWZR543JoIMbzqo2tA="
@@ -44377,6 +48440,16 @@ license = [
 ]
 homepage = "https://github.com/xmdjy/exp-report-template"
 
+[xodec."0.3.0"]
+url = "https://packages.typst.org/preview/xodec-0.3.0.tar.gz"
+hash = "sha256-7lNS6ID/kKdTZCBp9bSZml2Yn3IU9A+99g3ofe1Wx60="
+typstDeps = []
+description = "Get Codex/Typst names of symbols"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/MDLC01/xodec"
+
 [xodec."0.2.0"]
 url = "https://packages.typst.org/preview/xodec-0.2.0.tar.gz"
 hash = "sha256-FtJITkmnSydq72AS2zMmY8ali51hmuNOei/wMsZ0MJ8="
@@ -44387,6 +48460,22 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/xodec"
 
+[xwysyy."0.1.0"]
+url = "https://packages.typst.org/preview/xwysyy-0.1.0.tar.gz"
+hash = "sha256-RrUyWRTTSzWIHYJEo5B64kDwjsQiI4Ce0Mp+KdqQUNg="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "physica_0_9_8",
+    "theorion_0_6_0",
+    "touying_0_7_3",
+]
+description = "Create academic slides and notes with touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xwysyy/xwysyy-typst"
+
 [xyznote."0.5.0"]
 url = "https://packages.typst.org/preview/xyznote-0.5.0.tar.gz"
 hash = "sha256-hllDryRqz/+mPneS/lovEaQUNJd8sGUaXMv6P7LsIsQ="
@@ -44446,6 +48535,16 @@ license = [
     "MPL-2.0",
 ]
 
+[yak."0.1.0"]
+url = "https://packages.typst.org/preview/yak-0.1.0.tar.gz"
+hash = "sha256-vATqvwK25WnDWTSx76NDyWeS31OiAlkv0UXdrYh9yb8="
+typstDeps = []
+description = "Run jq filter agains data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-yak-package"
+
 [yaml-dadaism."0.2.0"]
 url = "https://packages.typst.org/preview/yaml-dadaism-0.2.0.tar.gz"
 hash = "sha256-aBlXaJDzpqYbZoUpyk4/uuagRKwhTXaX52/44ru+DGM="
