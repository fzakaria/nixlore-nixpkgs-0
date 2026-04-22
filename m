From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-04-22
Date: Wed, 22 Apr 2026 14:04:21 +0000
Message-ID: <512388.patch.23990a9318e8@nixpkgs.nixlore.dev>
In-Reply-To: <512388@nixpkgs.nixlore.dev>
References: <512388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512388/commits/23990a9318e8bc02aa5bd43850e98c1bc154e6e9
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match the Typst Universe as of 2026-04-22, at commit 41f56800805c790be1decbaec23d3dba90f9a9aa.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages Data source: typst/packages@41f5680.
- Nixpkgs Upstream reference: NixOS/nixpkgs@9cadaf6
---
 .../typst/typst-packages-from-universe.toml   | 1548 +++++++++++++++++
 1 file changed, 1548 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 1245d925bc9a..9b3c869859c7 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -18,6 +18,16 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/typst-aasvg"
 
+[ab-annotate."0.1.0"]
+url = "https://packages.typst.org/preview/ab-annotate-0.1.0.tar.gz"
+hash = "sha256-ntSGkeBQcrKhh0MVIo7a308Y4DytylY/I+whY0kYi2Y="
+typstDeps = []
+description = "Annotated bibliographies that render abstracts and user annotations beneath each citation entry"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cwimpy/ab-annotate"
+
 [abbr."0.3.0"]
 url = "https://packages.typst.org/preview/abbr-0.3.0.tar.gz"
 hash = "sha256-O8LntWQhCu6yWAJu9Gp/rz3Q/e6cOqesmYkICut/G38="
@@ -114,6 +124,18 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/ifacconf-typst"
 
+[abntyp."0.1.3"]
+url = "https://packages.typst.org/preview/abntyp-0.1.3.tar.gz"
+hash = "sha256-clYt7+R3tHVbmprFD7So0DgSuX9eLO/w0r/YVw7FPUo="
+typstDeps = [
+    "touying_0_7_2",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
 [abntyp."0.1.2"]
 url = "https://packages.typst.org/preview/abntyp-0.1.2.tar.gz"
 hash = "sha256-XYE32895uZmhaW14I5b3wAQRUE/oQiZpaOAbE69wUt8="
@@ -594,6 +616,16 @@ license = [
 ]
 homepage = "https://github.com/tristanduncombe/aero-navigator"
 
+[agregyst."1.2.0"]
+url = "https://packages.typst.org/preview/agregyst-1.2.0.tar.gz"
+hash = "sha256-WeHsrB+c/vufHDFgPbGT8POLpNRetTTxIwiEybj6WxM="
+typstDeps = []
+description = "Two-column agrégation lesson with summary at the end"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pauladam94/agregyst"
+
 [agregyst."1.1.1"]
 url = "https://packages.typst.org/preview/agregyst-1.1.1.tar.gz"
 hash = "sha256-BfKu1Oqep1JOZ3sRScABE+CMP8dihdHQ8DhlD0hHnFM="
@@ -928,6 +960,16 @@ license = [
 ]
 homepage = "https://github.com/platformer/typst-algorithms"
 
+[algo."0.3.4"]
+url = "https://packages.typst.org/preview/algo-0.3.4.tar.gz"
+hash = "sha256-FAUfCdgE7wORCS+V7IvsUfsIzvhJxqqed4SrIyLK0uY="
+typstDeps = []
+description = "Beautifully typeset algorithms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/platformer/typst-algorithms"
+
 [algo."0.3.3"]
 url = "https://packages.typst.org/preview/algo-0.3.3.tar.gz"
 hash = "sha256-3VUCgUg/a9iMQn+Qf8lUYgAQzeTr1kUka419hoGk4sQ="
@@ -1325,6 +1367,18 @@ license = [
 ]
 homepage = "https://github.com/8LWXpg/typst-ansi_render"
 
+[answerly."0.1.0"]
+url = "https://packages.typst.org/preview/answerly-0.1.0.tar.gz"
+hash = "sha256-f+LLfE6EhOuG5CFjb7cJ41xcJjZS3dNHmK5DdfS8ggA="
+typstDeps = [
+    "itemize_0_2_0",
+]
+description = "Record and format answers to questions in worksheets or textbooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alasdair-casperd/answerly"
+
 [anti-matter."0.1.1"]
 url = "https://packages.typst.org/preview/anti-matter-0.1.1.tar.gz"
 hash = "sha256-VtBqori+QENdbj3irQP7nhA7dUHJDS0v6k04z0hNH3w="
@@ -1660,6 +1714,16 @@ license = [
 ]
 homepage = "https://github.com/amitsinghg1/arch-plotter"
 
+[arkheion."0.1.2"]
+url = "https://packages.typst.org/preview/arkheion-0.1.2.tar.gz"
+hash = "sha256-vrbrU9n/31T1a3YgjTH0MYvNdIBCWmFrRNeCDxWyX38="
+typstDeps = []
+description = "A simple template reproducing popular arXiv templates"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mgoulao/arkheion"
+
 [arkheion."0.1.1"]
 url = "https://packages.typst.org/preview/arkheion-0.1.1.tar.gz"
 hash = "sha256-lPz7n7UtbC18rG6UJfXrt925IFrZg+KbcMcVEsxIGng="
@@ -2159,6 +2223,18 @@ license = [
 ]
 homepage = "https://github.com/dogezen/badgery"
 
+[bamdone-aiaa."0.2.0"]
+url = "https://packages.typst.org/preview/bamdone-aiaa-0.2.0.tar.gz"
+hash = "sha256-j93yBs23/EhKRpPwwNCn3By3ham0C7diQnv6jjlhcHg="
+typstDeps = [
+    "droplet_0_3_1",
+]
+description = "An American Institute of Aeronautics and Astronautics (AIAA) template for conferences"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/isaacew/aiaa-typst"
+
 [bamdone-aiaa."0.1.2"]
 url = "https://packages.typst.org/preview/bamdone-aiaa-0.1.2.tar.gz"
 hash = "sha256-xamtt+nwE9up9i9I2R3ObIgdSq/HiCPfCYVM19rmq4Q="
@@ -3107,6 +3183,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[blockcell."0.1.0"]
+url = "https://packages.typst.org/preview/blockcell-0.1.0.tar.gz"
+hash = "sha256-OYQwaCCYx6/XmR1ntV80qRpEwXlIBik0IcS26w7W1O4="
+typstDeps = []
+description = "Composable block-and-cell diagrams for visualizing structured data layouts, memory maps, register fields, protocol formats, and more"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daleione/blockcell"
+
 [blockst."0.1.0"]
 url = "https://packages.typst.org/preview/blockst-0.1.0.tar.gz"
 hash = "sha256-32T2QAleiOZZ1tFREdvsv3wos8oP01GpM8P0KJuXFV0="
@@ -3314,6 +3400,96 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."3.1.0"]
+url = "https://packages.typst.org/preview/bookly-3.1.0.tar.gz"
+hash = "sha256-naxtI0cJfWQ6GiZO5MDuItfGqzAo4pPnkOXWogEBYjQ="
+typstDeps = [
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."3.0.0"]
+url = "https://packages.typst.org/preview/bookly-3.0.0.tar.gz"
+hash = "sha256-tXCaLm93KThGctIqtogrJDhx4COUZokWpxJfxqQsT5o="
+typstDeps = [
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "marginalia_0_3_1",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."2.1.2"]
+url = "https://packages.typst.org/preview/bookly-2.1.2.tar.gz"
+hash = "sha256-0IJPVIuwDwwvUGr2zoiLBjI2a6cVPsfIwqm3CXZWOaY="
+typstDeps = [
+    "drafting_0_2_2",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."2.1.1"]
+url = "https://packages.typst.org/preview/bookly-2.1.1.tar.gz"
+hash = "sha256-fH///aJiodYguOyQ2RHk5+n9bgPmy1TKefewDBDl/Io="
+typstDeps = [
+    "drafting_0_2_2",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
+[bookly."2.1.0"]
+url = "https://packages.typst.org/preview/bookly-2.1.0.tar.gz"
+hash = "sha256-VhCwpqXThEkObVVAJhsjZt/VQ3v5wGKDBHK4DxtlxAE="
+typstDeps = [
+    "drafting_0_2_2",
+    "equate_0_3_2",
+    "hydra_0_6_2",
+    "itemize_0_2_0",
+    "showybox_2_0_4",
+    "suboutline_0_3_0",
+    "subpar_0_2_2",
+]
+description = "Book template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/bookly"
+
 [bookly."2.0.0"]
 url = "https://packages.typst.org/preview/bookly-2.0.0.tar.gz"
 hash = "sha256-mGyCIuTYZLXm1xdnPu2pYM/Gbn6T0FQLoTF5oghV6ho="
@@ -3800,6 +3976,15 @@ license = [
 ]
 homepage = "https://github.com/inuEbisu/bubble-zju"
 
+[bulb."0.1.0"]
+url = "https://packages.typst.org/preview/bulb-0.1.0.tar.gz"
+hash = "sha256-ceMswzauGRrkhprhNQvixgNbplfskvNFMbWIKqdxmJg="
+typstDeps = []
+description = "Image dithering plugin, powered by WASM"
+license = [
+    "MIT",
+]
+
 [bullseye."0.1.0"]
 url = "https://packages.typst.org/preview/bullseye-0.1.0.tar.gz"
 hash = "sha256-L9eFegLTTCE/Vf38KzirwHqSRk1vHRHqnv+wOrQolV4="
@@ -3821,6 +4006,16 @@ license = [
     "MIT",
 ]
 
+[butterick-resume."0.1.1"]
+url = "https://packages.typst.org/preview/butterick-resume-0.1.1.tar.gz"
+hash = "sha256-tennMMOpG1DJUJKr6InbeFNmb0HAhp+RfjqDioa+XrM="
+typstDeps = []
+description = "Résumé template based on Matthew Butterick's guide"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/jassielof/typst-templates"
+
 [butterick-resume."0.1.0"]
 url = "https://packages.typst.org/preview/butterick-resume-0.1.0.tar.gz"
 hash = "sha256-kVkA/v1r92saq8j7PRktybi0fzfMSzC2s3ATtdcrOSc="
@@ -3861,6 +4056,19 @@ license = [
 ]
 homepage = "https://github.com/DJDuque/bye-ubc"
 
+[bypst."0.2.0"]
+url = "https://packages.typst.org/preview/bypst-0.2.0.tar.gz"
+hash = "sha256-gIIAxWTrfEBV12RY6YMtqH1+dybMk8jqwPMP71ZTjPY="
+typstDeps = [
+    "codetastic_0_2_2",
+    "touying_0_7_1",
+]
+description = "Create BIPS-branded academic presentations with Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bips-hb/bips-typst"
+
 [bytefield."0.0.8"]
 url = "https://packages.typst.org/preview/bytefield-0.0.8.tar.gz"
 hash = "sha256-fV2+Mv9DoMpYBKwljBCvlWhNiyWMwDeJCHPaa+y9aeA="
@@ -4016,6 +4224,21 @@ license = [
 ]
 homepage = "https://github.com/rice8y/caletz"
 
+[calligraphics."1.0.0"]
+url = "https://packages.typst.org/preview/calligraphics-1.0.0.tar.gz"
+hash = "sha256-1hBcr4BnjiESZAfQ0A5uMwcSVtiFLx4gUM2GPmNFJbw="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "linguify_0_5_0",
+    "metalogo_1_2_0",
+    "voronay_0_1_0",
+]
+description = "A typst resume template fill with colorfull triangles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lieunoir/calligraphics"
+
 [callisto."0.2.5"]
 url = "https://packages.typst.org/preview/callisto-0.2.5.tar.gz"
 hash = "sha256-xM9AJa+Lk7lUlrHC/VSJCBMSK+LlMKJc+bAPAsAf+tU="
@@ -4086,6 +4309,26 @@ license = [
 ]
 homepage = "https://github.com/knuesel/callisto"
 
+[calloutly."1.0.0"]
+url = "https://packages.typst.org/preview/calloutly-1.0.0.tar.gz"
+hash = "sha256-DlcM6IksbBoXbyT2Dn2nmLJWhWQ8B34dzzxO0xFkQgQ="
+typstDeps = []
+description = "Create customizable Markdown-style Callouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Alpha9463/typst-callout"
+
+[calloutly."0.1.0"]
+url = "https://packages.typst.org/preview/calloutly-0.1.0.tar.gz"
+hash = "sha256-aPGwa81+kAGWY34kWYd9tQymIAMJWLW0bI19R7D56XQ="
+typstDeps = []
+description = "Create customizable Markdown-style Callouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Alpha9463/typst-callout"
+
 [calmly-touying."0.2.0"]
 url = "https://packages.typst.org/preview/calmly-touying-0.2.0.tar.gz"
 hash = "sha256-qmY8m+NpTTgywcwnLiyeTfTlmW0ATKMozEhwjRo1Fiw="
@@ -4140,6 +4383,18 @@ license = [
 ]
 homepage = "https://github.com/VincentTam/pycantonese-parser"
 
+[cap-able."0.0.1"]
+url = "https://packages.typst.org/preview/cap-able-0.0.1.tar.gz"
+hash = "sha256-4kAQOkYi5T6Ch8R8lPFPoSpJ7GITGu3dwUBNZ7u5Ro8="
+typstDeps = [
+    "tablem_0_3_0",
+]
+description = "Professional three-line tables and figures with bilingual captions, continued tables/figures, subfigures, and 25+ language support for academic documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-cap-able"
+
 [cartao."0.2.0"]
 url = "https://packages.typst.org/preview/cartao-0.2.0.tar.gz"
 hash = "sha256-EN47shdewOszij89m1kqWciX9C27PGTIfpJsV29zA+s="
@@ -4302,6 +4557,18 @@ license = [
 ]
 homepage = "https://github.com/andreasKroepelin/cetramed-polylux"
 
+[cetz."0.5.0"]
+url = "https://packages.typst.org/preview/cetz-0.5.0.tar.gz"
+hash = "sha256-PYN6oSrgLX6S1WKAI8AiSnrkIzMom7POFNFKMcdcJaY="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "Drawing with Typst made easy, providing an API inspired by TikZ and Processing. Includes modules for plotting, charts and tree layout"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/cetz-package/cetz"
+
 [cetz."0.4.2"]
 url = "https://packages.typst.org/preview/cetz-0.4.2.tar.gz"
 hash = "sha256-fbYS5HNKNKF7JYAdG0xFMLryFoLAv4Kd3kV3rqiKWVo="
@@ -4644,6 +4911,15 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[charged-pace."0.1.0"]
+url = "https://packages.typst.org/preview/charged-pace-0.1.0.tar.gz"
+hash = "sha256-NQSfVELl2sAaekaolwyVfDs4a1p7DbEJI5g7ee/Fi+s="
+typstDeps = []
+description = "Dissertation or thesis in the format required by Pace University"
+license = [
+    "MIT-0",
+]
+
 [charged-vde."1.0.0"]
 url = "https://packages.typst.org/preview/charged-vde-1.0.0.tar.gz"
 hash = "sha256-2ybxBUcgdltcmFZSZHNWsbDXjaK0UsYxWfyLaVVWFqg="
@@ -5002,6 +5278,18 @@ license = [
 ]
 homepage = "https://github.com/JeppeKlitgaard/chomp"
 
+[chordish."0.2.2"]
+url = "https://packages.typst.org/preview/chordish-0.2.2.tar.gz"
+hash = "sha256-oajeuplN1X9jATQKp/VJYDlDQU+j9AbDwEzw3KhaM9c="
+typstDeps = [
+    "conchord_0_4_0",
+]
+description = "A simple template for creating guitar and ukulele chord sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/soxfox42/chordish"
+
 [chordish."0.2.1"]
 url = "https://packages.typst.org/preview/chordish-0.2.1.tar.gz"
 hash = "sha256-gUljxfaxVvGg2SqIR52StsgjjHM1K0q+P9JpIWShS6Y="
@@ -5502,6 +5790,15 @@ license = [
 ]
 homepage = "https://github.com/neruthes/typstpkg-cjk-unshrink"
 
+[clari-docs."0.1.0"]
+url = "https://packages.typst.org/preview/clari-docs-0.1.0.tar.gz"
+hash = "sha256-IN9hC9VhHgKwzx+5fSMkiW+e1NfOAwqgsS6LkI4ih4M="
+typstDeps = []
+description = "Comprehensive and highly-customizable presentations"
+license = [
+    "MIT-0",
+]
+
 [classic-aau-report."0.3.1"]
 url = "https://packages.typst.org/preview/classic-aau-report-0.3.1.tar.gz"
 hash = "sha256-kDy0Z0f2ifKOdKa/PaPP608qXzmw1E6NTL40dIUY0iQ="
@@ -5745,6 +6042,21 @@ license = [
 ]
 homepage = "https://github.com/NicolaiSchmid/clean-ats-cv"
 
+[clean-barm."1.0.0"]
+url = "https://packages.typst.org/preview/clean-barm-1.0.0.tar.gz"
+hash = "sha256-ojy672eEkugGw9Clq8GUNlNpKbokI6GOzoO8RohLmgE="
+typstDeps = [
+    "codelst_2_0_2",
+    "decasify_0_11_3",
+    "prequery_0_2_0",
+    "transl_0_2_0",
+]
+description = "Various documents for the Berufsakademie Rhein-Main"
+license = [
+    "MIT",
+]
+homepage = "https://git.thebread.dev/thebreadcompany/clean-barm"
+
 [clean-cnam-template."1.6.4"]
 url = "https://packages.typst.org/preview/clean-cnam-template-1.6.4.tar.gz"
 hash = "sha256-34CKrY9mkuYN3ewmWW75W//OV/AHIPpV38m36Vb+ASw="
@@ -6101,6 +6413,20 @@ license = [
 ]
 homepage = "https://github.com/testspieler09/clean-hwr-template"
 
+[clean-math-paper."0.2.6"]
+url = "https://packages.typst.org/preview/clean-math-paper-0.2.6.tar.gz"
+hash = "sha256-dIf5FE7Rqt564CI+YqUT94zeEX3oDei58YqKM5u9gdE="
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
 [clean-math-paper."0.2.5"]
 url = "https://packages.typst.org/preview/clean-math-paper-0.2.5.tar.gz"
 hash = "sha256-PsQGRUPo52lju3ARmY2C9oKWCc4merfRkDEgON3YgPQ="
@@ -6347,6 +6673,18 @@ license = [
 ]
 homepage = "https://codeberg.org/ruebe5w/clean-othaw"
 
+[clean-uoft-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/clean-uoft-thesis-0.1.1.tar.gz"
+hash = "sha256-huXwGuCGWGowQ0pu2T5vgKMLVMOmuylsuA0/LIxj+6w="
+typstDeps = [
+    "wordometer_0_1_5",
+]
+description = "Unofficial formatting-compliant masters and doctoral thesese for the School of Graduate Studies at the University of Toronto"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pvelayudhan/clean-uoft-thesis"
+
 [clean-uoft-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/clean-uoft-thesis-0.1.0.tar.gz"
 hash = "sha256-r+ojrTHkXSjQJD0nyQXbu8YgybLcP8Zr4LZPU/Zcwsg="
@@ -6405,6 +6743,16 @@ license = [
 ]
 homepage = "https://gitlab.hpi.de/robert.richter/typst-research-proposal-template/"
 
+[cleanified-hpi-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.1.0.tar.gz"
+hash = "sha256-i9PVHwzDggQOO3gJV3Ai702hftGqFve7248bcrxz37c="
+typstDeps = []
+description = "A clean thesis template for Bachelor's and Master's theses at HPI, University of Potsdam"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felixhoffmnn/hpi-thesis-template"
+
 [cleanified-hpi-thesis."0.0.1"]
 url = "https://packages.typst.org/preview/cleanified-hpi-thesis-0.0.1.tar.gz"
 hash = "sha256-g4gquvnBSVczNbu5dg7xcO9QcVHfDWQ28e231INWAN8="
@@ -6709,6 +7057,16 @@ license = [
 ]
 homepage = "https://github.com/AlexanderBrevig/typst-forth"
 
+[codegds."0.1.0"]
+url = "https://packages.typst.org/preview/codegds-0.1.0.tar.gz"
+hash = "sha256-px4lZ7P9dcAvf3o7cJngGPIVGh46tbQmYV/EBZCjSec="
+typstDeps = []
+description = "Syntax highlighting support for the GDScript programming language"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Kioraga/typst-gdscript"
+
 [codelst."2.0.2"]
 url = "https://packages.typst.org/preview/codelst-2.0.2.tar.gz"
 hash = "sha256-nroAmdKRY2YqxCC+/E+Ql/FxxFugPjjbOW3BwPBZLVU="
@@ -7252,6 +7610,15 @@ license = [
 ]
 homepage = "https://gitlab.com/giacomogallina/commute"
 
+[conch."0.1.0"]
+url = "https://packages.typst.org/preview/conch-0.1.0.tar.gz"
+hash = "sha256-51loloarpJygA/JPssSXygGpzxQDgBx7MRmkJDv+yE4="
+typstDeps = []
+description = "Simulate a shell and render terminal sessions in documents"
+license = [
+    "MIT",
+]
+
 [conchord."0.4.0"]
 url = "https://packages.typst.org/preview/conchord-0.4.0.tar.gz"
 hash = "sha256-4q/sHHFsy5zWHEumQRr8chYaONCmAhVZbznOQxrr7TE="
@@ -7389,6 +7756,15 @@ license = [
 ]
 homepage = "https://github.com/E-Paroxysme/Typst_Visual"
 
+[corkscrew."0.1.0"]
+url = "https://packages.typst.org/preview/corkscrew-0.1.0.tar.gz"
+hash = "sha256-hE+2q9yspm23+4cyJRxFu7nSd11KU+VEPArP98MIBcA="
+typstDeps = []
+description = "Generate color scales based on Dave Green’s cubehelix color scheme"
+license = [
+    "MIT",
+]
+
 [covered-cs-thesis."0.1.5"]
 url = "https://packages.typst.org/preview/covered-cs-thesis-0.1.5.tar.gz"
 hash = "sha256-mNP3IN8ygS4lXfjUAArC40zztzaZQyHGfj4KcQkrBD8="
@@ -7557,6 +7933,26 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/ctheorems"
 
+[ctxjs."0.4.1"]
+url = "https://packages.typst.org/preview/ctxjs-0.4.1.tar.gz"
+hash = "sha256-MmaQTbEWLDaJQyrKxHa7Hc37kAwUn+WlY4JpXRu+NEg="
+typstDeps = []
+description = "Run javascript in contexts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-ctxjs-package"
+
+[ctxjs."0.4.0"]
+url = "https://packages.typst.org/preview/ctxjs-0.4.0.tar.gz"
+hash = "sha256-wrQp1mMykchnc5Qzh5FQdR7Il5vuZ3YirQFRrLZO134="
+typstDeps = []
+description = "Run javascript in contexts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lublak/typst-ctxjs-package"
+
 [ctxjs."0.3.2"]
 url = "https://packages.typst.org/preview/ctxjs-0.3.2.tar.gz"
 hash = "sha256-vkyxCsaEGn8Myhfzk4YGqZxQ9JbBbXxb1S2WaElIW/E="
@@ -7617,6 +8013,23 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-ctxjs-package"
 
+[ctyp."0.3.1"]
+url = "https://packages.typst.org/preview/ctyp-0.3.1.tar.gz"
+hash = "sha256-8p3YLwQUxChyDDkZvW34hgt8OJjn3Jd7Yv4hSzSBNbw="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "elembic_1_1_1",
+    "marge_0_1_0",
+    "theorion_0_5_0",
+    "tidy_0_4_3",
+]
+description = "A Typst package for Chinese typography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hpdell/ctyp"
+
 [ctyp."0.3.0"]
 url = "https://packages.typst.org/preview/ctyp-0.3.0.tar.gz"
 hash = "sha256-sC9FbU5NTC+E9tGsEs4hKq7HW8IrT4gGOTl+hNaAnL0="
@@ -8072,6 +8485,19 @@ license = [
 ]
 homepage = "https://github.com/ErrorTeaPot/Cyberschool_template"
 
+[cyberschool-errorteaplate."0.1.4"]
+url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.4.tar.gz"
+hash = "sha256-BHJNjdvj53BHDhvqjkSRk0bLBUzlbYazd+ZXzgj0FSo="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_8",
+]
+description = "This is a template originaly made for the Cyberschool of Rennes, a Cybersecurity school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ErrorTeaPot/Cyberschool_template"
+
 [cyberschool-errorteaplate."0.1.3"]
 url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.3.tar.gz"
 hash = "sha256-k/zpxcsIv47M6YPy5eNl2YVh/RicIVJH595xbzSicqY="
@@ -8682,6 +9108,16 @@ license = [
 ]
 homepage = "https://github.com/0rphee/derive-it"
 
+[diagraph."0.3.7"]
+url = "https://packages.typst.org/preview/diagraph-0.3.7.tar.gz"
+hash = "sha256-6TnXXx0zQzZryH6L7Dh5EICe39sZM9la7OQc+wbWK6M="
+typstDeps = []
+description = "Draw graphs with Graphviz. Use mathematical formulas as labels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Robotechnic/diagraph.git"
+
 [diagraph."0.3.6"]
 url = "https://packages.typst.org/preview/diagraph-0.3.6.tar.gz"
 hash = "sha256-LBplb807NgR0oovh7fxRWpqhOBfxm7uyETgj3Q7otTw="
@@ -8995,6 +9431,25 @@ license = [
 ]
 homepage = "https://github.com/ParaN3xus/digestify"
 
+[digidraw."0.9.2"]
+url = "https://packages.typst.org/preview/digidraw-0.9.2.tar.gz"
+hash = "sha256-5zjaQF5VludfGiYTOH/u1iphWIcMtNzd1jgaoSwWzB0="
+typstDeps = [
+    "cetz_0_4_2",
+    "chribel_1_2_0",
+    "cmarker_0_1_8",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "fletcher_0_5_8",
+    "tableau-icons_0_340_0",
+    "tidy_0_4_3",
+]
+description = "Drawing digital timing diagrams with style and (almost all of) the WaveDrom syntax"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-digidraw"
+
 [digidraw."0.9.1"]
 url = "https://packages.typst.org/preview/digidraw-0.9.1.tar.gz"
 hash = "sha256-GPJn18nDvucaeK23u1S/5MdtBbeuQZmJc4++6tCxdiM="
@@ -9232,6 +9687,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-droplet"
 
+[dtree."0.1.1"]
+url = "https://packages.typst.org/preview/dtree-0.1.1.tar.gz"
+hash = "sha256-KTJ+Us6XVsZqcf8y2dKrDvtfwHKskg1Pxsd61UlbRBU="
+typstDeps = []
+description = "A flexible package for visualizing directory trees and file structures using indented text"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/dtree"
+
 [dtree."0.1.0"]
 url = "https://packages.typst.org/preview/dtree-0.1.0.tar.gz"
 hash = "sha256-aUpZD4PwQSht7X4SZTvbRn1DOqd68/ykxMDBmKO7qGQ="
@@ -9311,6 +9776,19 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[easy-wi-hwr."0.1.1"]
+url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.1.tar.gz"
+hash = "sha256-gWUB+bImYiPNxsURDAA9sbaqBqsJ/0KCEv6D4HFi61A="
+typstDeps = [
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+]
+description = "Paper template for HWR Berlin (Wirtschaftsinformatik"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lultoni/hwr-typst-template"
+
 [easy-wi-hwr."0.1.0"]
 url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.0.tar.gz"
 hash = "sha256-FFtF1KQEU67+h2+PILzZOQ/cZ5djeTAMZzDoUBzs3Vw="
@@ -9672,6 +10150,16 @@ license = [
 ]
 homepage = "https://github.com/retroflexivity/typst-eggs"
 
+[electify."0.2.0"]
+url = "https://packages.typst.org/preview/electify-0.2.0.tar.gz"
+hash = "sha256-0Ofx2kQLVPBhUsCl1273UgykQaZRwsgUBE/OOzK2gDw="
+typstDeps = []
+description = "A German & Austrian Election Ballot Paper helping visualize the dual-voting system (Erststimme & Zweitstimme"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/G0STG0D/electify"
+
 [electify."0.1.1"]
 url = "https://packages.typst.org/preview/electify-0.1.1.tar.gz"
 hash = "sha256-THxg8Rvy08WCwrOBAjAgyZXsxWtwr1QNgx5mZ3HZob0="
@@ -9803,6 +10291,19 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/elembic"
 
+[elsearticle."2.1.0"]
+url = "https://packages.typst.org/preview/elsearticle-2.1.0.tar.gz"
+hash = "sha256-PCJKHstprcidlbqhoy4QVB4ZOK1APhAtW0IkeLybkwI="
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
 [elsearticle."2.0.3"]
 url = "https://packages.typst.org/preview/elsearticle-2.0.3.tar.gz"
 hash = "sha256-67KLevLgwjjRMaZWSyBQktuSYRY9d0LVsCfdTKAf/tA="
@@ -10065,6 +10566,16 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[endfield-doc."0.1.0"]
+url = "https://packages.typst.org/preview/endfield-doc-0.1.0.tar.gz"
+hash = "sha256-jXypE1mpEr7pP92ebnh3dHzm8l3SAXx8bkWdsEYft6Q="
+typstDeps = []
+description = "A4 document theme styled after the Arknights: Endfield aesthetic"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ives-Natsume/typst-endfield-doc-theme.git"
+
 [energy-dia."0.1.0"]
 url = "https://packages.typst.org/preview/energy-dia-0.1.0.tar.gz"
 hash = "sha256-LlYK9L8tNKPrpBIe8l0Pmzgmc9wm+IWTsPIqdWgkrXM="
@@ -10389,6 +10900,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-etykett"
 
+[examify."0.1.1"]
+url = "https://packages.typst.org/preview/examify-0.1.1.tar.gz"
+hash = "sha256-1dgSCLdqpxvX9/eVDAG83hkwlMpJfyrWEk2SqNFHjYQ="
+typstDeps = []
+description = "A simple typst template to create question papers for exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tarunjana/examify"
+
 [examify."0.1.0"]
 url = "https://packages.typst.org/preview/examify-0.1.0.tar.gz"
 hash = "sha256-RpvIZMnN1Nq0dnyHwf79aAs/4BNZsJFYkgTjRWVJOok="
@@ -10635,6 +11156,18 @@ license = [
 ]
 homepage = "https://github.com/CarloSchafflik12/typst-ez-today"
 
+[ezchem."0.1.1"]
+url = "https://packages.typst.org/preview/ezchem-0.1.1.tar.gz"
+hash = "sha256-s5rV+zNCZoiLoSGE+8afS/pIx7MxpFe0urgZevcmCiw="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw atomic or ionic structures powered by ctez and single or double line bridge"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezchem.git"
+
 [ezchem."0.1.0"]
 url = "https://packages.typst.org/preview/ezchem-0.1.0.tar.gz"
 hash = "sha256-hz1jR4YM86sqCpaSeVe0bpEo1WRhQ/3N2axGJ5hPxMk="
@@ -10647,6 +11180,16 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
+[ezexam."0.3.1"]
+url = "https://packages.typst.org/preview/ezexam-0.3.1.tar.gz"
+hash = "sha256-ytc3KolZuS0spj007QdZCzchglV/sZ3ehCe2GsydaYI="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [ezexam."0.3.0"]
 url = "https://packages.typst.org/preview/ezexam-0.3.0.tar.gz"
 hash = "sha256-2AMPyJGWf8JUG7PsZ5/xFPUJpMg3LDwuMMIQp+FFeps="
@@ -10877,6 +11420,18 @@ license = [
 ]
 homepage = "https://github.com/han190/fancy-affil"
 
+[fancy-cookbook."2.0.0"]
+url = "https://packages.typst.org/preview/fancy-cookbook-2.0.0.tar.gz"
+hash = "sha256-rsNVo/c1kVyqZryIuFS5PG+FWORvdopfNs5xJvi99TE="
+typstDeps = [
+    "datify_1_0_1",
+]
+description = "Create simple recipe collections and cookbooks in color and your language"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ajrarn/fancy-cookbook"
+
 [fancy-cookbook."1.0.0"]
 url = "https://packages.typst.org/preview/fancy-cookbook-1.0.0.tar.gz"
 hash = "sha256-x4+P/zivHaVgvol7BQGjIxK0hfjTPFIcMv7OV6ZGla4="
@@ -10973,6 +11528,16 @@ license = [
 ]
 homepage = "https://github.com/3sdras/ferrmat"
 
+[fervojo."0.1.1"]
+url = "https://packages.typst.org/preview/fervojo-0.1.1.tar.gz"
+hash = "sha256-qVvYEN6cyzPJOSNQuHFjjwGUgHbj8WLlEV5wvSayHJg="
+typstDeps = []
+description = "railroad for typst, powered by wasm"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leiserfg/fervojo"
+
 [fervojo."0.1.0"]
 url = "https://packages.typst.org/preview/fervojo-0.1.0.tar.gz"
 hash = "sha256-icOqJl4Gc0H88UBPbS5XWTzhA3XqtTdtYykJjEIDSaA="
@@ -12718,6 +13283,30 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.9.0"]
+url = "https://packages.typst.org/preview/genotypst-0.9.0.tar.gz"
+hash = "sha256-2xolKSP1CDCv1qdRL00cWAVtBJgS1U6nYyt9cl+ypHM="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
+[genotypst."0.8.0"]
+url = "https://packages.typst.org/preview/genotypst-0.8.0.tar.gz"
+hash = "sha256-P1nLNKIJjwLFgJCXQfYw+2JxLThj+ZeFAHoHzTbpitE="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.7.0"]
 url = "https://packages.typst.org/preview/genotypst-0.7.0.tar.gz"
 hash = "sha256-JqcxZc4ylxpZeRmL5UkuIInmnIQlH7MCV5j1LetQWKg="
@@ -13284,6 +13873,18 @@ license = [
 ]
 homepage = "https://github.com/slashformotion/glossarium"
 
+[glossy."0.9.1"]
+url = "https://packages.typst.org/preview/glossy-0.9.1.tar.gz"
+hash = "sha256-dIg4SYfnblRtwgRVDZLZj1eNApQPFZQ8/X9ls7UfsIY="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "A very simple glossary system with easily customizable output"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/swaits-typst-packages/glossy/"
+
 [glossy."0.9.0"]
 url = "https://packages.typst.org/preview/glossy-0.9.0.tar.gz"
 hash = "sha256-D77rwxgS1egHMYbqXUgSTkryvQyKzHtQ/Dahyeb6KiE="
@@ -13578,6 +14179,16 @@ license = [
     "MIT",
 ]
 
+[grape-suite."4.0.0"]
+url = "https://packages.typst.org/preview/grape-suite-4.0.0.tar.gz"
+hash = "sha256-I2h1XDadkO3YpjSUbfADzw4Bp6mNbK37NRyvURQxtwc="
+typstDeps = []
+description = "Library of templates for exams, seminar papers, homeworks, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/piepert/grape-suite"
+
 [grape-suite."3.1.0"]
 url = "https://packages.typst.org/preview/grape-suite-3.1.0.tar.gz"
 hash = "sha256-lIeuFWj6l5wbDTucXEHBk+3vdalMIVbBcjD7Sys1ovA="
@@ -14552,6 +15163,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-bachelor-thesis."0.5.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.5.0.tar.gz"
+hash = "sha256-y3RuWHrhvO7IH0cPRM9s3k0dK628Kho4uvYE7jBVJeA="
+typstDeps = [
+    "glossarium_0_5_3",
+    "haw-hamburg_0_5_0",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg department of Computer Science design"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-bachelor-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.4.0.tar.gz"
 hash = "sha256-97iY2zDg42J8dm6PWqbGimZ/VJbB6B8JoCguJ60JSKs="
@@ -15028,6 +15652,26 @@ license = [
 ]
 homepage = "https://github.com/hei-templates/hei-synd-thesis"
 
+[hei-synd-thesis."0.3.1"]
+url = "https://packages.typst.org/preview/hei-synd-thesis-0.3.1.tar.gz"
+hash = "sha256-p65Dk3iZr9sBGhyN9rixA6GhTLCIj5hUmi8Ifx8XO+c="
+typstDeps = [
+    "cheq_0_3_0",
+    "codelst_2_0_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "fractusist_0_3_2",
+    "glossarium_0_5_10",
+    "icu-datetime_0_2_1",
+    "mmdr_0_2_1",
+    "wordometer_0_1_5",
+]
+description = "A thesis template tailored to the Systems Engineering (Synd) program at the HEI-Vs School of Engineering, Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hei-templates/hei-synd-thesis"
+
 [hei-synd-thesis."0.2.3"]
 url = "https://packages.typst.org/preview/hei-synd-thesis-0.2.3.tar.gz"
 hash = "sha256-KoYYcw2W3RZreVymiDFMM71GvpUmtZle/lZWbG8q+t8="
@@ -15235,6 +15879,17 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-heroic"
 
+[hetvid."0.2.1"]
+url = "https://packages.typst.org/preview/hetvid-0.2.1.tar.gz"
+hash = "sha256-LoEFGE9I+RvuqNMh1dgIGIncMKpttWAAZr2JoUqHhAc="
+typstDeps = [
+    "zebraw_0_6_1",
+]
+description = "A template for light notes"
+license = [
+    "MIT-0",
+]
+
 [hetvid."0.2.0"]
 url = "https://packages.typst.org/preview/hetvid-0.2.0.tar.gz"
 hash = "sha256-WJUvjKgAIaxV9KSM9+nCuylTF00GNaGeO585vnokj9E="
@@ -15493,6 +16148,16 @@ license = [
 ]
 homepage = "https://github.com/mkpoli/hundouk"
 
+[husky-uw-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/husky-uw-thesis-0.1.0.tar.gz"
+hash = "sha256-6qvOQWECvn8OUVomxv8y8br5vT7Kd2/0ByWsD2nbSXs="
+typstDeps = []
+description = "Doctoral dissertation and master's thesis template for the University of Washington, Seattle"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Yuan-Ru-Lin/husky-uw-thesis"
+
 [hy-dro-gen."0.1.2"]
 url = "https://packages.typst.org/preview/hy-dro-gen-0.1.2.tar.gz"
 hash = "sha256-Ri8wskUHxxhJ0gdbXoAz+jvEmBboPNwMWVS54N64efI="
@@ -15607,6 +16272,18 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/hydra"
 
+[hydra."0.3.0"]
+url = "https://packages.typst.org/preview/hydra-0.3.0.tar.gz"
+hash = "sha256-znoyYAgFo/Gh6f0KVtVp8tsN2EQ+ANPFlXiLYQR2PXY="
+typstDeps = [
+    "oxifmt_0_2_0",
+]
+description = "Query and display headings of the currently active section"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tingerrr/hydra"
+
 [hydra."0.2.0"]
 url = "https://packages.typst.org/preview/hydra-0.2.0.tar.gz"
 hash = "sha256-lMSAwhFknlTsdnJF5tEGpBntQOVYfn0jTenncswx9I8="
@@ -15871,6 +16548,16 @@ license = [
 ]
 homepage = "https://github.com/ecstrema/iconify-typst"
 
+[icu-datetime."0.2.2"]
+url = "https://packages.typst.org/preview/icu-datetime-0.2.2.tar.gz"
+hash = "sha256-BCVK1SRYtAU+t7CJTpsYa/DZex4kG3wjtDiRPExLHoU="
+typstDeps = []
+description = "Date and time formatting using ICU4X via WASM"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nerixyz/icu-typ"
+
 [icu-datetime."0.2.1"]
 url = "https://packages.typst.org/preview/icu-datetime-0.2.1.tar.gz"
 hash = "sha256-tPYkNbw69hil04Rz+iePcr1IabbWKpx/TXXukspvfqw="
@@ -16660,6 +17347,18 @@ license = [
 ]
 homepage = "https://github.com/euwbah/intextual"
 
+[intsketcher."0.5.0"]
+url = "https://packages.typst.org/preview/intsketcher-0.5.0.tar.gz"
+hash = "sha256-4pWeSY/zHRWzSVZ7JZiD7CW2i3Z2XLK1QqrzIWcAHKo="
+typstDeps = [
+    "cetz-plot_0_1_2",
+]
+description = "A package to draw Riemann sums and Darboux sums of functions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VincentTam/intsketcher"
+
 [invicta-thesis."1.1.0"]
 url = "https://packages.typst.org/preview/invicta-thesis-1.1.0.tar.gz"
 hash = "sha256-VJAA89Y1si6Tt0r/QygREJTDYQglXzpEBYSqe3AxDb0="
@@ -16690,6 +17389,21 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.2.0"]
+url = "https://packages.typst.org/preview/invoice-pro-0.2.0.tar.gz"
+hash = "sha256-bV/9IGp/8gpOwOKmwDmpzNFMguvJbH1/UIgINtJQnHQ="
+typstDeps = [
+    "ibanator_0_1_0",
+    "letter-pro_3_0_0",
+    "loom_0_1_0",
+    "sepay_0_1_1",
+]
+description = "A professional, DIN 5008 compliant invoice template with automatic calculations and EPC-QR-Code (GiroCode) support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/invoice-pro"
+
 [invoice-pro."0.1.1"]
 url = "https://packages.typst.org/preview/invoice-pro-0.1.1.tar.gz"
 hash = "sha256-KCj89MzlCmpdnKj4/62RgZzFLYKN6n9CnsCOvISWItU="
@@ -17825,6 +18539,16 @@ license = [
 ]
 homepage = "https://github.com/derekchai/typst-karnaugh-map"
 
+[k-mapper."1.1.0"]
+url = "https://packages.typst.org/preview/k-mapper-1.1.0.tar.gz"
+hash = "sha256-2sqjAMkjCwcgI4OOLfrzwyUc4Rx28EoPHxFeFfYB80E="
+typstDeps = []
+description = "A package to add Karnaugh maps into Typst projects"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/derekchai/typst-karnaugh-map"
+
 [k-mapper."1.0.0"]
 url = "https://packages.typst.org/preview/k-mapper-1.0.0.tar.gz"
 hash = "sha256-w8GanT6MurAkT3T6nKCWxLMIWwRxbsLSbGSCtcrOqAo="
@@ -18375,6 +19099,18 @@ license = [
 ]
 homepage = "https://github.com/HellOwhatAs/larnt/tree/master/examples/larnt_typst"
 
+[larrow."1.1.0"]
+url = "https://packages.typst.org/preview/larrow-1.1.0.tar.gz"
+hash = "sha256-i+Jly3WmG5cPyg4wym4FJH+fyEs0ZXvgfhlO0rYH+O0="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw and style arrows between labels"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/larrow"
+
 [larrow."1.0.1"]
 url = "https://packages.typst.org/preview/larrow-1.0.1.tar.gz"
 hash = "sha256-zPQKqYvJ2RB8FL/FR0c2o2LsRxXAX+uTszpXZkR8DAY="
@@ -18758,6 +19494,18 @@ license = [
 ]
 homepage = "https://github.com/Marmare314/lemmify"
 
+[lemming."0.2.0"]
+url = "https://packages.typst.org/preview/lemming-0.2.0.tar.gz"
+hash = "sha256-g9mEhXhOtxu4ETuJ/kNylsegauyDnD67NL33DONA3jU="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Math environments working similar to native elements"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://codeberg.org/fgolke/typst-lemming"
+
 [lemming."0.1.0"]
 url = "https://packages.typst.org/preview/lemming-0.1.0.tar.gz"
 hash = "sha256-Ye59p77y96LgJ7w5nBHF0cLSlDjmTc6bpwibKQFY4YQ="
@@ -19504,6 +20252,16 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-presets."1.2.0"]
+url = "https://packages.typst.org/preview/malos-presets-1.2.0.tar.gz"
+hash = "sha256-PziN2OFY6MAi5z73YaXJ8QBD+mAHm+6rX518lZhBQrc="
+typstDeps = []
+description = "A set of bare-bones presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-presets"
+
 [malos-presets."1.1.0"]
 url = "https://packages.typst.org/preview/malos-presets-1.1.0.tar.gz"
 hash = "sha256-40CTWToCEvA6DocLLqfInPIaKE5fXRqMmLlmWenj0Yk="
@@ -19605,6 +20363,20 @@ license = [
 ]
 homepage = "https://github.com/ryuryu-ymj/mannot"
 
+[mannot."0.2.3"]
+url = "https://packages.typst.org/preview/mannot-0.2.3.tar.gz"
+hash = "sha256-FByqhbapg8hXEr2F+LsIz9chdNXLHoiOaotB6JxT+jE="
+typstDeps = [
+    "codly_1_2_0",
+    "tidy_0_4_0",
+    "tidy_0_4_2",
+]
+description = "A package for marking and annotating in math blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/mannot"
+
 [mannot."0.2.2"]
 url = "https://packages.typst.org/preview/mannot-0.2.2.tar.gz"
 hash = "sha256-RyfrlOhE3KfyWYAp2PaGVRKKk/k+phT356aXP5/Tpvk="
@@ -20222,6 +20994,16 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/meander.typ"
 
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
@@ -21177,6 +21959,16 @@ license = [
     "MIT-0",
 ]
 
+[minimalyst-academic-report."0.1.0"]
+url = "https://packages.typst.org/preview/minimalyst-academic-report-0.1.0.tar.gz"
+hash = "sha256-qS6PDzA2nUxXkI5aPQkvXve5I/tbbxWjPwwN6tUZGZ0="
+typstDeps = []
+description = "A minimalyst report template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/casemiromjm/report-template"
+
 [minitoc."0.1.0"]
 url = "https://packages.typst.org/preview/minitoc-0.1.0.tar.gz"
 hash = "sha256-4VtBpY3MKbWtGZIkKnbPVm17ChcV53/MgIj+AkZ/X6I="
@@ -21235,6 +22027,26 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/mino"
 
+[mitex."0.2.7"]
+url = "https://packages.typst.org/preview/mitex-0.2.7.tar.gz"
+hash = "sha256-BG4csWQ2NjjXFIg+mHpTcdXURkR29x8eNugpiTwZpJ0="
+typstDeps = []
+description = "LaTeX support for Typst, powered by Rust and WASM"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/mitex-rs/mitex"
+
+[mitex."0.2.6"]
+url = "https://packages.typst.org/preview/mitex-0.2.6.tar.gz"
+hash = "sha256-u9wWAsK76NjJTDDxNtlp+vucB9Yiop0Sw2+kJyejRZM="
+typstDeps = []
+description = "LaTeX support for Typst, powered by Rust and WASM"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/mitex-rs/mitex"
+
 [mitex."0.2.5"]
 url = "https://packages.typst.org/preview/mitex-0.2.5.tar.gz"
 hash = "sha256-kvVQT22lWFLxlfXwWC9wWgZXVJMJEf63Uuzri0/NnqY="
@@ -21720,6 +22532,19 @@ license = [
 ]
 homepage = "https://github.com/Rsweater/cug-thesis-typst"
 
+[modern-cv."0.10.0"]
+url = "https://packages.typst.org/preview/modern-cv-0.10.0.tar.gz"
+hash = "sha256-6fDzsQyQvG/QZwVd2Kj6rXZ5BU9Go8rpOSEmEv1YmeA="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "linguify_0_5_0",
+]
+description = "A modern resume template based on the Awesome-CV Latex template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ptsouchlos/modern-cv"
+
 [modern-cv."0.9.0"]
 url = "https://packages.typst.org/preview/modern-cv-0.9.0.tar.gz"
 hash = "sha256-WDxVubQ1UYDUnjMgpYTwbQQ+0QoP7Ya9ZfyKPBfkWtI="
@@ -22439,6 +23264,19 @@ license = [
 ]
 homepage = "https://github.com/nju-lug/modern-nju-thesis"
 
+[modern-npu-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-npu-thesis-0.1.0.tar.gz"
+hash = "sha256-5vuE3wEkiGYCAGTO8ne5Ee8T1nEpdvFqAfc7fbrguW8="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+]
+description = "西北工业大学学位论文模板。Modern Northwestern Polytechnical University Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/1195343015/modern-npu-thesis"
+
 [modern-ovgu-fma-polylux."1.0.0"]
 url = "https://packages.typst.org/preview/modern-ovgu-fma-polylux-1.0.0.tar.gz"
 hash = "sha256-fUXLgeIVGYWXFntGeblVh3TuUw10qZ7Sa3DsG25e9rw="
@@ -22476,6 +23314,22 @@ license = [
     "MIT",
 ]
 
+[modern-pku-thesis."0.2.3"]
+url = "https://packages.typst.org/preview/modern-pku-thesis-0.2.3.tar.gz"
+hash = "sha256-OWW6ODad/WyhM7aU/pg5jpNWJBpqlMDsIob7YAA1V9g="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_3",
+    "itemize_0_2_0",
+]
+description = "Dissertation template for Peking University (PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/pkuthss-typst"
+
 [modern-pku-thesis."0.2.2"]
 url = "https://packages.typst.org/preview/modern-pku-thesis-0.2.2.tar.gz"
 hash = "sha256-1DmuRw0jMKHJCZ87r/xFDZioOUthqzdEWDlLYadS/UE="
@@ -23815,6 +24669,42 @@ license = [
 ]
 homepage = "https://github.com/Woodman3/modern-ysu-thesis"
 
+[modern-zhaw-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.3.0.tar.gz"
+hash = "sha256-/o1pv0ckiFgzB6MDW6ZI57lAV9BmXWEs+BChKyIDwUg="
+typstDeps = [
+    "biceps_0_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_1",
+    "tieflang_0_1_0",
+    "valkyrie_0_2_2",
+]
+description = "An unofficial template for ZHAW academic works, adapted from the official branding and guidelines"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
+
+[modern-zhaw-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.2.0.tar.gz"
+hash = "sha256-3dRaet0dVpcTG3jyKfrTOCia+QNh6/Wd6CeB1wZPk2c="
+typstDeps = [
+    "biceps_0_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_1",
+    "tieflang_0_1_0",
+    "valkyrie_0_2_2",
+]
+description = "An unofficial template for ZHAW academic works, adapted from the official branding and guidelines"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
+
 [modern-zhaw-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.1.1.tar.gz"
 hash = "sha256-daXByrs0DUSRmJNjtmyNUqeZZ7qJguoU9zeOSYA4g8Y="
@@ -24071,6 +24961,18 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/Typst-CV-Resume"
 
+[modiagram."0.1.0"]
+url = "https://packages.typst.org/preview/modiagram-0.1.0.tar.gz"
+hash = "sha256-MT7isp213FNeTFKHaUwrMB3IA5sbmTqUFscWl5dxDXE="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw molecular orbital and energy pathway diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jonathandip/modiagram"
+
 [modpattern."0.1.0"]
 url = "https://packages.typst.org/preview/modpattern-0.1.0.tar.gz"
 hash = "sha256-v6B3MyZ2A15rjM/vQVrcViYNIduoW08KzrYyq9tkTRw="
@@ -24117,6 +25019,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[monet-touying-cdu."1.0.0"]
+url = "https://packages.typst.org/preview/monet-touying-cdu-1.0.0.tar.gz"
+hash = "sha256-a6iTNOes9nMw5x9JeHZfUt9qPy7C7AoPteVaHsVHxrI="
+typstDeps = [
+    "touying_0_7_0",
+]
+description = "Monet touying slide theme for CDU, unofficial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TPPPP72/monet-touying-cdu"
+
 [moodular."0.1.0"]
 url = "https://packages.typst.org/preview/moodular-0.1.0.tar.gz"
 hash = "sha256-DdYByRv7l7idU6PCXSjmfwr/yVlZYn/U8yvLIE1Q470="
@@ -24208,6 +25122,16 @@ license = [
 ]
 homepage = "https://github.com/frozolotl/muchpdf"
 
+[muddy-mit-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/muddy-mit-thesis-0.1.0.tar.gz"
+hash = "sha256-DrNLpbj4gGaMH8/NqHQQIE78wMJbE5hMpqSjKwIHvms="
+typstDeps = []
+description = "Typst port of the MIT mitthesis LaTeX template (v1.22). Produces a thesis document conforming to MIT Libraries dissertation formatting requirements"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/joshpoll/muddy-mit-thesis"
+
 [muw-community-templates."0.1.2"]
 url = "https://packages.typst.org/preview/muw-community-templates-0.1.2.tar.gz"
 hash = "sha256-GXzJq4ZXr4EZ66SOuLmFoImckiLMxHrfWIbB6aZMNW4="
@@ -24717,6 +25641,17 @@ license = [
 ]
 homepage = "https://github.com/edgaremy/neural-netz"
 
+[neural-viz."0.1.0"]
+url = "https://packages.typst.org/preview/neural-viz-0.1.0.tar.gz"
+hash = "sha256-GH+QcojXjViTr5v0qyCmu9px0b+/YZTk37tShRYKjW4="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw neural network architecture graphs with CeTZ"
+license = [
+    "MIT",
+]
+
 [nexus-tools."0.1.0"]
 url = "https://packages.typst.org/preview/nexus-tools-0.1.0.tar.gz"
 hash = "sha256-cmvim5LfDkcl1PoTRJLSOTnfQ5O0L49/3q7gPtk36o0="
@@ -25708,6 +26643,22 @@ license = [
 ]
 homepage = "https://github.com/jassielof/typst-packages"
 
+[ori."0.2.5"]
+url = "https://packages.typst.org/preview/ori-0.2.5.tar.gz"
+hash = "sha256-hpmpS9iYb4ApUCgF4SnGo9hJ4I7sIbdNbcaZvlVE6Bw="
+typstDeps = [
+    "cmarker_0_1_8",
+    "mitex_0_2_7",
+    "numbly_0_1_0",
+    "tablem_0_3_0",
+    "theorion_0_6_0",
+]
+description = "Simple enough but expressive template for notes, reports, and documents in Chinese and English"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OrangeX4/typst-ori"
+
 [ori."0.2.4"]
 url = "https://packages.typst.org/preview/ori-0.2.4.tar.gz"
 hash = "sha256-Pz01wNoh7K6OXjlGyMKWs3hOjm5SGi7AM0tN51JBMz8="
@@ -26372,6 +27323,18 @@ license = [
 ]
 homepage = "https://github.com/ZaninDavide/patatrac"
 
+[patstdlib."0.3.1"]
+url = "https://packages.typst.org/preview/patstdlib-0.3.1.tar.gz"
+hash = "sha256-e7a8BoD5y8xbbcaCEmThUc1XCp907TPz8kRAXkJAJTg="
+typstDeps = [
+    "algorithmic_1_0_7",
+]
+description = "Some standard pieces I find useful: fonts, subfigures, algorithms, labeled enums, etc"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/patstdlib"
+
 [patstdlib."0.3.0"]
 url = "https://packages.typst.org/preview/patstdlib-0.3.0.tar.gz"
 hash = "sha256-/aNpCPP1nPQZ6qzlQG3whWpgki7wlCHrtzJuqEssqFY="
@@ -26561,6 +27524,16 @@ license = [
 ]
 homepage = "https://github.com/hackyardo/pdf-decorating"
 
+[peace-of-posters."0.6.0"]
+url = "https://packages.typst.org/preview/peace-of-posters-0.6.0.tar.gz"
+hash = "sha256-4KDZZC1KpHGEyV2AYpjKyBbSfQwS9EO5+cSpnS5/B3E="
+typstDeps = []
+description = "Create scientific posters in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jonaspleyer/peace-of-posters"
+
 [peace-of-posters."0.5.6"]
 url = "https://packages.typst.org/preview/peace-of-posters-0.5.6.tar.gz"
 hash = "sha256-oFZwuAptnhscrFLeJ3cjaZsIs1gbAMrxjkxKwwoMGmg="
@@ -26925,6 +27898,18 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/pergamon"
 
+[perlit."0.0.2"]
+url = "https://packages.typst.org/preview/perlit-0.0.2.tar.gz"
+hash = "sha256-niI7WPCT9Zb5G+FuPupcGs52xG2fBHEM1bwp6cxuU+Y="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render Obsidian graphs using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucaengelhard/perlit"
+
 [perlit."0.0.1"]
 url = "https://packages.typst.org/preview/perlit-0.0.1.tar.gz"
 hash = "sha256-VHDbrqe9OfHh8WzlwiuGrlMefoKDgyRnzWXgkPWVPPg="
@@ -27007,6 +27992,58 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.5.8"]
+url = "https://packages.typst.org/preview/phonokit-0.5.8.tar.gz"
+hash = "sha256-2jLw9i5b9S0un7T1p9ehm87i8DUTzL5u1TXIDXtXm5k="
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
+[phonokit."0.5.7"]
+url = "https://packages.typst.org/preview/phonokit-0.5.7.tar.gz"
+hash = "sha256-MqvwnTfejS/BYWJaI7uG9Wej/hO9VqLTSrHcTooyOj0="
+typstDeps = [
+    "cetz_0_4_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.6"]
+url = "https://packages.typst.org/preview/phonokit-0.5.6.tar.gz"
+hash = "sha256-HHkoYVeV0WDYUK7ouAHXeTvNi7J2l7DfQnowaOOMXho="
+typstDeps = [
+    "cetz_0_4_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.5"]
+url = "https://packages.typst.org/preview/phonokit-0.5.5.tar.gz"
+hash = "sha256-bQjgAQah2b2ro08dk9eOd9oYZKhzTBWl51vhmwS61as="
+typstDeps = [
+    "cetz_0_4_2",
+    "lilaq_0_6_0",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.5.4"]
 url = "https://packages.typst.org/preview/phonokit-0.5.4.tar.gz"
 hash = "sha256-ipAWdTe4nWzu3auXzXT6O4+QtmQ2V+fTFV3RZDED8z0="
@@ -27614,6 +28651,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[pixel-family."0.2.1"]
+url = "https://packages.typst.org/preview/pixel-family-0.2.1.tar.gz"
+hash = "sha256-Tr7b0u7ZcuUH5Qt+xPi9xo7jXnZLLL3ibQYeNXeM7bQ="
+typstDeps = []
+description = "Inline pixel art characters for Typst — drop them into text like emoji"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/pixel-family"
+
 [pixel-family."0.2.0"]
 url = "https://packages.typst.org/preview/pixel-family-0.2.0.tar.gz"
 hash = "sha256-hoVpbacTqtiYUyIs0gD5iIfza6hxny7Mh5W7TLTbz2I="
@@ -28273,6 +29320,22 @@ license = [
 ]
 homepage = "https://github.com/david-davies/typst-prooftree"
 
+[proteograph."0.2.2"]
+url = "https://packages.typst.org/preview/proteograph-0.2.2.tar.gz"
+hash = "sha256-J64mp+6p7wLsg5/E6at/kO7XqWXVbS7Xv50R0qb6n2c="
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
+homepage = "https://codeberg.org/olangella/proteograph"
+
 [proteograph."0.2.1"]
 url = "https://packages.typst.org/preview/proteograph-0.2.1.tar.gz"
 hash = "sha256-Z5k5NVH6k4ZAApF2Ir6IhgVRRltKEhB52omrovdFqqE="
@@ -28726,6 +29789,20 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/qooklet.git"
 
+[quati-abnt."0.0.2"]
+url = "https://packages.typst.org/preview/quati-abnt-0.0.2.tar.gz"
+hash = "sha256-1yccweNN/A+WEOnS9Il0pd5IlNahfrFwphuLHkWYEjU="
+typstDeps = [
+    "equate_0_3_2",
+    "glossarium_0_5_10",
+    "subpar_0_2_2",
+]
+description = "Documents according to the Associação Brasileira de Normas Técnicas (ABNT"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gabdumal/quati_abnt"
+
 [quest."0.2.0"]
 url = "https://packages.typst.org/preview/quest-0.2.0.tar.gz"
 hash = "sha256-TMJqLaCC6mwmRtySX2ca0otiD38K5QGAMyz+XQTa2TU="
@@ -28824,6 +29901,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-quick-maths"
 
+[quick-minutes."1.2.5"]
+url = "https://packages.typst.org/preview/quick-minutes-1.2.5.tar.gz"
+hash = "sha256-HCoFX4vJfyBw/JFisxxlptnDqHgLQiEeB6UjqxqQQvI="
+typstDeps = []
+description = "A typst template for the keeping of minutes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Lypsilonx/quick-minutes"
+
 [quick-minutes."1.2.4"]
 url = "https://packages.typst.org/preview/quick-minutes-1.2.4.tar.gz"
 hash = "sha256-KW6jq9N7KFY3rXXuhHgvuiqMXdwdiK/+ey9NUZ358Mg="
@@ -29106,6 +30193,18 @@ license = [
 ]
 homepage = "https://github.com/An-314/ratchet"
 
+[ratsch-bmim."0.2.0"]
+url = "https://packages.typst.org/preview/ratsch-bmim-0.2.0.tar.gz"
+hash = "sha256-aG9XVWA5pgf/bUz7Ujg0doWQriEravlzh38K4z6OcAA="
+typstDeps = [
+    "touying_0_7_1",
+]
+description = "Template for exams/labs/poster/lectures/reports/workbooks/exercises by IACE/BMIM at UMIT TIROL"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/umit-iace/typst-umit-tirol-bmim"
+
 [ready-acm-dtu-ux."0.1.0"]
 url = "https://packages.typst.org/preview/ready-acm-dtu-ux-0.1.0.tar.gz"
 hash = "sha256-iBPQniPBZ3CAbBU8z8atUeLkTWuMyeYh68Fz7L6InT4="
@@ -30009,6 +31108,16 @@ license = [
 ]
 homepage = "https://github.com/sudanchapagain/sano-presentation-template"
 
+[sanor."0.1.0"]
+url = "https://packages.typst.org/preview/sanor-0.1.0.tar.gz"
+hash = "sha256-YlQHwY84Cks/xV2bD/Bqn8uq3VZaKubqV/D1A+5uP9A="
+typstDeps = []
+description = "Fast, small, presentation animation utility"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/sanor"
+
 [scaffolder."0.2.1"]
 url = "https://packages.typst.org/preview/scaffolder-0.2.1.tar.gz"
 hash = "sha256-C1/wct+NAtulHWopZsztNcAUpX/0+opIknzehNLSKRs="
@@ -30402,6 +31511,18 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scorify."0.2.0"]
+url = "https://packages.typst.org/preview/scorify-0.2.0.tar.gz"
+hash = "sha256-FwdPe6a4s4ujOveN+j8B+LfG7z4t8q4XIAf28zF5C5g="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render professional sheet music directly in Typst documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/justinbornais/typst-sheet-music"
+
 [scorify."0.1.1"]
 url = "https://packages.typst.org/preview/scorify-0.1.1.tar.gz"
 hash = "sha256-9US9SJ29B1Hf2JHONuV9qhXajkRvV0O2cXxlNnQHomQ="
@@ -30414,6 +31535,26 @@ license = [
 ]
 homepage = "https://github.com/justinbornais/typst-sheet-music"
 
+[scoryst."0.1.1"]
+url = "https://packages.typst.org/preview/scoryst-0.1.1.tar.gz"
+hash = "sha256-ZVrgcpFE7Q0/p903r08EUCbi/SY6PIYnfThkyRbF4nU="
+typstDeps = []
+description = "🎼 Music engraving for Typst via Verovio — render ABC, MusicXML, MEI, Humdrum, Volpiano, and CMME notation"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/bernsteining/scoryst"
+
+[scoryst."0.1.0"]
+url = "https://packages.typst.org/preview/scoryst-0.1.0.tar.gz"
+hash = "sha256-cwm4VB8UEvTz3C6drXjj7HpmV1xaHCrsXhVQJyDE5Wo="
+typstDeps = []
+description = "🎼 Music engraving for Typst via Verovio — render ABC, MusicXML, MEI, Humdrum, Volpiano, and CMME notation"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/bernsteining/scoryst"
+
 [scribbling-hm."0.1.9"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.9.tar.gz"
 hash = "sha256-sp6RZGCZZ8i/qZJgLl/j+Q069yZPZ9UD60jfyJ75/cQ="
@@ -30597,6 +31738,16 @@ license = [
 ]
 homepage = "https://github.com/An-314/typst-templates"
 
+[scriptie."0.2.0"]
+url = "https://packages.typst.org/preview/scriptie-0.2.0.tar.gz"
+hash = "sha256-2rrcQsFIP9blfNMtBpQKrJS5BKhhaSyhXNf19W9p9Rs="
+typstDeps = []
+description = "A template for movie scripts"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/KauriP/scriptie"
+
 [scriptie."0.1.0"]
 url = "https://packages.typst.org/preview/scriptie-0.1.0.tar.gz"
 hash = "sha256-sEhEcrk54x8mZX6qp02MPrBDBs3+pawtKCAoNm+Gpws="
@@ -31066,6 +32217,16 @@ license = [
 ]
 homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
+[sheetstorm."0.5.1"]
+url = "https://packages.typst.org/preview/sheetstorm-0.5.1.tar.gz"
+hash = "sha256-3d1qePFO6T7eyg7AoFzx5epb7qFo8VS5J8+VqX1cXsI="
+typstDeps = []
+description = "A template for assignment sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rabuu/sheetstorm"
+
 [sheetstorm."0.5.0"]
 url = "https://packages.typst.org/preview/sheetstorm-0.5.0.tar.gz"
 hash = "sha256-EyZ/QsoLeie4iMe9ADajr7CdiZjWtgMODPUq3N6EmuM="
@@ -31258,6 +32419,16 @@ license = [
 ]
 homepage = "https://github.com/Myriad-Dreamin/shiroa"
 
+[shit-journal."0.1.0"]
+url = "https://packages.typst.org/preview/shit-journal-0.1.0.tar.gz"
+hash = "sha256-vKTVkwQe/79VwU3NbS8YD2ZM18TTA8EjmMp0DRMdkKE="
+typstDeps = []
+description = "Write your articles for the SHIT journal"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/QzxTaqtaq/shit-typst-template"
+
 [showman."0.1.2"]
 url = "https://packages.typst.org/preview/showman-0.1.2.tar.gz"
 hash = "sha256-3Ueq4axPi/YUoqI9yUUfiz7MXBQhxr1Vm+h6s7v0UoM="
@@ -31878,6 +33049,16 @@ license = [
 ]
 homepage = "https://github.com/zhao-leo/BUPT-Report-Typst"
 
+[simple-cvut-report."0.2.0"]
+url = "https://packages.typst.org/preview/simple-cvut-report-0.2.0.tar.gz"
+hash = "sha256-kmtCoNO2j8pEXAk1wNaCwZzyNlh/aQbqZLVaugw5zDo="
+typstDeps = []
+description = "A simple report template for ČVUT (CTU in Prague) students and their for term projects"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/firu11/cvut-report-template"
+
 [simple-handout."0.2.0"]
 url = "https://packages.typst.org/preview/simple-handout-0.2.0.tar.gz"
 hash = "sha256-+l3MCh76AsRrmA6SF+EgfZWxRMkrflmSRVaao7n1L9o="
@@ -33002,6 +34183,39 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-stack-pointer"
 
+[stagehand."0.1.0"]
+url = "https://packages.typst.org/preview/stagehand-0.1.0.tar.gz"
+hash = "sha256-gKT0JP+yAYFaBmt8b5wfAjQ0gyQB0NbCmXAcz3Yn+UQ="
+typstDeps = []
+description = "Easily create beautiful stageplays"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/aarquelle/stagehand"
+
+[starchy-junia."0.1.8"]
+url = "https://packages.typst.org/preview/starchy-junia-0.1.8.tar.gz"
+hash = "sha256-0ZJLmkdzn1KR63jChZmESVWHm+ldevEvW34731jkiKs="
+typstDeps = [
+    "cetz_0_5_0",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "drafting_0_2_2",
+    "echarm_0_3_1",
+    "fletcher_0_5_8",
+    "glossarium_0_5_10",
+    "hydra_0_6_2",
+    "lilaq_0_6_0",
+    "meander_0_4_2",
+    "timeliney_0_4_0",
+    "zap_0_5_0",
+]
+description = "Report template based on JUNIA engineering school's writing charter V2 (2024"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
 [starry-ulfg."0.2.0"]
 url = "https://packages.typst.org/preview/starry-ulfg-0.2.0.tar.gz"
 hash = "sha256-8526Y+PnNM2eRYEpkO/0w+TfxuZOgMUEoa4H4AATH+4="
@@ -33361,6 +34575,16 @@ license = [
 ]
 homepage = "https://github.com/bratorange/stundenzettel.typ"
 
+[stux-assignment."0.1.0"]
+url = "https://packages.typst.org/preview/stux-assignment-0.1.0.tar.gz"
+hash = "sha256-7qkb7vKlmuuey9x9kbYwJ7iCRNu3qjEUY4Lxpqi1Bq4="
+typstDeps = []
+description = "Themed assignment sheets with problem boxes and multi-author support"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/StuxnetH4X/stux-assignment"
+
 [stv-vub-huisstijl."0.1.1"]
 url = "https://packages.typst.org/preview/stv-vub-huisstijl-0.1.1.tar.gz"
 hash = "sha256-7D5VZAk+sdzSk98TmLmDPmNOMsN6t/r7AqaReoTIbPk="
@@ -34002,6 +35226,18 @@ license = [
 ]
 homepage = "https://github.com/sardorml/swe-cv"
 
+[swec-slides."0.1.0"]
+url = "https://packages.typst.org/preview/swec-slides-0.1.0.tar.gz"
+hash = "sha256-/OF/nW/zuyjSWpEyp7ZVYL4QW70sPDRhIB39R54HhP8="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "A typst template for SoftWare Engineering Camp (SWEC) presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Gronner/swec-slide-template"
+
 [sweet-graduate-resume."0.1.0"]
 url = "https://packages.typst.org/preview/sweet-graduate-resume-0.1.0.tar.gz"
 hash = "sha256-i13rCZCzw+/HLyV3nDRVSG0ZlYbY4HvxNuNrtms6BwY="
@@ -34042,6 +35278,30 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-symbolx"
 
+[synkit."0.0.2"]
+url = "https://packages.typst.org/preview/synkit-0.0.2.tar.gz"
+hash = "sha256-tmz3Xh8nTb0Ru/QKYoGzNVCdelk0OSl14VCT9D1JBNI="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "A toolkit to create syntactic representations in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
+[synkit."0.0.1"]
+url = "https://packages.typst.org/preview/synkit-0.0.1.tar.gz"
+hash = "sha256-QbzuYxK9Vj+xqMfJVX1LAoE0MrPd+EKPol/qH9Tmm8A="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create syntactic representations in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
 [syntree."0.2.1"]
 url = "https://packages.typst.org/preview/syntree-0.2.1.tar.gz"
 hash = "sha256-rKNxgn7PtqeDPBnDH3hD9HQrB85JeO9uiM5g0m2LDPs="
@@ -34739,6 +35999,18 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/best-of-typst"
 
+[tdtr."0.5.5"]
+url = "https://packages.typst.org/preview/tdtr-0.5.5.tar.gz"
+hash = "sha256-SM3QlgwakNDDa8jZhhqaKjlREgmTOqIT3ON/4geQ8fo="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [tdtr."0.5.4"]
 url = "https://packages.typst.org/preview/tdtr-0.5.4.tar.gz"
 hash = "sha256-Lh0oxPOAiYZfCmvpwjY2F3Qm0ogXW0lTPblN2WBNFSI="
@@ -34992,6 +36264,19 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/text-dirr"
 
+[tfgei."0.1.2"]
+url = "https://packages.typst.org/preview/tfgei-0.1.2.tar.gz"
+hash = "sha256-eW0AZ40L9IcQTsj6hSqNuSqukouI5Mb4FrjY8ctxPrQ="
+typstDeps = [
+    "physica_0_9_8",
+    "unify_0_7_1",
+]
+description = "Template for making final degree projects in the Computer Science degree at ESEI (University of Vigo"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Kioraga/TFGEI"
+
 [tfgei."0.1.1"]
 url = "https://packages.typst.org/preview/tfgei-0.1.1.tar.gz"
 hash = "sha256-Nk6JvmcFqpEMUGjyVOr6S6Pw4H0mT/YTWl3mpK+wG+s="
@@ -35317,6 +36602,19 @@ license = [
 ]
 homepage = "https://github.com/nleanba/typst-theoretic"
 
+[theorion."0.6.0"]
+url = "https://packages.typst.org/preview/theorion-0.6.0.tar.gz"
+hash = "sha256-lss2hve/k1X6OTZHLSMS+WiZVy4EIhl77hfeYFj9UwY="
+typstDeps = [
+    "octique_0_1_1",
+    "showybox_2_0_4",
+]
+description = "Out-of-the-box, customizable and multilingual theorem environment package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OrangeX4/typst-theorion"
+
 [theorion."0.5.0"]
 url = "https://packages.typst.org/preview/theorion-0.5.0.tar.gz"
 hash = "sha256-noK5xvxOL7KSAVUA6TPjdb+gOlxdys2Hac4UTKviLEM="
@@ -36399,6 +37697,36 @@ license = [
 ]
 homepage = "https://codeberg.org/a5s/toot"
 
+[touying."0.7.2"]
+url = "https://packages.typst.org/preview/touying-0.7.2.tar.gz"
+hash = "sha256-Msyfdep3OLVhM1IeTtIdLDRTDrY+KiM1zxFGuH9cbv0="
+typstDeps = [
+    "cetz_0_5_0",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "theorion_0_6_0",
+]
+description = "A powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
+[touying."0.7.1"]
+url = "https://packages.typst.org/preview/touying-0.7.1.tar.gz"
+hash = "sha256-rzJvQX4mOWzOemEnSYd8KVipD6owYErL8BIQaw4RToE="
+typstDeps = [
+    "cetz_0_4_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "theorion_0_5_0",
+]
+description = "A powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying."0.7.0"]
 url = "https://packages.typst.org/preview/touying-0.7.0.tar.gz"
 hash = "sha256-t4LnzU+reUaYCwMDS1iQdk3JhORomGRe9ByOxTHupHY="
@@ -36691,6 +38019,30 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-aqua."0.7.2"]
+url = "https://packages.typst.org/preview/touying-aqua-0.7.2.tar.gz"
+hash = "sha256-up7pTwMd3Dslp2vYAp9ks8orHG/v8i+xwl9QmIW6OWU="
+typstDeps = [
+    "touying_0_7_2",
+]
+description = "Aqua theme in Touying - a powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
+[touying-aqua."0.7.1"]
+url = "https://packages.typst.org/preview/touying-aqua-0.7.1.tar.gz"
+hash = "sha256-lkbOs64v/jIOT8yyr/H3cAY/aCS6m99mcGPK/9doq6M="
+typstDeps = [
+    "touying_0_7_1",
+]
+description = "Aqua theme in Touying - a powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying-aqua."0.7.0"]
 url = "https://packages.typst.org/preview/touying-aqua-0.7.0.tar.gz"
 hash = "sha256-fBF3H0ozQSmUKXQj8QXOiwVumWXia29cNNV0PURoaas="
@@ -37201,6 +38553,20 @@ license = [
 ]
 homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
 
+[touying-quick."0.4.2"]
+url = "https://packages.typst.org/preview/touying-quick-0.4.2.tar.gz"
+hash = "sha256-OJtyk4nIMIFZD5YR4g47FxJ5eq9VJudhDcfS+wQWkBI="
+typstDeps = [
+    "codly_1_3_0",
+    "theorion_0_6_0",
+    "touying_0_7_1",
+]
+description = "A quick-start template based on touying for academic reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/touying-quick.git"
+
 [touying-quick."0.4.1"]
 url = "https://packages.typst.org/preview/touying-quick-0.4.1.tar.gz"
 hash = "sha256-NcGth1yAhjdpyBaFZb89QQAdweCVPL2z7GCgMRGiSbE="
@@ -37811,6 +39177,30 @@ license = [
 ]
 homepage = "https://github.com/8LWXpg/typst-treet"
 
+[tressym-dnd."0.2.4"]
+url = "https://packages.typst.org/preview/tressym-dnd-0.2.4.tar.gz"
+hash = "sha256-XfjJyCADU1mj05EC6zgggVeeSOP7EDH4YX+z/mWek50="
+typstDeps = [
+    "one-liner_0_3_0",
+]
+description = "Render Character Sheets for DnD 5e, with auto-calculated stats. (Unofficial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/b3sser/typst-tressym"
+
+[tressym-dnd."0.2.3"]
+url = "https://packages.typst.org/preview/tressym-dnd-0.2.3.tar.gz"
+hash = "sha256-u3SDdez69FrDZtt96vEGCPfZ7ZIgBc7tbXxXtq8UX2c="
+typstDeps = [
+    "one-liner_0_3_0",
+]
+description = "Render Character Sheets for DnD 5e, with auto-calculated stats. (Unofficial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/b3sser/typst-tressym"
+
 [tricorder."0.1.0"]
 url = "https://packages.typst.org/preview/tricorder-0.1.0.tar.gz"
 hash = "sha256-1yVjrzof0APO5F+C3ManqTSJOVzHasnrVeeTHmmXgag="
@@ -37831,6 +39221,19 @@ license = [
 ]
 homepage = "https://github.com/mkorje/typst-trivial"
 
+[trompet."0.1.0"]
+url = "https://packages.typst.org/preview/trompet-0.1.0.tar.gz"
+hash = "sha256-+k8BaciQPep4Djb/vzCkGmrCSwVNMtbMZWEjhMPjtKs="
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
 [truthfy."0.6.0"]
 url = "https://packages.typst.org/preview/truthfy-0.6.0.tar.gz"
 hash = "sha256-pKDdJvrAIekPB+x6GWXrQDC6n20kqH5ayGriaIsHPUw="
@@ -38429,6 +39832,16 @@ license = [
 ]
 homepage = "https://github.com/sgomezsal/typ2anki"
 
+[typarium."0.1.0"]
+url = "https://packages.typst.org/preview/typarium-0.1.0.tar.gz"
+hash = "sha256-rRKWJF/Bat+iZd32vu8Gl523R4BwNpM+o8lTy4u17Yk="
+typstDeps = []
+description = "Build expressive font specimen cards with custom themes, custom renderers, and local font metadata extraction"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/typarium"
+
 [typcas."0.2.1"]
 url = "https://packages.typst.org/preview/typcas-0.2.1.tar.gz"
 hash = "sha256-LETXer/gauB+dgLWHeKMJcwsUcFrBaromCaVl6t/4gY="
@@ -38529,6 +39942,16 @@ license = [
 ]
 homepage = "https://github.com/tsnobip/typst-typographic-resume"
 
+[typographix-polytechnique-reports."0.2.1"]
+url = "https://packages.typst.org/preview/typographix-polytechnique-reports-0.2.1.tar.gz"
+hash = "sha256-ZG/Jcp/PJvnggPEbOmTYJv2H/LhzwvbHwRRldgZrQIM="
+typstDeps = []
+description = "A report template for Polytechnique students (from TypographiX"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/remigerme/typst-polytechnique"
+
 [typographix-polytechnique-reports."0.1.6"]
 url = "https://packages.typst.org/preview/typographix-polytechnique-reports-0.1.6.tar.gz"
 hash = "sha256-5CqgNPzNFxwfuEFT4HVc7uG/vN3r/S2mueo5pR8o9Ak="
@@ -38778,6 +40201,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-iso-7010"
 
+[typslides."1.3.3"]
+url = "https://packages.typst.org/preview/typslides-1.3.3.tar.gz"
+hash = "sha256-SQjEYkgh5HcmPkVbp04IWdTmM6VsiHhFTMN0wTp2S1g="
+typstDeps = []
+description = "Minimalistic Typst slides"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/manjavacas/typslides"
+
 [typslides."1.3.2"]
 url = "https://packages.typst.org/preview/typslides-1.3.2.tar.gz"
 hash = "sha256-fYS5iHfwuxhyPopdCcwTa/XNA62Ll1us0ga8nO1YpEY="
@@ -39140,6 +40573,16 @@ license = [
 ]
 homepage = "https://github.com/jorgenhost/ucph-nielsine-touying"
 
+[uepg-tcc-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/uepg-tcc-unofficial-0.1.0.tar.gz"
+hash = "sha256-HxXV10cdRPEU05qhfnYVyOV3aBY6j80KmUTk9PXYzRs="
+typstDeps = []
+description = "Unofficial ABNT-compliant monograph template for UEPG undergraduate theses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ekspy/uepg-tcc-unofficial"
+
 [ufpr-unofficial."2022.1.0"]
 url = "https://packages.typst.org/preview/ufpr-unofficial-2022.1.0.tar.gz"
 hash = "sha256-2KX4g+17pfzxEg9DJiQKnpmn+C8fzYvjvg4vv+UWbf0="
@@ -39230,6 +40673,17 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[unichar."0.4.0"]
+url = "https://packages.typst.org/preview/unichar-0.4.0.tar.gz"
+hash = "sha256-lxUhgjs+n64yqG15Ao2NXnTaBZ1IFeuJKLaBP4eSCIw="
+typstDeps = []
+description = "A partial port of the Unicode Character Database"
+license = [
+    "MIT",
+    "Unicode-3.0",
+]
+homepage = "https://github.com/MDLC01/unichar"
+
 [unichar."0.3.2"]
 url = "https://packages.typst.org/preview/unichar-0.3.2.tar.gz"
 hash = "sha256-YzL7rS0YtuMSMntb+akWpEqaLlP3zWZtKmnGyfhjaT4="
@@ -39285,6 +40739,30 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/unichar"
 
+[unidep."0.1.3"]
+url = "https://packages.typst.org/preview/unidep-0.1.3.tar.gz"
+hash = "sha256-5bKKv7Z+t+5GyzA/ZlT9jBKOQO/Z6H6VOpgENS7eNpo="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "Render beautiful, customizable Universal Dependencies (CoNLL-U) dependency trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/unidep"
+
+[unidep."0.1.2"]
+url = "https://packages.typst.org/preview/unidep-0.1.2.tar.gz"
+hash = "sha256-RH0z+cJ1RREPjVxIxj53YvOxyJFBo9Q3fuAHpDdJ3bs="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render beautiful, customizable Universal Dependencies (CoNLL-U) dependency trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/unidep"
+
 [unidep."0.1.1"]
 url = "https://packages.typst.org/preview/unidep-0.1.1.tar.gz"
 hash = "sha256-CiVBJNspKQ0JoQaiP6CmLKxT8uD1rAXXpykq1+LKkqA="
@@ -39519,6 +40997,26 @@ license = [
 ]
 homepage = "https://github.com/islatri/universal-jlu-thesis"
 
+[uniwarn."0.1.1"]
+url = "https://packages.typst.org/preview/uniwarn-0.1.1.tar.gz"
+hash = "sha256-sTGerNf9eBuuvl20yytfvQulfWiU5gtPZOB6GK0M0ho="
+typstDeps = []
+description = "A miniscule package for package authors to emit custom warnings"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fornings-typ/font-warnings"
+
+[uniwarn."0.1.0"]
+url = "https://packages.typst.org/preview/uniwarn-0.1.0.tar.gz"
+hash = "sha256-M6DTbwFxi3WaWBqaZYKLDCUkQcMFPKd6MYYU+air1V4="
+typstDeps = []
+description = "A miniscule package for package authors to emit custom warnings"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fornings-typ/font-warnings"
+
 [unofficial-cambridge-polylux-theme."0.0.1"]
 url = "https://packages.typst.org/preview/unofficial-cambridge-polylux-theme-0.0.1.tar.gz"
 hash = "sha256-A3AoCb4MmtXdk3+IzGuJ5bYqMbbQaPtLuZvUeuu9xr0="
@@ -39566,6 +41064,16 @@ license = [
 ]
 homepage = "https://github.com/bowentan/unofficial-cityuhk-thesis"
 
+[unofficial-eirb-report."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-eirb-report-0.1.0.tar.gz"
+hash = "sha256-OWXJnI5aupNPdgghp1udJvav66AUK8wvVE6NdgVep+c="
+typstDeps = []
+description = "An unofficial report template for Enseirb-Matmeca"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/floriandelage/report-eirb"
+
 [unofficial-fhict-document-template."1.2.1"]
 url = "https://packages.typst.org/preview/unofficial-fhict-document-template-1.2.1.tar.gz"
 hash = "sha256-DheR1h7nBjWV6AieSv4KBbgae8Qc7F9L4lrxwIeAyLE="
@@ -39810,6 +41318,16 @@ license = [
 ]
 homepage = "https://github.com/AnsgarLichter/unofficial-hka-thesis"
 
+[unofficial-icl-doc-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-icl-doc-thesis-0.1.0.tar.gz"
+hash = "sha256-x7pTlMJhcegPQWeSYGYIhYY6GUkgxFRKcm9N8m4YZmw="
+typstDeps = []
+description = "Unofficial Typst port of the Imperial College London Department of Computing Individual Project LaTeX template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bkmashiro/ic-individual-project-typst"
+
 [unofficial-kth-thesis-proposal."0.2.0"]
 url = "https://packages.typst.org/preview/unofficial-kth-thesis-proposal-0.2.0.tar.gz"
 hash = "sha256-vLgD9GuMEqlbXicFiXnognYOwEkOGq/iNJb+P35gSTk="
@@ -40499,6 +42017,16 @@ license = [
 ]
 homepage = "https://github.com/ertugruluyar-github/utype-neuies-reports"
 
+[uuidkit."0.1.0"]
+url = "https://packages.typst.org/preview/uuidkit-0.1.0.tar.gz"
+hash = "sha256-hsCX3HOSc5eThe80qhaAhb+oAILfRuI6kLYGmcC1Bck="
+typstDeps = []
+description = "UUID parsing and deterministic UUID generation for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/el-ev/uuidkit"
+
 [uwnibook-color."0.2.0"]
 url = "https://packages.typst.org/preview/uwnibook-color-0.2.0.tar.gz"
 hash = "sha256-6gp2NjsS7phGA0k3yY8WmH5/VF4Ejh1E5ZlaChs9lTo="
@@ -41675,6 +43203,16 @@ license = [
 ]
 homepage = "https://github.com/0warning0error/typst-yats"
 
+[yemianfengge."0.1.0"]
+url = "https://packages.typst.org/preview/yemianfengge-0.1.0.tar.gz"
+hash = "sha256-UwzwwaW0aoWdAX9NeiaieeBs1nfPn8dZoXMYAOeMwAY="
+typstDeps = []
+description = "Page style management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-pagestyle"
+
 [yi."0.1.0"]
 url = "https://packages.typst.org/preview/yi-0.1.0.tar.gz"
 hash = "sha256-aqMg2N5/v9EUnJPxnKmeop33n3F57r99ARWSwgADStk="
@@ -42046,6 +43584,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.3.1"]
+url = "https://packages.typst.org/preview/zen-zine-0.3.1.tar.gz"
+hash = "sha256-7z+JjOuwq80dsFub3XY9NiEL+WUZ1jKudoAEVPyFsp4="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tomeichlersmith/zen-zine"
+
 [zen-zine."0.3.0"]
 url = "https://packages.typst.org/preview/zen-zine-0.3.0.tar.gz"
 hash = "sha256-dfYg9l75BqJZ75KXQ7sy7pTmU0bwsLyCfsDdCFjfs0Y="
