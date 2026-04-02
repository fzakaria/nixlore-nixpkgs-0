From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-04-02
Date: Thu, 02 Apr 2026 10:14:00 +0000
Message-ID: <505974.patch.3ad5897d3b48@nixpkgs.nixlore.dev>
In-Reply-To: <505974@nixpkgs.nixlore.dev>
References: <505974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505974/commits/3ad5897d3b4869417808e0f9e56d88ee1649e61e
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match the Typst Universe as of 2026-04-02, at commit f7eda92135f69f35eb1de52fa6bcefe203c9326a.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages Data source: typst/packages@f7eda92.
- Nixpkgs Upstream reference: NixOS/nixpkgs@8d4ac3a
---
 .../typst/typst-packages-from-universe.toml   | 2105 ++++++++++++++++-
 1 file changed, 2004 insertions(+), 101 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index e3a74d54f99c..1245d925bc9a 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -8,6 +8,16 @@ license = [
 ]
 homepage = "https://github.com/soarowl/a2c-nums.git"
 
+[aa-draw."0.1.0"]
+url = "https://packages.typst.org/preview/aa-draw-0.1.0.tar.gz"
+hash = "sha256-1aF7HwZ5IayhIFgXveEidtPy7I9sa7gkDcMHvz+Oqxk="
+typstDeps = []
+description = "Convert ASCII art diagrams into SVG powered by aasvg-rs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/typst-aasvg"
+
 [abbr."0.3.0"]
 url = "https://packages.typst.org/preview/abbr-0.3.0.tar.gz"
 hash = "sha256-O8LntWQhCu6yWAJu9Gp/rz3Q/e6cOqesmYkICut/G38="
@@ -242,6 +252,22 @@ license = [
 ]
 homepage = "https://github.com/eltos/accelerated-jacow/"
 
+[accelerated-jacow."0.1.3"]
+url = "https://packages.typst.org/preview/accelerated-jacow-0.1.3.tar.gz"
+hash = "sha256-rdamQ3duwAyaQNJqdZ7QdOJ22fTs5l0aSVu5Ykv78bQ="
+typstDeps = [
+    "glossy_0_7_0",
+    "lilaq_0_1_0",
+    "physica_0_9_5",
+    "unify_0_7_1",
+]
+description = "Paper template for conference proceedings in accelerator physics"
+license = [
+    "GPL-3.0-only",
+    "MIT-0",
+]
+homepage = "https://github.com/eltos/accelerated-jacow/"
+
 [accelerated-jacow."0.1.2"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.1.2.tar.gz"
 hash = "sha256-juQdPIDbJ6goVgn4HqgHp8gw+Ztx6QBjTo24jh6P3iw="
@@ -691,6 +717,18 @@ license = [
 ]
 homepage = "https://github.com/SimonBure/akatable"
 
+[alchemist."0.1.9"]
+url = "https://packages.typst.org/preview/alchemist-0.1.9.tar.gz"
+hash = "sha256-bWNGcV9An7t5OhjbXENg8BjtZOPPVayQngokIz7qKkk="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package to render skeletal formulas using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/alchemist"
+
 [alchemist."0.1.8"]
 url = "https://packages.typst.org/preview/alchemist-0.1.8.tar.gz"
 hash = "sha256-GGOJ9TxctfYABiDU9NwMNDUjEzPoheuVnggfzIvhk6E="
@@ -890,16 +928,6 @@ license = [
 ]
 homepage = "https://github.com/platformer/typst-algorithms"
 
-[algo."0.3.4"]
-url = "https://packages.typst.org/preview/algo-0.3.4.tar.gz"
-hash = "sha256-FAUfCdgE7wORCS+V7IvsUfsIzvhJxqqed4SrIyLK0uY="
-typstDeps = []
-description = "Beautifully typeset algorithms"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/platformer/typst-algorithms"
-
 [algo."0.3.3"]
 url = "https://packages.typst.org/preview/algo-0.3.3.tar.gz"
 hash = "sha256-3VUCgUg/a9iMQn+Qf8lUYgAQzeTr1kUka419hoGk4sQ="
@@ -1620,6 +1648,18 @@ license = [
 ]
 homepage = "https://github.com/pearcebasmanm/arborly"
 
+[arch-plotter."0.1.0"]
+url = "https://packages.typst.org/preview/arch-plotter-0.1.0.tar.gz"
+hash = "sha256-JjitUWARsttvyDTrgtyNB0EDND4R9U7O9GA0WWUMlk8="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A parametric 2D CAD and land surveying engine for architectural drafting, built on CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/amitsinghg1/arch-plotter"
+
 [arkheion."0.1.1"]
 url = "https://packages.typst.org/preview/arkheion-0.1.1.tar.gz"
 hash = "sha256-lPz7n7UtbC18rG6UJfXrt925IFrZg+KbcMcVEsxIGng="
@@ -1966,6 +2006,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/auto-jrubby"
 
+[auto-mando."0.2.1"]
+url = "https://packages.typst.org/preview/auto-mando-0.2.1.tar.gz"
+hash = "sha256-uh/fEKsB4KTpW3IypzRWUp6B2AHZ7fMmLFSFegvUGt4="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic conversion to Mandarin romanizations from Chinese characters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VincentTam/auto-mando"
+
 [auto-pinyin."0.1.0"]
 url = "https://packages.typst.org/preview/auto-pinyin-0.1.0.tar.gz"
 hash = "sha256-MlHWOyKkyMfz0PyBA2gI8VoJe9VlHOb6MOE2bBexyNU="
@@ -2144,6 +2196,16 @@ license = [
 ]
 homepage = "https://github.com/isaacew/aiaa-typst"
 
+[bamdone-ieeeconf."0.1.3"]
+url = "https://packages.typst.org/preview/bamdone-ieeeconf-0.1.3.tar.gz"
+hash = "sha256-RVRTfYWfqCrazmYTFkxGJyZX4FalIJkAUvXOWY6Xbzg="
+typstDeps = []
+description = "An IEEE-style paper template to publish at conferences and journals for Electrical Engineering, Computer Science, and Computer Engineering"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/typst/templates"
+
 [bamdone-ieeeconf."0.1.2"]
 url = "https://packages.typst.org/preview/bamdone-ieeeconf-0.1.2.tar.gz"
 hash = "sha256-BZ0gE3WRPRm10WtWQJGj1/I/sajC7NBF/kbZ/1WZ4X0="
@@ -2417,6 +2479,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-based"
 
+[basic-academic-letter."0.2.0"]
+url = "https://packages.typst.org/preview/basic-academic-letter-0.2.0.tar.gz"
+hash = "sha256-WxChp5dF4sal0MsHS2tVSigMA5mayTq66hzVsDUq6F0="
+typstDeps = []
+description = "A clean template for academic letter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/whliao5am/basic-letter-typst-template"
+
 [basic-academic-letter."0.1.0"]
 url = "https://packages.typst.org/preview/basic-academic-letter-0.1.0.tar.gz"
 hash = "sha256-y3EcT1RwsfCHaNGCTgALFToQwphr9rtnnAvEJvfOfv0="
@@ -2627,6 +2699,16 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[basic-resume."0.2.0"]
+url = "https://packages.typst.org/preview/basic-resume-0.2.0.tar.gz"
+hash = "sha256-Wc8SSm0D4qf4s/UxSNYczdG8pyrVAmRyviYUXlakeug="
+typstDeps = []
+description = "A simple, standard resume, designed to work well with ATS"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/stuxf/basic-typst-resume-template"
+
 [basic-resume."0.1.4"]
 url = "https://packages.typst.org/preview/basic-resume-0.1.4.tar.gz"
 hash = "sha256-AgKKQ9hmyQGbTC6HyE8y5A0O4QFezibOLRgpXxQHbfY="
@@ -2777,6 +2859,20 @@ license = [
 ]
 homepage = "https://github.com/lucas-bublitz/bellbird-udesc-paper"
 
+[benplate."0.1.0"]
+url = "https://packages.typst.org/preview/benplate-0.1.0.tar.gz"
+hash = "sha256-pyztfq9ZBQ93wpHX0r+qyFqTZIxts/w98uqBC51SQQY="
+typstDeps = [
+    "drafting_0_2_2",
+    "hydra_0_6_2",
+    "outrageous_0_4_1",
+]
+description = "A flexible template for final theses, term papers and similar documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Nasenbaer39/benplate"
+
 [biceps."0.0.1"]
 url = "https://packages.typst.org/preview/biceps-0.0.1.tar.gz"
 hash = "sha256-w72oSOKuw72q7hK5mF78nwRsWVnI/mAXQvFWtdp89KM="
@@ -2910,6 +3006,17 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[blindex."0.4.0"]
+url = "https://packages.typst.org/preview/blindex-0.4.0.tar.gz"
+hash = "sha256-884oWTTbvmEm2asiBDjrJ1bAo98pzRoeZ0jtv6cHfew="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Index-making of Biblical literature citations in Typst"
+license = [
+    "MIT",
+]
+
 [blindex."0.3.0"]
 url = "https://packages.typst.org/preview/blindex-0.3.0.tar.gz"
 hash = "sha256-DfexI5bLYVUR+ICViqYMU9UEae/hyKu8L9BCt1CurlI="
@@ -3000,6 +3107,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[blockst."0.1.0"]
+url = "https://packages.typst.org/preview/blockst-0.1.0.tar.gz"
+hash = "sha256-32T2QAleiOZZ1tFREdvsv3wos8oP01GpM8P0KJuXFV0="
+typstDeps = []
+description = "Render Scratch-style blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
 [board-n-pieces."0.9.0"]
 url = "https://packages.typst.org/preview/board-n-pieces-0.9.0.tar.gz"
 hash = "sha256-al0YD3QVzCTSLoDpNPKeRNhNIMzkKigDtenEuMKZVwQ="
@@ -3197,6 +3314,24 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."2.0.0"]
+url = "https://packages.typst.org/preview/bookly-2.0.0.tar.gz"
+hash = "sha256-mGyCIuTYZLXm1xdnPu2pYM/Gbn6T0FQLoTF5oghV6ho="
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
 [bookly."1.2.0"]
 url = "https://packages.typst.org/preview/bookly-1.2.0.tar.gz"
 hash = "sha256-c4xJDd3UcHhllkQLxGB4Lo0sgE5InfdVS35+ralGZOU="
@@ -3429,6 +3564,42 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
+[brilliant-cv."3.3.0"]
+url = "https://packages.typst.org/preview/brilliant-cv-3.3.0.tar.gz"
+hash = "sha256-L1Y8wjiZah/KMUsVVKikf2rMtw3Q4OsacL4tepdwuMo="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
+[brilliant-cv."3.2.0"]
+url = "https://packages.typst.org/preview/brilliant-cv-3.2.0.tar.gz"
+hash = "sha256-azTOppOC06iQNu97EaSKX5YyEHxhHijreyJEFaRrGmk="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
+[brilliant-cv."3.1.2"]
+url = "https://packages.typst.org/preview/brilliant-cv-3.1.2.tar.gz"
+hash = "sha256-/EHDJJv0VnBISKE5WGklGh/UbpN4aodDVT6zG7pT6ec="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
 [brilliant-cv."3.1.1"]
 url = "https://packages.typst.org/preview/brilliant-cv-3.1.1.tar.gz"
 hash = "sha256-g+TrJAUxdMV6zola36MNWBweZRqzPlvc+BlwZ8bsEmg="
@@ -3845,6 +4016,20 @@ license = [
 ]
 homepage = "https://github.com/rice8y/caletz"
 
+[callisto."0.2.5"]
+url = "https://packages.typst.org/preview/callisto-0.2.5.tar.gz"
+hash = "sha256-xM9AJa+Lk7lUlrHC/VSJCBMSK+LlMKJc+bAPAsAf+tU="
+typstDeps = [
+    "based_0_2_0",
+    "cmarker_0_1_6",
+    "mitex_0_2_6",
+]
+description = "Import Jupyter notebooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/knuesel/callisto"
+
 [callisto."0.2.4"]
 url = "https://packages.typst.org/preview/callisto-0.2.4.tar.gz"
 hash = "sha256-tXrlQemxWFQlIdr6Hv4wn74gZz+kkohFhafosxGfi0c="
@@ -4600,6 +4785,16 @@ license = [
 ]
 homepage = "https://github.com/csimide/SEU-Typst-Template"
 
+[chef-cookbook."0.2.0"]
+url = "https://packages.typst.org/preview/chef-cookbook-0.2.0.tar.gz"
+hash = "sha256-J1Ml51ay/V1GYAperDxeSP/5cqXYIkYXAo7fm9o8WIY="
+typstDeps = []
+description = "Create simple recipe collections and cookbooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Paulmue0/cookbook"
+
 [chef-cookbook."0.1.0"]
 url = "https://packages.typst.org/preview/chef-cookbook-0.1.0.tar.gz"
 hash = "sha256-nhxWDJZWq3FmrKXaR2KJhHhtZzK7Zy8+pXz5d5n15wQ="
@@ -4903,6 +5098,18 @@ license = [
 ]
 homepage = "https://github.com/ljgago/typst-chords"
 
+[chordx."0.1.0"]
+url = "https://packages.typst.org/preview/chordx-0.1.0.tar.gz"
+hash = "sha256-no3xDZiroQghV591FPQnRrCFYa5h9EG803xmVdqB/nQ="
+typstDeps = [
+    "cetz_0_0_1",
+]
+description = "A library to write song lyrics with chord diagrams in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ljgago/typst-chords"
+
 [chribel."1.2.0"]
 url = "https://packages.typst.org/preview/chribel-1.2.0.tar.gz"
 hash = "sha256-9emfIIdaNtqo3qRjI1xarnOnAjPUXSZ+s76dQ7zEcXg="
@@ -5157,6 +5364,16 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[citesugar."0.1.0"]
+url = "https://packages.typst.org/preview/citesugar-0.1.0.tar.gz"
+hash = "sha256-a3uTsFw1Gd6S8u4wpgHhmnXErEjooJvrUeuAMOIThqU="
+typstDeps = []
+description = "More ways to cite, and with shorter syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-citesugar"
+
 [citrus."0.2.0"]
 url = "https://packages.typst.org/preview/citrus-0.2.0.tar.gz"
 hash = "sha256-jzBMbowfUkrjBySGw9MmZpUGASq6tqvvB5q8aXd0kQQ="
@@ -5203,6 +5420,18 @@ license = [
 ]
 homepage = "https://github.com/ryuryu-ymj/cjk-spacer"
 
+[cjk-unbreak."0.2.3"]
+url = "https://packages.typst.org/preview/cjk-unbreak-0.2.3.tar.gz"
+hash = "sha256-0CDURUlI8cZhPFreLqYJ54Aobn2gpCiGGvzZKhd1uPE="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Remove spaces caused by line breaks around CJK"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/KZNS/cjk-unbreak"
+
 [cjk-unbreak."0.2.2"]
 url = "https://packages.typst.org/preview/cjk-unbreak-0.2.2.tar.gz"
 hash = "sha256-jL1o/hO1VWhbAsj6u3PcHmXooshYWRCy7w33HMqHjn4="
@@ -5263,6 +5492,16 @@ license = [
 ]
 homepage = "https://github.com/KZNS/cjk-unbreak"
 
+[cjk-unshrink."0.1.0"]
+url = "https://packages.typst.org/preview/cjk-unshrink-0.1.0.tar.gz"
+hash = "sha256-zpP+bYsnnA6CrL/R5Jn4px/fk+lDLr6Gh0chh1O0zlg="
+typstDeps = []
+description = "Unshrink full-width punctuation marks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-cjk-unshrink"
+
 [classic-aau-report."0.3.1"]
 url = "https://packages.typst.org/preview/classic-aau-report-0.3.1.tar.gz"
 hash = "sha256-kDy0Z0f2ifKOdKa/PaPP608qXzmw1E6NTL40dIUY0iQ="
@@ -6252,6 +6491,19 @@ license = [
 ]
 homepage = "https://github.com/AbdullahHendy/clickworthy-resume"
 
+[cloudy."0.2.0"]
+url = "https://packages.typst.org/preview/cloudy-0.2.0.tar.gz"
+hash = "sha256-t0YTvS8cY04mSs4Nmy+aHNj9RAKOvwixUi7t6GiSck0="
+typstDeps = [
+    "suiji_0_4_0",
+    "testyfy_0_2_0",
+]
+description = "Create clouds of words"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.com/hartang/typst/cloudy"
+
 [cloudy."0.1.1"]
 url = "https://packages.typst.org/preview/cloudy-0.1.1.tar.gz"
 hash = "sha256-5Y78gTdnKnxjTD1uy0FnLUXjnv3p6BcL8+9H+Zhv2XI="
@@ -6356,6 +6608,32 @@ license = [
 ]
 homepage = "https://github.com/SabrinaJewson/cmarker.typ"
 
+[cntopo."0.1.0"]
+url = "https://packages.typst.org/preview/cntopo-0.1.0.tar.gz"
+hash = "sha256-uWcGgdqYvpcysB36b8cICC804cTDD6ZeODdwOYy9giY="
+typstDeps = [
+    "cetz_0_3_4",
+    "fletcher_0_5_8",
+    "tidy_0_4_3",
+]
+description = "Computer network topology icons for cetz or fletcher"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/omega-800/cntopo-typ.git"
+
+[cob-unofficial."0.1.2"]
+url = "https://packages.typst.org/preview/cob-unofficial-0.1.2.tar.gz"
+hash = "sha256-P2VZnAH1K7FhKlkFDyhvuT0M3zGbfSfcj1Fci3vBoA4="
+typstDeps = [
+    "hallon_0_1_3",
+]
+description = "Unofficial CoB (The Company of Biologists) template for Typst"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/mewmew/cob-unofficial"
+
 [cob-unofficial."0.1.1"]
 url = "https://packages.typst.org/preview/cob-unofficial-0.1.1.tar.gz"
 hash = "sha256-nsh2cpLyoXF9cHbTmSi9kPp2eQTG6i8HAOtEduXqToA="
@@ -6533,6 +6811,18 @@ license = [
     "MIT",
 ]
 
+[codez."0.1.0"]
+url = "https://packages.typst.org/preview/codez-0.1.0.tar.gz"
+hash = "sha256-1raRpnCNNg9Pre5AV/NRINsySG8JfcmNvgSzcdCZslc="
+typstDeps = [
+    "cetz_0_3_4",
+]
+description = "Annotate code blocks with marks and geometric overlays"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Bynaryman/codez"
+
 [codly."1.3.0"]
 url = "https://packages.typst.org/preview/codly-1.3.0.tar.gz"
 hash = "sha256-rbwurMz3kfF4+MJmpyjLHeW88RPclvqnGRfiTJVm5us="
@@ -6903,6 +7193,15 @@ license = [
 ]
 homepage = "https://github.com/micheledusi/Combo"
 
+[community-gzqy-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/community-gzqy-thesis-0.1.0.tar.gz"
+hash = "sha256-RvlRNRd8pwtP1R5TcZ2Y8Dh0xy1j12h9QABNLmUxynE="
+typstDeps = []
+description = "社区维护的贵州轻工职业技术学院毕业设计（论文）模板 | Community-maintained graduation project (thesis) template for Guizhou Light Industry Technical College"
+license = [
+    "MIT",
+]
+
 [community-ostfalia-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/community-ostfalia-thesis-0.1.0.tar.gz"
 hash = "sha256-em8AmALMOvMv3x/XdyTTWOjWAGpwOjlfTbE9ZuQTi1c="
@@ -7246,6 +7545,18 @@ license = [
 ]
 homepage = "https://github.com/sahasatvik/typst-theorems"
 
+[ctheorems."0.1.0"]
+url = "https://packages.typst.org/preview/ctheorems-0.1.0.tar.gz"
+hash = "sha256-H8s5x8SHKT83w0W7fVDiajg4CY7h4AiVgZdqm6FwEFQ="
+typstDeps = [
+    "ctheorems_1_0_0",
+]
+description = "Theorem library based on (and compatible) with the classic typst-theorem module"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DVDTSB/ctheorems"
+
 [ctxjs."0.3.2"]
 url = "https://packages.typst.org/preview/ctxjs-0.3.2.tar.gz"
 hash = "sha256-vkyxCsaEGn8Myhfzk4YGqZxQ9JbBbXxb1S2WaElIW/E="
@@ -7761,19 +8072,6 @@ license = [
 ]
 homepage = "https://github.com/ErrorTeaPot/Cyberschool_template"
 
-[cyberschool-errorteaplate."0.1.4"]
-url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.4.tar.gz"
-hash = "sha256-BHJNjdvj53BHDhvqjkSRk0bLBUzlbYazd+ZXzgj0FSo="
-typstDeps = [
-    "codly_1_3_0",
-    "codly-languages_0_1_8",
-]
-description = "This is a template originaly made for the Cyberschool of Rennes, a Cybersecurity school"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/ErrorTeaPot/Cyberschool_template"
-
 [cyberschool-errorteaplate."0.1.3"]
 url = "https://packages.typst.org/preview/cyberschool-errorteaplate-0.1.3.tar.gz"
 hash = "sha256-k/zpxcsIv47M6YPy5eNl2YVh/RicIVJH595xbzSicqY="
@@ -7797,6 +8095,18 @@ license = [
 ]
 homepage = "https://github.com/Achraf-saadali/ENSAJ-REPORT"
 
+[czbloch."0.1.0"]
+url = "https://packages.typst.org/preview/czbloch-0.1.0.tar.gz"
+hash = "sha256-QmGeOWC43+BSnTQ1af5beWNNAOE9YJ4JD/X580dmq9I="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw Bloch spheres with ease"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Peng-Rao/czbloch"
+
 [dashing-dept-news."0.1.1"]
 url = "https://packages.typst.org/preview/dashing-dept-news-0.1.1.tar.gz"
 hash = "sha256-lV1llDhUz5VkUppRdrVqWHKxjcaX4BP0dtGKCDQ5hfQ="
@@ -7887,6 +8197,23 @@ license = [
 ]
 homepage = "https://github.com/Otto-AA/dashy-todo"
 
+[dati-basati."0.1.0"]
+url = "https://packages.typst.org/preview/dati-basati-0.1.0.tar.gz"
+hash = "sha256-Zkhz3Q9/t234Sknc6czzI26euRPv0a4NWSTmnkJZBxQ="
+typstDeps = [
+    "catppuccin_1_0_1",
+    "catppuccin_1_1_0",
+    "cetz_0_4_2",
+    "gentle-clues_1_3_1",
+    "tidy_0_4_3",
+    "zebraw_0_6_1",
+]
+description = "Draw Entity-Relations diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://www.github.com/victuarvi/dati-basati"
+
 [datify."1.0.1"]
 url = "https://packages.typst.org/preview/datify-1.0.1.tar.gz"
 hash = "sha256-zu/vnvYJe0SgtdjLiY6kTWl12bkyu2oqBRoxHDCLLIM="
@@ -8714,6 +9041,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/dining-table"
 
+[discount."0.1.0"]
+url = "https://packages.typst.org/preview/discount-0.1.0.tar.gz"
+hash = "sha256-ndq9d6V5fyaugVkfEwD8VI/v5VfDQ8rZhTs9q3HaxiA="
+typstDeps = []
+description = "Create hasssle-free subcounters of heading"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://codeberg.org/fgolke/typst-discount"
+
 [diverential."0.3.0"]
 url = "https://packages.typst.org/preview/diverential-0.3.0.tar.gz"
 hash = "sha256-Z/AT1EQLvok2R1oevMeIbM6iUPXNqe28aPYxIOJVjvc="
@@ -8931,6 +9268,16 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/dvdtyp"
 
+[easy-paper."0.2.1"]
+url = "https://packages.typst.org/preview/easy-paper-0.2.1.tar.gz"
+hash = "sha256-NOcoWFFT5Qk6hEY5ttw5RCh7v9lXz7va4xxVLlIgmDA="
+typstDeps = []
+description = "A ready-to-use Typst template for Chinese papers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dawnfz-Lenfeng/easy-paper"
+
 [easy-paper."0.2.0"]
 url = "https://packages.typst.org/preview/easy-paper-0.2.0.tar.gz"
 hash = "sha256-uAeLL2iiRZxrxVeG3nody+pqmC72Fh5uztUeFctji+M="
@@ -8964,6 +9311,19 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[easy-wi-hwr."0.1.0"]
+url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.0.tar.gz"
+hash = "sha256-FFtF1KQEU67+h2+PILzZOQ/cZ5djeTAMZzDoUBzs3Vw="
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
 [easytable."0.1.0"]
 url = "https://packages.typst.org/preview/easytable-0.1.0.tar.gz"
 hash = "sha256-W3FRYrjZ0u0Rdr8hYrwksuGwPjzF4ukX/EodJz0mSNE="
@@ -9060,6 +9420,16 @@ license = [
 ]
 homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
 
+[econ-working-paper."0.3.1"]
+url = "https://packages.typst.org/preview/econ-working-paper-0.3.1.tar.gz"
+hash = "sha256-JcnAjmH5taUtzrK6gfzuKlmkUcOhxAEVvqjpDBTjhQs="
+typstDeps = []
+description = "Working-paper template for SSRN and social science manuscripts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/statzhero/econ-working-paper"
+
 [edgeframe."0.3.0"]
 url = "https://packages.typst.org/preview/edgeframe-0.3.0.tar.gz"
 hash = "sha256-QjjnDg4mllJ8YDbp994MqAdjkwT4cg4tujexaTX+iKI="
@@ -9192,6 +9562,18 @@ license = [
     "MIT",
 ]
 
+[eggs."0.6.0"]
+url = "https://packages.typst.org/preview/eggs-0.6.0.tar.gz"
+hash = "sha256-R3+PHTaGSVm4kNWrtMW1lkheTKlvHkMA9sxBuHaqhDw="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.5.1"]
 url = "https://packages.typst.org/preview/eggs-0.5.1.tar.gz"
 hash = "sha256-arkir6WmkDtRVrCjITwjZZV8H9lom4xdBok6pG8ynkU="
@@ -9421,6 +9803,32 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/elembic"
 
+[elsearticle."2.0.3"]
+url = "https://packages.typst.org/preview/elsearticle-2.0.3.tar.gz"
+hash = "sha256-67KLevLgwjjRMaZWSyBQktuSYRY9d0LVsCfdTKAf/tA="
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
+[elsearticle."2.0.2"]
+url = "https://packages.typst.org/preview/elsearticle-2.0.2.tar.gz"
+hash = "sha256-a+9Emm8OpG2ZGsUzIOLWNb0DyKkxKm1wxEPkindKBbk="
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
 [elsearticle."2.0.1"]
 url = "https://packages.typst.org/preview/elsearticle-2.0.1.tar.gz"
 hash = "sha256-AFoRZgJy9SQdoOV6jqm48M2kb5TIE/o7A0b7KI+Kd2A="
@@ -9895,6 +10303,68 @@ license = [
 ]
 homepage = "git@github.com:Thumuss/brainfuck.git"
 
+[ethz-iis-assignment."1.0.0"]
+url = "https://packages.typst.org/preview/ethz-iis-assignment-1.0.0.tar.gz"
+hash = "sha256-1igZuf92d5mG/JNbHrrvR7YhVYi8HQ0dNfHabfLC4ZI="
+typstDeps = [
+    "cetz_0_4_2",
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
+[ethz-iis-dissertation."1.0.0"]
+url = "https://packages.typst.org/preview/ethz-iis-dissertation-1.0.0.tar.gz"
+hash = "sha256-6Tbdh2ExFFc3J+FpfDOqThhQnNwmy4bQa3l6aF21lPU="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_4_2",
+    "ethz-iis-thesis_1_0_0",
+    "gentle-clues_1_3_1",
+]
+description = "ETH Zurich IIS PhD dissertation template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
+[ethz-iis-research-plan."1.0.0"]
+url = "https://packages.typst.org/preview/ethz-iis-research-plan-1.0.0.tar.gz"
+hash = "sha256-yXSad6eNFHoXEbxa0531bmA0M5Xq+fIj84Io5+c1QDQ="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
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
+[ethz-iis-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/ethz-iis-thesis-1.0.0.tar.gz"
+hash = "sha256-qbEtjNkWHNH8kCufq5L3nPSXJGYm8UtBcTkGxLzHHgc="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cetz_0_4_2",
+    "finite_0_5_1",
+    "gentle-clues_1_3_1",
+]
+description = "ETH Zurich IIS thesis/semester project report template"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/pulp-platform/iis-typst"
+
 [etykett."0.1.1"]
 url = "https://packages.typst.org/preview/etykett-0.1.1.tar.gz"
 hash = "sha256-tqTIN+FiC5JgIhoNq8ZkWouWn9/UVJewk0WUcYCgPQk="
@@ -9919,16 +10389,6 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-etykett"
 
-[examify."0.1.1"]
-url = "https://packages.typst.org/preview/examify-0.1.1.tar.gz"
-hash = "sha256-1dgSCLdqpxvX9/eVDAG83hkwlMpJfyrWEk2SqNFHjYQ="
-typstDeps = []
-description = "A simple typst template to create question papers for exams"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/tarunjana/examify"
-
 [examify."0.1.0"]
 url = "https://packages.typst.org/preview/examify-0.1.0.tar.gz"
 hash = "sha256-RpvIZMnN1Nq0dnyHwf79aAs/4BNZsJFYkgTjRWVJOok="
@@ -10187,6 +10647,16 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
+[ezexam."0.3.0"]
+url = "https://packages.typst.org/preview/ezexam-0.3.0.tar.gz"
+hash = "sha256-2AMPyJGWf8JUG7PsZ5/xFPUJpMg3LDwuMMIQp+FFeps="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [ezexam."0.2.9"]
 url = "https://packages.typst.org/preview/ezexam-0.2.9.tar.gz"
 hash = "sha256-xFbNwqGrhB1L/xKZwkNFhNN8eOmgB3IaomT8bUqN+fc="
@@ -10407,6 +10877,17 @@ license = [
 ]
 homepage = "https://github.com/han190/fancy-affil"
 
+[fancy-cookbook."1.0.0"]
+url = "https://packages.typst.org/preview/fancy-cookbook-1.0.0.tar.gz"
+hash = "sha256-x4+P/zivHaVgvol7BQGjIxK0hfjTPFIcMv7OV6ZGla4="
+typstDeps = [
+    "ez-today_2_1_0",
+]
+description = "Create simple recipe collections and cookbooks in color and your language"
+license = [
+    "MIT",
+]
+
 [fancy-tiling."1.0.0"]
 url = "https://packages.typst.org/preview/fancy-tiling-1.0.0.tar.gz"
 hash = "sha256-XGz4FP1E8OXq+RI8BaW+9gGAjWpF0Ddpx4AUA9YS29g="
@@ -11157,6 +11638,23 @@ license = [
 ]
 homepage = "https://github.com/Jollywatt/typst-fletcher"
 
+[flow."0.4.0"]
+url = "https://packages.typst.org/preview/flow-0.4.0.tar.gz"
+hash = "sha256-jVTngjp0l7q9mFzCs8IkegDPa8Z607XnFLcBOv1z9jU="
+typstDeps = [
+    "cetz-plot_0_1_3",
+    "oxifmt_1_0_0",
+    "roumnd_0_1_0",
+    "touying_0_6_3",
+    "whalogen_0_3_0",
+]
+description = "Consistent set of templates and utils to grow with"
+license = [
+    "EUPL-1.2",
+    "MIT-0",
+]
+homepage = "https://codeberg.org/MultisampledNight/flow"
+
 [flow."0.3.2"]
 url = "https://packages.typst.org/preview/flow-0.3.2.tar.gz"
 hash = "sha256-MXoV4FUiXltFY6DXxxLHCwoTs9u8DExruOJzXT20nyE="
@@ -12118,6 +12616,19 @@ license = [
 ]
 homepage = "https://gitlab.com/john_t/typst-gantty"
 
+[gb7714-bilingual."0.2.3"]
+url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.3.tar.gz"
+hash = "sha256-+HPOcAEXIb+kB7f3cBGy0nSdz7gN5y4W9mxawZRKkkU="
+typstDeps = [
+    "auto-pinyin_0_1_0",
+    "citegeist_0_2_2",
+]
+description = "GB/T 7714-2015/2025 bilingual bibliography for Typst with automatic Chinese/English term switching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/gb7714-bilingual"
+
 [gb7714-bilingual."0.2.2"]
 url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.2.tar.gz"
 hash = "sha256-4i534I/xgZrEwcj+9Npu0ViHHtnu2Lsm12FlUikJl8g="
@@ -12207,6 +12718,18 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.7.0"]
+url = "https://packages.typst.org/preview/genotypst-0.7.0.tar.gz"
+hash = "sha256-JqcxZc4ylxpZeRmL5UkuIInmnIQlH7MCV5j1LetQWKg="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.6.0"]
 url = "https://packages.typst.org/preview/genotypst-0.6.0.tar.gz"
 hash = "sha256-1DDDz6ChsHYX7XQw0U7g55aYo1w4AO2VaYKPT5NFRoE="
@@ -12945,6 +13468,16 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[golixp-resume-zh-cn."0.1.1"]
+url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.1.tar.gz"
+hash = "sha256-IX4TmqdBHfURbR+3l9o1D7ScZ8NeV9LFpLmgESbErnc="
+typstDeps = []
+description = "面向简体中文的模块化 Typst 简历模板，支持自定义主题色、字体和排版配置"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/golixp/typst-resume-zh-cn"
+
 [golixp-resume-zh-cn."0.1.0"]
 url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.0.tar.gz"
 hash = "sha256-omoNeTozrgWe7s5TgwTvj3nAzigT4mff6zcLXucHl0k="
@@ -13118,6 +13651,16 @@ license = [
 ]
 homepage = "https://github.com/euwbah/graph-gen"
 
+[grayness."0.6.0"]
+url = "https://packages.typst.org/preview/grayness-0.6.0.tar.gz"
+hash = "sha256-Ie7xVAHvba8x8yIJE2zA3J4AH62aAN/gzAAk8usN8GY="
+typstDeps = []
+description = "Simple image editing capabilities like converting to grayscale and cropping via a WASM plugin"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/grayness"
+
 [grayness."0.5.0"]
 url = "https://packages.typst.org/preview/grayness-0.5.0.tar.gz"
 hash = "sha256-svgS7Ze3G56KVa9M7Qcmsgg2CLM+w6Gy4OPFafAwiNE="
@@ -13385,6 +13928,17 @@ license = [
     "MIT",
 ]
 
+[grotesk-cv."0.1.2"]
+url = "https://packages.typst.org/preview/grotesk-cv-0.1.2.tar.gz"
+hash = "sha256-6s8z8PhAXBLmip3D/9Rlcu5/lkvLd97r/bPk9sbFi0E="
+typstDeps = [
+    "fontawesome_0_2_1",
+]
+description = "Clean CV template based on the awesome-cv and Skywalker templates"
+license = [
+    "MIT",
+]
+
 [grotesk-cv."0.1.1"]
 url = "https://packages.typst.org/preview/grotesk-cv-0.1.1.tar.gz"
 hash = "sha256-hvMDjoUsepnu0s5fwcBdx4Lvfa9LZU28iDuzUTQO1eM="
@@ -13998,19 +14552,6 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
-[haw-hamburg-bachelor-thesis."0.5.0"]
-url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.5.0.tar.gz"
-hash = "sha256-y3RuWHrhvO7IH0cPRM9s3k0dK628Kho4uvYE7jBVJeA="
-typstDeps = [
-    "glossarium_0_5_3",
-    "haw-hamburg_0_5_0",
-]
-description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg department of Computer Science design"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
-
 [haw-hamburg-bachelor-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.4.0.tar.gz"
 hash = "sha256-97iY2zDg42J8dm6PWqbGimZ/VJbB6B8JoCguJ60JSKs="
@@ -14411,6 +14952,32 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-headcount"
 
+[hei-synd-report."0.3.0"]
+url = "https://packages.typst.org/preview/hei-synd-report-0.3.0.tar.gz"
+hash = "sha256-FKHcrQvP5eUML3nc34CS+M6P/zOFzsRV6UMaz6AQ8Ug="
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
+[hei-synd-report."0.2.0"]
+url = "https://packages.typst.org/preview/hei-synd-report-0.2.0.tar.gz"
+hash = "sha256-EbHKkVBfSTEi+Dkb56Dk4jxuA3RAO+gKiiu+hdUyqjU="
+typstDeps = [
+    "fractusist_0_3_2",
+    "hei-synd-thesis_0_3_1",
+]
+description = "A report and project template tailored to the Systems Engineering (Synd) program at the HEI-Vs School of Engineering, Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hei-templates/hei-synd-report"
+
 [hei-synd-report."0.1.1"]
 url = "https://packages.typst.org/preview/hei-synd-report-0.1.1.tar.gz"
 hash = "sha256-PkAWjiwXtwmJe7xC7hOTCe0E+gFQahjH+9MWcrtLZCw="
@@ -14441,6 +15008,26 @@ license = [
 ]
 homepage = "https://github.com/hei-templates/hei-synd-report"
 
+[hei-synd-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/hei-synd-thesis-0.4.0.tar.gz"
+hash = "sha256-L6Airz/1BTboyxoVgEJjvr9KRNhZpz+0FjynW8v9j88="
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
@@ -14752,6 +15339,19 @@ license = [
 ]
 homepage = "https://github.com/ShabbyGayBar/hitec"
 
+[hsmz-thesis-unofficial."0.3.0"]
+url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.3.0.tar.gz"
+hash = "sha256-UDRRyoaZUwvQ5p4U309e94AnQ3k4HD1whvx+xL91wWM="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "cheq_0_3_0",
+]
+description = "Unofficial template for theses at Hochschule Mainz (HSMZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/PfurtschellerP/hsmz-thesis-template-typst"
+
 [hsmz-thesis-unofficial."0.2.0"]
 url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.2.0.tar.gz"
 hash = "sha256-/QGSkrK/5y0BxbcGOQ6G7uH9R0RAhHW5CbRtPC7ogTw="
@@ -15007,18 +15607,6 @@ license = [
 ]
 homepage = "https://github.com/tingerrr/hydra"
 
-[hydra."0.3.0"]
-url = "https://packages.typst.org/preview/hydra-0.3.0.tar.gz"
-hash = "sha256-znoyYAgFo/Gh6f0KVtVp8tsN2EQ+ANPFlXiLYQR2PXY="
-typstDeps = [
-    "oxifmt_0_2_0",
-]
-description = "Query and display headings of the currently active section"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/tingerrr/hydra"
-
 [hydra."0.2.0"]
 url = "https://packages.typst.org/preview/hydra-0.2.0.tar.gz"
 hash = "sha256-lMSAwhFknlTsdnJF5tEGpBntQOVYfn0jTenncswx9I8="
@@ -15273,6 +15861,16 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-iconic-salmon-svg"
 
+[iconify."0.5.3"]
+url = "https://packages.typst.org/preview/iconify-0.5.3.tar.gz"
+hash = "sha256-MuhbM0YeBPsllYqFgF8iWU6VOk/xEvqEF8F6aikadoE="
+typstDeps = []
+description = "Use more than 200'000 vector icons from iconify"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ecstrema/iconify-typst"
+
 [icu-datetime."0.2.1"]
 url = "https://packages.typst.org/preview/icu-datetime-0.2.1.tar.gz"
 hash = "sha256-tPYkNbw69hil04Rz+iePcr1IabbWKpx/TXXukspvfqw="
@@ -15366,6 +15964,16 @@ license = [
 ]
 homepage = "https://github.com/Fricsion/typst-template_ieee-style-single-column"
 
+[ieee-vgtc."0.0.4"]
+url = "https://packages.typst.org/preview/ieee-vgtc-0.0.4.tar.gz"
+hash = "sha256-4ItzVxJe6j9WZMzkMYbvfrfEGnC/oXG6zga1FxX4TTw="
+typstDeps = []
+description = "Templates for IEEE VGTC conferences and TVCG journal papers"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ieeevgtc/ieee-vgtc-typst"
+
 [ieee-vgtc."0.0.3"]
 url = "https://packages.typst.org/preview/ieee-vgtc-0.0.3.tar.gz"
 hash = "sha256-FtL57Df99IrucJ8Fvh3BwAybTvMN0p/j2lqDO0s6/wc="
@@ -15863,6 +16471,16 @@ license = [
 ]
 homepage = "https://github.com/RolfBremer/in-dexter"
 
+[in-dexter."0.0.6"]
+url = "https://packages.typst.org/preview/in-dexter-0.0.6.tar.gz"
+hash = "sha256-C8ZctB6P7eQ9+fhp7aW+m+vcVLnk934zZR1kWtN0eco="
+typstDeps = []
+description = "Hand Picked Index for Typst"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/RolfBremer/in-dexter"
+
 [in-dexter."0.0.5"]
 url = "https://packages.typst.org/preview/in-dexter-0.0.5.tar.gz"
 hash = "sha256-YhCLddQ2HrI9c/DgpmkT9ePezKzZYL6rMgJvZ9zUHg4="
@@ -15945,6 +16563,34 @@ license = [
 ]
 homepage = "https://github.com/cecoeco/indic-numerals"
 
+[inelegant-note."0.9.1"]
+url = "https://packages.typst.org/preview/inelegant-note-0.9.1.tar.gz"
+hash = "sha256-lnzhz3te1s8gJcay4RIru1DKWdQK7kOwZ8EumMq8dlk="
+typstDeps = [
+    "cuti_0_4_0",
+    "theorion_0_5_0",
+    "zebraw_0_6_1",
+]
+description = "A Typst template which has the feature of Elegant Book and others"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typetypewriter/inelegant-note"
+
+[inelegant-note."0.9.0"]
+url = "https://packages.typst.org/preview/inelegant-note-0.9.0.tar.gz"
+hash = "sha256-4a2fhdJXReORUE4DaAiSro5ZWqM+Fe6+1OK6wh1VeoA="
+typstDeps = [
+    "cuti_0_4_0",
+    "theorion_0_4_1",
+    "zebraw_0_6_1",
+]
+description = "A Typst template which has the feature of Elegant Book and others"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/typetypewriter/inelegant-note"
+
 [ineris-print."0.1.0"]
 url = "https://packages.typst.org/preview/ineris-print-0.1.0.tar.gz"
 hash = "sha256-hpWdNkHRY4jFN8hJvv0pdu/+qlnGHIb4B1UjLAgoVqo="
@@ -16150,6 +16796,22 @@ license = [
     "MIT-0",
 ]
 
+[isc-hei-bthesis."0.7.1"]
+url = "https://packages.typst.org/preview/isc-hei-bthesis-0.7.1.tar.gz"
+hash = "sha256-GRTXIhnEY77gQBFtrG+CNkqlGXyUhj2f5ekK8ZNZtoc="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+]
+description = "Official bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-bthesis."0.7.0"]
 url = "https://packages.typst.org/preview/isc-hei-bthesis-0.7.0.tar.gz"
 hash = "sha256-ghTvqKxtEdmO6I4BZGNuOMn+VfNol2VPviuQLJrB7Rw="
@@ -16226,6 +16888,21 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[isc-hei-document."0.7.1"]
+url = "https://packages.typst.org/preview/isc-hei-document-0.7.1.tar.gz"
+hash = "sha256-+zO73upsWHojW6ZKVgPW/Tm0ZVadVjkW6vfflDmijZE="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+]
+description = "A simple document template for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-document."0.7.0"]
 url = "https://packages.typst.org/preview/isc-hei-document-0.7.0.tar.gz"
 hash = "sha256-oZNc6PqrcTrd+E8j4VtVgP146qZptKi81soYEl7Pm1w="
@@ -16241,6 +16918,23 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
 
+[isc-hei-exec-summary."0.7.1"]
+url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.7.1.tar.gz"
+hash = "sha256-lBumGXqYlXKW+KsmZ2bnFzYcUAm1EH8EyfB47s9WNcs="
+typstDeps = [
+    "cetz_0_4_0",
+    "cetz-plot_0_1_2",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+]
+description = "Official executive summary for the bachelor thesis at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-exec-summary."0.7.0"]
 url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.7.0.tar.gz"
 hash = "sha256-VgKA5oY51C+QDEYv7BsiNwMkWQpALSTPRLfSZw7One4="
@@ -16306,6 +17000,22 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
 
+[isc-hei-report."0.7.1"]
+url = "https://packages.typst.org/preview/isc-hei-report-0.7.1.tar.gz"
+hash = "sha256-oqTz7AMMhOv4bG0SUR8MTLm4+UeTbMn0s3xV2Z6IgZM="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+]
+description = "Official report at the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-report."0.7.0"]
 url = "https://packages.typst.org/preview/isc-hei-report-0.7.0.tar.gz"
 hash = "sha256-HeW49Lau1mKC2iMPsH7I3qhAwliJkbtS316u6ZIKjoA="
@@ -16440,6 +17150,21 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[isc-hei-tb-assignment."0.7.1"]
+url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.7.1.tar.gz"
+hash = "sha256-Xar605mJxmgIDDFiKXYA7elSW/OEpHmisiUcgwOGG2A="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+]
+description = "Official bachelor thesis assignment description ('Données du travail de bachelor') for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [isc-hei-tb-assignment."0.7.0"]
 url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.7.0.tar.gz"
 hash = "sha256-viZpkoEz1RXQ7hJefjVI4iTViDdj0TU2Un6NA9qgpTg="
@@ -16982,6 +17707,19 @@ license = [
     "MIT",
 ]
 
+[jsume."0.1.0"]
+url = "https://packages.typst.org/preview/jsume-0.1.0.tar.gz"
+hash = "sha256-CylUgJHlBkYtWBjjxBFf7aNxRIAnIXhLViWBXDzBP2Q="
+typstDeps = [
+    "nerd-icons_0_2_0",
+    "zh-format_0_1_0",
+]
+description = "A simple typst resume template for jsume. Just provide your jsume data in JSON format, and it will generate a beautiful resume PDF for you"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jsume/jsume-typst"
+
 [jumble."0.0.1"]
 url = "https://packages.typst.org/preview/jumble-0.0.1.tar.gz"
 hash = "sha256-GnQdiXXCTIIILynOiWgbwmmovZ+6x99IjkiGzOnzVVA="
@@ -17003,6 +17741,24 @@ license = [
     "MIT",
 ]
 
+[justwhitee-notes."0.2.0"]
+url = "https://packages.typst.org/preview/justwhitee-notes-0.2.0.tar.gz"
+hash = "sha256-OVj1QQxYthR2aYGJ9HDK4R6j5C6vQu+dTn3/6kQFDRM="
+typstDeps = []
+description = "Modern justwhitee-like template for notes"
+license = [
+    "AGPL-3.0-or-later",
+]
+
+[justwhitee-notes."0.1.1"]
+url = "https://packages.typst.org/preview/justwhitee-notes-0.1.1.tar.gz"
+hash = "sha256-4IWuxE3mn4ckdCCyMV+RojorKGxNOOWelFEz65wG6Qs="
+typstDeps = []
+description = "Modern justwhitee-like template for notes"
+license = [
+    "AGPL-3.0-or-later",
+]
+
 [justwhitee-notes."0.1.0"]
 url = "https://packages.typst.org/preview/justwhitee-notes-0.1.0.tar.gz"
 hash = "sha256-vFUH7FWjXSU1QgILGJ/hlLjtYytPr6h5KH5O2mWmdjY="
@@ -17069,16 +17825,6 @@ license = [
 ]
 homepage = "https://github.com/derekchai/typst-karnaugh-map"
 
-[k-mapper."1.1.0"]
-url = "https://packages.typst.org/preview/k-mapper-1.1.0.tar.gz"
-hash = "sha256-2sqjAMkjCwcgI4OOLfrzwyUc4Rx28EoPHxFeFfYB80E="
-typstDeps = []
-description = "A package to add Karnaugh maps into Typst projects"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/derekchai/typst-karnaugh-map"
-
 [k-mapper."1.0.0"]
 url = "https://packages.typst.org/preview/k-mapper-1.0.0.tar.gz"
 hash = "sha256-w8GanT6MurAkT3T6nKCWxLMIWwRxbsLSbGSCtcrOqAo="
@@ -17410,6 +18156,22 @@ license = [
 ]
 homepage = "https://github.com/Harry-Chen/kouhu"
 
+[kthesis."0.1.5"]
+url = "https://packages.typst.org/preview/kthesis-0.1.5.tar.gz"
+hash = "sha256-C7NMgKP6LUfjbu73gSSx9UUZ/eXGCi24AEBzjMCYBMs="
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
 [kthesis."0.1.4"]
 url = "https://packages.typst.org/preview/kthesis-0.1.4.tar.gz"
 hash = "sha256-js7de2C4ulQBIM+1mmodDlkdRSsiTMwmGR7Q0YOyhL8="
@@ -17510,6 +18272,21 @@ license = [
 ]
 homepage = "https://github.com/mbollmann/typst-kunskap"
 
+[kzn-ma."0.1.0"]
+url = "https://packages.typst.org/preview/kzn-ma-0.1.0.tar.gz"
+hash = "sha256-9EyaDxm8BVd4CrN1Tn8eEZr0r+TjSzndRC/iiMYb/iA="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "typsium_0_3_1",
+    "unify_0_7_1",
+]
+description = "Template for Matura Work at KZN"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/itkzn/ma-template"
+
 [labtyp."0.1.0"]
 url = "https://packages.typst.org/preview/labtyp-0.1.0.tar.gz"
 hash = "sha256-moVnxeUgf+MwN0KJMxfARFVFg/LsZMciPL9unp992+s="
@@ -17652,6 +18429,15 @@ license = [
 ]
 homepage = "https://github.com/yangwenbo99/typst-lasaveur"
 
+[laserly."0.1.0"]
+url = "https://packages.typst.org/preview/laserly-0.1.0.tar.gz"
+hash = "sha256-Un7bCkrMZFnVEu2tMxTrlkQKsVxqzSNxDHyyxzQDvuk="
+typstDeps = []
+description = "Create 2D laser optic assemblies for visualizating laser beam paths"
+license = [
+    "MIT",
+]
+
 [laskutys."1.1.0"]
 url = "https://packages.typst.org/preview/laskutys-1.1.0.tar.gz"
 hash = "sha256-Zm+E+QMAGJMMXZfJQT5WzcoK5ZH5dlhJZHbm8NxHkrs="
@@ -17972,6 +18758,18 @@ license = [
 ]
 homepage = "https://github.com/Marmare314/lemmify"
 
+[lemming."0.1.0"]
+url = "https://packages.typst.org/preview/lemming-0.1.0.tar.gz"
+hash = "sha256-Ye59p77y96LgJ7w5nBHF0cLSlDjmTc6bpwibKQFY4YQ="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Math environments working similar to native elements"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://codeberg.org/fgolke/typst-lemming"
+
 [leonux."1.1.0"]
 url = "https://packages.typst.org/preview/leonux-1.1.0.tar.gz"
 hash = "sha256-+kzhNhI9CeQ297PYDQ3L+BQLxZnwc/oJafNyapBY/yU="
@@ -18125,6 +18923,20 @@ license = [
 ]
 homepage = "https://github.com/sebastos1/light-report-uia"
 
+[lilaq."0.6.0"]
+url = "https://packages.typst.org/preview/lilaq-0.6.0.tar.gz"
+hash = "sha256-qtaXvsx5vXCrn4dpumcb/qQaHfe7B+cFr6+2oG92+ms="
+typstDeps = [
+    "elembic_1_1_1",
+    "tiptoe_0_4_0",
+    "zero_0_6_1",
+]
+description = "Scientific data visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lilaq-project/lilaq"
+
 [lilaq."0.5.0"]
 url = "https://packages.typst.org/preview/lilaq-0.5.0.tar.gz"
 hash = "sha256-C57XfnLsvVMqzkbyXN73Wa1vnuW1n3jbmt8PSstv1WA="
@@ -18661,6 +19473,15 @@ license = [
 ]
 homepage = "https://github.com/Moka-Reads/machiatto"
 
+[magnificent-misq."0.1.0"]
+url = "https://packages.typst.org/preview/magnificent-misq-0.1.0.tar.gz"
+hash = "sha256-u67icuKSV3fIc62ihGL6slNEOX+vxU/DyeLUK/FbISE="
+typstDeps = []
+description = "A Typst template for MIS Quarterly manuscript submissions"
+license = [
+    "MIT",
+]
+
 [magnifying-glass."0.1.0"]
 url = "https://packages.typst.org/preview/magnifying-glass-0.1.0.tar.gz"
 hash = "sha256-K4NjY2JJKSijf8UVL7ujT0F2DghmV4Xu7jE9/Bzhb1s="
@@ -18713,6 +19534,18 @@ license = [
 ]
 homepage = "https://github.com/lluchs/mandolin"
 
+[manifesto."0.1.1"]
+url = "https://packages.typst.org/preview/manifesto-0.1.1.tar.gz"
+hash = "sha256-7O/ECFMbaW2EBjqX3wn/WXIfcLnWQTPYau6biwzrkVc="
+typstDeps = [
+    "zap_0_5_0",
+]
+description = "Create stunning documentation websites using native HTML export"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/l0uisgrange/manifesto"
+
 [manifesto."0.1.0"]
 url = "https://packages.typst.org/preview/manifesto-0.1.0.tar.gz"
 hash = "sha256-GdNgORJUqv0VYMPTxiZMP7Q1JEy3tGqGnzy1nHeVl4g="
@@ -18772,20 +19605,6 @@ license = [
 ]
 homepage = "https://github.com/ryuryu-ymj/mannot"
 
-[mannot."0.2.3"]
-url = "https://packages.typst.org/preview/mannot-0.2.3.tar.gz"
-hash = "sha256-FByqhbapg8hXEr2F+LsIz9chdNXLHoiOaotB6JxT+jE="
-typstDeps = [
-    "codly_1_2_0",
-    "tidy_0_4_0",
-    "tidy_0_4_2",
-]
-description = "A package for marking and annotating in math blocks"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/ryuryu-ymj/mannot"
-
 [mannot."0.2.2"]
 url = "https://packages.typst.org/preview/mannot-0.2.2.tar.gz"
 hash = "sha256-RyfrlOhE3KfyWYAp2PaGVRKKk/k+phT356aXP5/Tpvk="
@@ -18951,6 +19770,16 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-mantys"
 
+[manuscr-ismin."0.3.1"]
+url = "https://packages.typst.org/preview/manuscr-ismin-0.3.1.tar.gz"
+hash = "sha256-EsE9OgW3OFGN4UEZLRab1U9vvirjf/GkOCmphcur1Os="
+typstDeps = []
+description = "Writing reports and/or various documents at Mines Saint-Étienne (unofficial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/senaalem/manuscr-ismin"
+
 [manuscr-ismin."0.3.0"]
 url = "https://packages.typst.org/preview/manuscr-ismin-0.3.0.tar.gz"
 hash = "sha256-H6+WjcYLZ1DYth87ZRE7P2uGQG32HMYKUpurwI3xcig="
@@ -18981,6 +19810,15 @@ license = [
 ]
 homepage = "https://github.com/senaalem/ISMIN_reports_template"
 
+[maquette."0.1.0"]
+url = "https://packages.typst.org/preview/maquette-0.1.0.tar.gz"
+hash = "sha256-XNBn6AqG/4jG23pCrplht8L4/sqMANRfVZ6OILsTSEA="
+typstDeps = []
+description = "Render 3D models (PLY, STL, OBJ) as SVG or PNG images in Typst"
+license = [
+    "MIT",
+]
+
 [marge."0.1.0"]
 url = "https://packages.typst.org/preview/marge-0.1.0.tar.gz"
 hash = "sha256-Vasq7cVjsSXn4xoqTN0gly+i5bZZV6bxOAjFVqkaQ2E="
@@ -19258,6 +20096,18 @@ license = [
 ]
 homepage = "https://github.com/Carlos-Mero/may"
 
+[mazed."0.1.0"]
+url = "https://packages.typst.org/preview/mazed-0.1.0.tar.gz"
+hash = "sha256-BKS52/P0WVjDv9MayZM70iT0sHQbgchEX9WHoT9Wnsc="
+typstDeps = [
+    "suiji_0_5_1",
+]
+description = "Maze generator"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/beling/mazed"
+
 [mcm-scaffold."0.2.0"]
 url = "https://packages.typst.org/preview/mcm-scaffold-0.2.0.tar.gz"
 hash = "sha256-4KSCC7XlZi9eJGm71Ui+dxDFKqkIcl1QYt0CfGXxSgg="
@@ -19342,9 +20192,9 @@ license = [
 ]
 homepage = "https://github.com/1zumiSagiri/mcx"
 
-[meander."0.4.1"]
-url = "https://packages.typst.org/preview/meander-0.4.1.tar.gz"
-hash = "sha256-TbklmX7pmtxPDXD6q95y1Usm70ok3sE88Cqz8llireo="
+[meander."0.4.2"]
+url = "https://packages.typst.org/preview/meander-0.4.2.tar.gz"
+hash = "sha256-2b15mv36R2LQe2n6bc9NK/L6gr5BZNXnFMkHV/DRs3I="
 typstDeps = []
 description = "Page layout engine with image wrap-around and text threading"
 license = [
@@ -19352,9 +20202,9 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/meander.typ"
 
-[meander."0.4.0"]
-url = "https://packages.typst.org/preview/meander-0.4.0.tar.gz"
-hash = "sha256-3BbN7u6R61DJmh+7pMOX1amEeSCxMR3DKOmsrhFEKzU="
+[meander."0.4.1"]
+url = "https://packages.typst.org/preview/meander-0.4.1.tar.gz"
+hash = "sha256-TbklmX7pmtxPDXD6q95y1Usm70ok3sE88Cqz8llireo="
 typstDeps = []
 description = "Page layout engine with image wrap-around and text threading"
 license = [
@@ -19362,9 +20212,9 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/meander.typ"
 
-[meander."0.3.1"]
-url = "https://packages.typst.org/preview/meander-0.3.1.tar.gz"
-hash = "sha256-qB+oxzZQycI08iUt2/H8QeZSScP9MUAwPj/xhwZKuIg="
+[meander."0.4.0"]
+url = "https://packages.typst.org/preview/meander-0.4.0.tar.gz"
+hash = "sha256-3BbN7u6R61DJmh+7pMOX1amEeSCxMR3DKOmsrhFEKzU="
 typstDeps = []
 description = "Page layout engine with image wrap-around and text threading"
 license = [
@@ -19508,6 +20358,16 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/mephistypsteles"
 
+[mephistypsteles."0.2.0"]
+url = "https://packages.typst.org/preview/mephistypsteles-0.2.0.tar.gz"
+hash = "sha256-/hSShsjHrPIH+XqXDpAZvXXRr6bc7eBWWP9LttWzb18="
+typstDeps = []
+description = "The devil's reflection, using typst in typst"
+license = [
+    "MIT-0",
+]
+homepage = "https://codeberg.org/T0mstone/mephistypsteles"
+
 [mephistypsteles."0.1.0"]
 url = "https://packages.typst.org/preview/mephistypsteles-0.1.0.tar.gz"
 hash = "sha256-vwiyuUYAZInRyHUljVUZCZl4fTP2H/41zE3S5m5dmOM="
@@ -19550,6 +20410,16 @@ license = [
 ]
 homepage = "https://github.com/CL4R3T/meppp"
 
+[mercator."0.1.2"]
+url = "https://packages.typst.org/preview/mercator-0.1.2.tar.gz"
+hash = "sha256-Th9q5VlppbZ60QE9IYCf2Cmnfn1FWsfrfishiq6hnYU="
+typstDeps = []
+description = "🌎 Render GeoJSON and TopoJSON in typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bernsteining/mercator/"
+
 [mercator."0.1.1"]
 url = "https://packages.typst.org/preview/mercator-0.1.1.tar.gz"
 hash = "sha256-AL6pJCWLG5M2JnGy+mFIf03Xg33gWHj8Xji0xQd7AMI="
@@ -20365,16 +21235,6 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/mino"
 
-[mitex."0.2.6"]
-url = "https://packages.typst.org/preview/mitex-0.2.6.tar.gz"
-hash = "sha256-u9wWAsK76NjJTDDxNtlp+vucB9Yiop0Sw2+kJyejRZM="
-typstDeps = []
-description = "LaTeX support for Typst, powered by Rust and WASM"
-license = [
-    "Apache-2.0",
-]
-homepage = "https://github.com/mitex-rs/mitex"
-
 [mitex."0.2.5"]
 url = "https://packages.typst.org/preview/mitex-0.2.5.tar.gz"
 hash = "sha256-kvVQT22lWFLxlfXwWC9wWgZXVJMJEf63Uuzri0/NnqY="
@@ -21247,6 +22107,18 @@ license = [
 ]
 homepage = "https://github.com/Paulkm2006/modern-hust-cs-report"
 
+[modern-hust-cse-report."0.1.2"]
+url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.2.tar.gz"
+hash = "sha256-eCo7GG7YjSSuDYCjh9L9dAQ28Vw23wgKkoHv+/BAUpM="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial lab report template for the School of Cyber Science and Engineering at HUST"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://tangled.dzming.li/dzming.li/hust-cse-report"
+
 [modern-hust-cse-report."0.1.1"]
 url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.1.tar.gz"
 hash = "sha256-AwXDuFK0CD4mimEOkI8ugSQpynBhr0SazF0IodlCBVE="
@@ -21319,6 +22191,16 @@ license = [
 ]
 homepage = "https://github.com/xkevio/ipsy-thesis/"
 
+[modern-iu-thesis."0.1.5"]
+url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.5.tar.gz"
+hash = "sha256-4mlrNoNklFpwRS4VBhwTYPTC9wwVEc7CSlYuSa4d8Kw="
+typstDeps = []
+description = "Modern Typst thesis template for Indiana University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/bojohnson5/modern-iu-thesis"
+
 [modern-iu-thesis."0.1.4"]
 url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.4.tar.gz"
 hash = "sha256-/zONmk7558Gi4HzZAtVlQ0fzWVe5sDEqnHwq1TEnOgE="
@@ -21436,6 +22318,21 @@ license = [
 ]
 homepage = "https://github.com/virgiling/NENU-Thesis-Typst"
 
+[modern-nju-thesis."0.4.1"]
+url = "https://packages.typst.org/preview/modern-nju-thesis-0.4.1.tar.gz"
+hash = "sha256-9co1k7Z4uQK1DIWkDC7b6VORV/fqSjRN9sk1D9ba6wc="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+    "pinit_0_2_2",
+    "tablex_0_0_9",
+]
+description = "南京大学学位论文模板。Modern Nanjing University Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nju-lug/modern-nju-thesis"
+
 [modern-nju-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-nju-thesis-0.4.0.tar.gz"
 hash = "sha256-3F1HXZfxlLgbcTNfe37YHIW5M/EY5zGy4thnlVFBfzU="
@@ -21707,6 +22604,19 @@ license = [
 ]
 homepage = "https://github.com/peterpf/modern-typst-resume"
 
+[modern-ruc-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/modern-ruc-thesis-0.1.2.tar.gz"
+hash = "sha256-6EScOO3q5Z1qeU8WoWe/Hfahup/i/f+geE9Gga8+2RY="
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
 [modern-ruc-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/modern-ruc-thesis-0.1.1.tar.gz"
 hash = "sha256-n2gTVXXKdPQ4KX3ViGrELze+7/VvoFmgTFW2Olnu+bU="
@@ -21889,6 +22799,31 @@ license = [
 ]
 homepage = "https://github.com/StellarLane/modern-sjtu-report"
 
+[modern-sjtu-thesis."0.6.1"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.1.tar.gz"
+hash = "sha256-SQdXqSrT7FAXicwPnfy/m7KHJuBRlnBItJBmzK9XEl0="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "equate_0_3_2",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "lilaq_0_6_0",
+    "lovelace_0_3_1",
+    "numbly_0_1_0",
+    "suiji_0_5_1",
+    "theorion_0_5_0",
+    "unify_0_7_1",
+    "wordometer_0_1_5",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sjtug/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.6.0"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.0.tar.gz"
 hash = "sha256-c0IU7G9BrNr3etELsJNBdLKt+UrfICnn0gLB44P8e4I="
@@ -22171,6 +23106,24 @@ license = [
 ]
 homepage = "https://github.com/Duolei-Wang/sustech-thesis-typst"
 
+[modern-sysu-thesis."0.4.1"]
+url = "https://packages.typst.org/preview/modern-sysu-thesis-0.4.1.tar.gz"
+hash = "sha256-QTEXNJQ0fY3loIBewro0QWpYqyYwJ8bxXsasr80pV8E="
+typstDeps = [
+    "anti-matter_0_0_2",
+    "i-figured_0_1_0",
+    "i-figured_0_2_4",
+    "numblex_0_1_1",
+    "numbly_0_1_0",
+    "outrageous_0_1_0",
+    "tablex_0_0_8",
+]
+description = "中山大学学位论文 Typst 模板，A Typst template for SYSU thesis"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/sysu-gitlab/thesis-template/better-thesis"
+
 [modern-sysu-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/modern-sysu-thesis-0.4.0.tar.gz"
 hash = "sha256-bC2JvIBViitWFsBsswq6cyQ9tRQvRb+lKe6dgObmlIY="
@@ -22377,6 +23330,20 @@ license = [
 ]
 homepage = "https://github.com/martin-cao/modern-tust-thesis"
 
+[modern-ucas-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-ucas-thesis-0.2.0.tar.gz"
+hash = "sha256-y6d7V1C6X1mnW1raESk0/bU9bw4a5Gf5GVCK/T9Jaq0="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+    "tablex_0_0_9",
+]
+description = "Master or doctoral thesis at the University of Chinese Academy of Sciences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vncntvx/modern-ucas-thesis"
+
 [modern-ucas-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-ucas-thesis-0.1.0.tar.gz"
 hash = "sha256-poI/Jg1TBlmKqGxGeXYqF63OjOuMsZxmh6cVkw6kQSc="
@@ -23114,6 +24081,30 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/modpattern"
 
+[moin-uni-slides."0.1.0"]
+url = "https://packages.typst.org/preview/moin-uni-slides-0.1.0.tar.gz"
+hash = "sha256-/ziunuPxjAygPjN88jeM/ndMU3gTzZuYiLwEUT/96UM="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Slides in the style of the University of Bremen for polylux"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Universitaet-Bremen/typst-template-slides"
+
+[molchemist."0.1.1"]
+url = "https://packages.typst.org/preview/molchemist-0.1.1.tar.gz"
+hash = "sha256-mJxalsZnj9hO5X+c93sx+Ea9s1JNV6Mamc51+gwOloU="
+typstDeps = [
+    "alchemist_0_1_9",
+]
+description = "Render beautiful chemical structures directly from Molfile (.mol) and Structure-Data File (.sdf) formats"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molchemist"
+
 [molchemist."0.1.0"]
 url = "https://packages.typst.org/preview/molchemist-0.1.0.tar.gz"
 hash = "sha256-H/5b8x4MTVqRxm2+cvNniaOBJX8w7OdEk48Ys4xsJUU="
@@ -23140,6 +24131,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-moodular"
 
+[mousse-notes."1.1.0"]
+url = "https://packages.typst.org/preview/mousse-notes-1.1.0.tar.gz"
+hash = "sha256-FAyLs78XRXsFYg7Zek1SZGUk66Y4Jrsd/+I7hRNnqcY="
+typstDeps = []
+description = "Lecture notes with a style inspired by old math books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dogeystamp/mousse-notes"
+
 [mousse-notes."1.0.0"]
 url = "https://packages.typst.org/preview/mousse-notes-1.0.0.tar.gz"
 hash = "sha256-nTJLUBgDTx3UyFMfa4L7fr67PGCguBwuVfZv6F9yrpA="
@@ -24049,6 +25050,18 @@ license = [
 ]
 homepage = "https://github.com/Mapaor/notionly"
 
+[nova-pset."0.1.0"]
+url = "https://packages.typst.org/preview/nova-pset-0.1.0.tar.gz"
+hash = "sha256-dBg6mNJYYS9BO4m9AecVqvFrY56f0Cur8mbAYdyje04="
+typstDeps = [
+    "showybox_2_0_2",
+]
+description = "A modular problem set template for STEM coursework"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/samyakj5/nova-pset"
+
 [now-radboud-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/now-radboud-thesis-0.1.0.tar.gz"
 hash = "sha256-W/FUD0C7nUw70CviXnzJsAPOr6wZDNW8eq1dLIv5rFQ="
@@ -24478,6 +25491,26 @@ license = [
     "MIT-0",
 ]
 
+[ohdsi-symposium-submission."0.1.0"]
+url = "https://packages.typst.org/preview/ohdsi-symposium-submission-0.1.0.tar.gz"
+hash = "sha256-HztsoIJt8u3cB265epdYwcOCkZYEsjvqWPg2+ujLKrw="
+typstDeps = []
+description = "Brief reports for the OHDSI symposium"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/huanhe4096/packages"
+
+[oicana."0.1.1"]
+url = "https://packages.typst.org/preview/oicana-0.1.1.tar.gz"
+hash = "sha256-HB+1D8Skq4yg/r5/klwJvRMQxTP5cPe2wPnn0nynvaI="
+typstDeps = []
+description = "PDF templating across multiple platforms"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/oicana/oicana"
+
 [oicana."0.1.0"]
 url = "https://packages.typst.org/preview/oicana-0.1.0.tar.gz"
 hash = "sha256-+HPH7jSoXTSvTzxgwSiLcMJ6GCDZ3nVoHSIDu0JMofY="
@@ -24513,6 +25546,16 @@ license = [
 ]
 homepage = "https://github.com/Olaii/olaii-upn-qr-typst-template"
 
+[one-liner."0.3.0"]
+url = "https://packages.typst.org/preview/one-liner-0.3.0.tar.gz"
+hash = "sha256-LUx0007mmHVG9lyCt+IWt7Vr/rErtL3IQZ6qBlviniI="
+typstDeps = []
+description = "Automatically adjust the text size to make it fit on one line filling the available space"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mtolk/one-liner"
+
 [one-liner."0.2.0"]
 url = "https://packages.typst.org/preview/one-liner-0.2.0.tar.gz"
 hash = "sha256-bl5orWMBgaPJl9IGU+kPBCOGdtJC2AryB3351ZoJrWw="
@@ -24665,6 +25708,22 @@ license = [
 ]
 homepage = "https://github.com/jassielof/typst-packages"
 
+[ori."0.2.4"]
+url = "https://packages.typst.org/preview/ori-0.2.4.tar.gz"
+hash = "sha256-Pz01wNoh7K6OXjlGyMKWs3hOjm5SGi7AM0tN51JBMz8="
+typstDeps = [
+    "cmarker_0_1_8",
+    "mitex_0_2_6",
+    "numbly_0_1_0",
+    "tablem_0_3_0",
+    "theorion_0_5_0",
+]
+description = "Simple enough but expressive template for notes, reports, and documents in Chinese and English"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OrangeX4/typst-ori"
+
 [ori."0.2.3"]
 url = "https://packages.typst.org/preview/ori-0.2.3.tar.gz"
 hash = "sha256-OFOrz5bKfy8ch9kStWAZJTPi2fivOJXnH52+kQJMYOE="
@@ -25638,6 +26697,21 @@ license = [
 ]
 homepage = "https://github.com/vanleefxp/peano_typ"
 
+[pedigrypst."0.1.0"]
+url = "https://packages.typst.org/preview/pedigrypst-0.1.0.tar.gz"
+hash = "sha256-ASy1nA5DGLuEkCq5eJQYLlmNmBa7tFKfbyBooYiTU2s="
+typstDeps = [
+    "cetz_0_4_2",
+    "larrow_1_0_1",
+    "meander_0_4_1",
+    "tidy_0_4_3",
+]
+description = "Draw pedigrees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CrowdingFaun624/pedigrypst"
+
 [penpo."0.1.0"]
 url = "https://packages.typst.org/preview/penpo-0.1.0.tar.gz"
 hash = "sha256-vrlqER4diWEetWCGrv8nNigwfzIjVBHF8HqBDyekuQY="
@@ -25680,6 +26754,21 @@ license = [
 ]
 homepage = "https://github.com/Servostar/typst-percencode"
 
+[pergamon."0.8.0"]
+url = "https://packages.typst.org/preview/pergamon-0.8.0.tar.gz"
+hash = "sha256-WHp6mUMEosfwS1LK31AkB8WtTpM9ylqFfxPrZMKK99o="
+typstDeps = [
+    "bullseye_0_1_0",
+    "citegeist_0_2_2",
+    "nth_1_0_1",
+    "oxifmt_1_0_0",
+]
+description = "Biblatex-style reference management for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alexanderkoller/pergamon"
+
 [pergamon."0.7.2"]
 url = "https://packages.typst.org/preview/pergamon-0.7.2.tar.gz"
 hash = "sha256-UwBF2uL6+9GOk2icAlDU7Brvz7hEqpWnCauFImJTTN4="
@@ -25836,6 +26925,18 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/pergamon"
 
+[perlit."0.0.1"]
+url = "https://packages.typst.org/preview/perlit-0.0.1.tar.gz"
+hash = "sha256-VHDbrqe9OfHh8WzlwiuGrlMefoKDgyRnzWXgkPWVPPg="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render Obsidian graphs using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucaengelhard/perlit"
+
 [pesha."0.4.0"]
 url = "https://packages.typst.org/preview/pesha-0.4.0.tar.gz"
 hash = "sha256-IsYeDU+O7e4KSTl9+nWJiyRgki3QikYJdoDhZF3kYBQ="
@@ -25906,6 +27007,66 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.5.4"]
+url = "https://packages.typst.org/preview/phonokit-0.5.4.tar.gz"
+hash = "sha256-ipAWdTe4nWzu3auXzXT6O4+QtmQ2V+fTFV3RZDED8z0="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.3"]
+url = "https://packages.typst.org/preview/phonokit-0.5.3.tar.gz"
+hash = "sha256-JL9sHABb3RtUqK6jpihouzsxW6alDNpPmosOSP+NXy4="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.2"]
+url = "https://packages.typst.org/preview/phonokit-0.5.2.tar.gz"
+hash = "sha256-EB7J+O0fyrvzaXGeApMsUd0fCj1um5OWrvsCJ/rxIew="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.1"]
+url = "https://packages.typst.org/preview/phonokit-0.5.1.tar.gz"
+hash = "sha256-OhUysiViKiiLX6d9pe/eJeZg+q2YfGyfdkkaozF1sDs="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.5.0"]
+url = "https://packages.typst.org/preview/phonokit-0.5.0.tar.gz"
+hash = "sha256-ySsnOqm81/BOcV97lXQIL/+SwThYY7f/R921eS05yQI="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.4.6"]
 url = "https://packages.typst.org/preview/phonokit-0.4.6.tar.gz"
 hash = "sha256-BEN02Yf14dWliKiCNroBV+sIFzyfTRwbU7RjQ7gp5cE="
@@ -26026,6 +27187,16 @@ license = [
 ]
 homepage = "https://github.com/guilhermegarcia/phonokit"
 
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
@@ -26443,6 +27614,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[pixel-family."0.2.0"]
+url = "https://packages.typst.org/preview/pixel-family-0.2.0.tar.gz"
+hash = "sha256-hoVpbacTqtiYUyIs0gD5iIfza6hxny7Mh5W7TLTbz2I="
+typstDeps = []
+description = "Inline pixel art characters for Typst — drop them into text like emoji"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/pixel-family"
+
 [pixel-family."0.1.0"]
 url = "https://packages.typst.org/preview/pixel-family-0.1.0.tar.gz"
 hash = "sha256-9uuGBD6qj1QVDVZfUVuDoOdp7Cm5wGUyJl8+T1p3d4s="
@@ -26918,6 +28099,16 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.5.3"]
+url = "https://packages.typst.org/preview/primaviz-0.5.3.tar.gz"
+hash = "sha256-O0xJbwwBpCGXEraQQ9kg5/+4OmM/346PwNZxitvRXEU="
+typstDeps = []
+description = "A pure-Typst charting library with 50+ chart types, 6 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [primaviz."0.4.1"]
 url = "https://packages.typst.org/preview/primaviz-0.4.1.tar.gz"
 hash = "sha256-V920U/4Ym+OHyyTzUNZ5sAPN3thFmJ4uIo8+e/jFD9k="
@@ -27336,6 +28527,20 @@ license = [
 ]
 homepage = "https://github.com/nzy1997/qec-thrust"
 
+[qooklet."0.6.2"]
+url = "https://packages.typst.org/preview/qooklet-0.6.2.tar.gz"
+hash = "sha256-JvRS2fsu/qtAOuD3HIBcaww+lVVIeyN629EPOMIBJvA="
+typstDeps = [
+    "codly_1_3_0",
+    "hydra_0_6_2",
+    "theorion_0_5_0",
+]
+description = "A quick start template for scientific booklets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-qooklet.git"
+
 [qooklet."0.6.1"]
 url = "https://packages.typst.org/preview/qooklet-0.6.1.tar.gz"
 hash = "sha256-K/X9tM4rcW1B3zuxPlj16fsZ65aL8wwIEko3E6D+2Bo="
@@ -27999,6 +29204,18 @@ license = [
 ]
 homepage = "https://github.com/sjfhsjfh/typst-relescope"
 
+[rendercv."0.3.0"]
+url = "https://packages.typst.org/preview/rendercv-0.3.0.tar.gz"
+hash = "sha256-t9dhxjsBEZ5tZLwbvel4NNzZSE4MRAraZ/xjc5ZzO+s="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "Resume builder for academics and engineers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rendercv/rendercv"
+
 [rendercv."0.2.0"]
 url = "https://packages.typst.org/preview/rendercv-0.2.0.tar.gz"
 hash = "sha256-Nzt2o+QnZ2prjzkiCBi5onsfiY2ggFKcHhHgDHffu4w="
@@ -28875,6 +30092,26 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.21.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.21.0.tar.gz"
+hash = "sha256-ks/yX0OaJMLM2yis2y3rl646dQ5XkahGZeHfK4EMBLw="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.20.0"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.20.0.tar.gz"
+hash = "sha256-W49m6MKFEm7vIzR6dT1xL82e4EZ4aa/xmpfufixGflo="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.19.3"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.19.3.tar.gz"
 hash = "sha256-yowgpBkAhd1wTRriNcKB8fs7MqZP2aWjQMHqdQwgc0k="
@@ -29165,6 +30402,46 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scorify."0.1.1"]
+url = "https://packages.typst.org/preview/scorify-0.1.1.tar.gz"
+hash = "sha256-9US9SJ29B1Hf2JHONuV9qhXajkRvV0O2cXxlNnQHomQ="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render professional sheet music directly in Typst documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/justinbornais/typst-sheet-music"
+
+[scribbling-hm."0.1.9"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.9.tar.gz"
+hash = "sha256-sp6RZGCZZ8i/qZJgLl/j+Q069yZPZ9UD60jfyJ75/cQ="
+typstDeps = [
+    "datify_1_0_1",
+    "glossarium_0_5_10",
+    "zebraw_0_6_1",
+]
+description = "Unofficial thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
+[scribbling-hm."0.1.8"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.8.tar.gz"
+hash = "sha256-H0WrQ5fBZ+cLcuA38E5GWOdMWww5+JGgGP8KRlusK60="
+typstDeps = [
+    "datify_1_0_1",
+    "glossarium_0_5_10",
+    "zebraw_0_6_1",
+]
+description = "Unofficial thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.7"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.7.tar.gz"
 hash = "sha256-CKaJWLrZg1pvtYYA4AsgVYJubL1WwU1GAS559Ern18o="
@@ -29614,6 +30891,16 @@ license = [
 ]
 homepage = "https://github.com/MLNW/typst-packages"
 
+[sertyp."0.1.3"]
+url = "https://packages.typst.org/preview/sertyp-0.1.3.tar.gz"
+hash = "sha256-b4CucSbgq/sFaOnKr8U0M44iWu6glS0o+Xic84IRhOM="
+typstDeps = []
+description = "Serialization and deserialization of most typst types into sertyp CBOR format: This includes markdown, math, etc"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Uhrendoktor/sertyp"
+
 [sertyp."0.1.2"]
 url = "https://packages.typst.org/preview/sertyp-0.1.2.tar.gz"
 hash = "sha256-locwjuavfxD2ByhOEzX1Yvj4yoGGUIjW3D3Yt0CF3IU="
@@ -30591,6 +31878,18 @@ license = [
 ]
 homepage = "https://github.com/zhao-leo/BUPT-Report-Typst"
 
+[simple-handout."0.2.0"]
+url = "https://packages.typst.org/preview/simple-handout-0.2.0.tar.gz"
+hash = "sha256-+l3MCh76AsRrmA6SF+EgfZWxRMkrflmSRVaao7n1L9o="
+typstDeps = [
+    "tntt_0_5_1",
+]
+description = "A simple handout template for Chinese typesetting based on TnTT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/simple-handout-template"
+
 [simple-handout."0.1.0"]
 url = "https://packages.typst.org/preview/simple-handout-0.1.0.tar.gz"
 hash = "sha256-7efYd1NTyv44mupckYcQIIuH1xeAuL2M0/E65YB8YKI="
@@ -30618,6 +31917,18 @@ license = [
 ]
 homepage = "https://github.com/kkkkkkeng/hust-report-template-typst"
 
+[simple-inria-touying-theme."0.1.2"]
+url = "https://packages.typst.org/preview/simple-inria-touying-theme-0.1.2.tar.gz"
+hash = "sha256-T6YC512vz+v0shlGBxZnead1UoYOkzvAHfk8jERcnzA="
+typstDeps = [
+    "touying_0_6_3",
+]
+description = "Touying slides theme approximating Inria's graphical chart"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.inria.fr/soliman/inria-touying-theme"
+
 [simple-inria-touying-theme."0.1.1"]
 url = "https://packages.typst.org/preview/simple-inria-touying-theme-0.1.1.tar.gz"
 hash = "sha256-hil8KBmo7ubWj6fku+JFjRbOy0uZfOye8LYFUb5GJ1Y="
@@ -30856,6 +32167,16 @@ license = [
 ]
 homepage = "https://github.com/soliprem/unibo-thesis-template"
 
+[simple-unimi-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/simple-unimi-thesis-0.1.1.tar.gz"
+hash = "sha256-h0CcR+clENTBbDKKv0EsWQ8AAEnWpp+mBurEv2IxRgU="
+typstDeps = []
+description = "Unofficial thesis template for Università Statale degli Studi di Milano"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/Template-Tesi-UniMi"
+
 [simple-unimi-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/simple-unimi-thesis-0.1.0.tar.gz"
 hash = "sha256-Wx/unndXVOQVl4JHMejOpdCicB7ZWaCkAfuYDSn0XVc="
@@ -30945,6 +32266,20 @@ license = [
     "MIT",
 ]
 
+[simply-ysu-touying."0.1.0"]
+url = "https://packages.typst.org/preview/simply-ysu-touying-0.1.0.tar.gz"
+hash = "sha256-5fNP2RDAhfya/kryEYPin5Og/zwgZAz6Jgy27cuSJjE="
+typstDeps = [
+    "cuti_0_4_0",
+    "touying_0_6_3",
+]
+description = "Yanshan University slides with Touying"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/bahayonghang/simply-ysu-touying"
+
 [sitdown."1.0.0"]
 url = "https://packages.typst.org/preview/sitdown-1.0.0.tar.gz"
 hash = "sha256-gNc2kGPCsSt7jHFDqAt4WQXtd1BSNLpXdAtrO5JxKek="
@@ -31004,6 +32339,26 @@ license = [
     "Unlicense",
 ]
 
+[slipst."0.3.0"]
+url = "https://packages.typst.org/preview/slipst-0.3.0.tar.gz"
+hash = "sha256-3cquIl8/xZ2w81RO2HpD6Lx9QHvghd02Wq92nrOGkq8="
+typstDeps = []
+description = "A new paradigm for presentations, inspired by slipshow"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Wybxc/slipst"
+
+[slipst."0.2.1"]
+url = "https://packages.typst.org/preview/slipst-0.2.1.tar.gz"
+hash = "sha256-OrTsegBM4wh8IJwiOJzT4xTnqLrSWHeh4nCfpUHLetc="
+typstDeps = []
+description = "A new paradigm for presentations, inspired by slipshow"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Wybxc/slipst"
+
 [slipst."0.2.0"]
 url = "https://packages.typst.org/preview/slipst-0.2.0.tar.gz"
 hash = "sha256-FfcO9QPW9/rU+lCjHhX0BTApbRGWDCtX6/PSpfYyj3c="
@@ -31176,6 +32531,16 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[solo-lu-df."1.1.2"]
+url = "https://packages.typst.org/preview/solo-lu-df-1.1.2.tar.gz"
+hash = "sha256-wOj28KaUxwRExEr2utFWsBTpcd/keTZVnzzvWl/VR6w="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
 [solo-lu-df."1.1.1"]
 url = "https://packages.typst.org/preview/solo-lu-df-1.1.1.tar.gz"
 hash = "sha256-xNxwn2UktI5UfLx0eCFntjdsl94mfML81CmAreHF9kU="
@@ -31637,6 +33002,16 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-stack-pointer"
 
+[starry-ulfg."0.2.0"]
+url = "https://packages.typst.org/preview/starry-ulfg-0.2.0.tar.gz"
+hash = "sha256-8526Y+PnNM2eRYEpkO/0w+TfxuZOgMUEoa4H4AATH+4="
+typstDeps = []
+description = "Unofficial ULFG thesis and reports"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Sydiepus/starry-ulfg"
+
 [starry-ulfg."0.1.0"]
 url = "https://packages.typst.org/preview/starry-ulfg-0.1.0.tar.gz"
 hash = "sha256-2QMqvJ3yKsmh+T1jac3DxQOjuHcD2nTdNRuILpOJGes="
@@ -31881,6 +33256,16 @@ license = [
 ]
 homepage = "https://github.com/shunichironomura/iac-typst-template"
 
+[stellar-springer-nature."0.1.0"]
+url = "https://packages.typst.org/preview/stellar-springer-nature-0.1.0.tar.gz"
+hash = "sha256-sdDB4yevGckfIyRi+QZJgfB9OvkJc/ZExmUiyStxZ9Q="
+typstDeps = []
+description = "Springer Nature journal article submission (sn-jnl class"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sharifhsn/stellar-springer-nature"
+
 [stonewall."0.2.0"]
 url = "https://packages.typst.org/preview/stonewall-0.2.0.tar.gz"
 hash = "sha256-Xyjl2qjhs1Vy2i7YYbKTgUtYa915Nk0zv12kWS2bmcs="
@@ -32627,6 +34012,16 @@ license = [
 ]
 homepage = "https://codeberg.org/innocent_zero/typst-resume"
 
+[symbolist."0.1.0"]
+url = "https://packages.typst.org/preview/symbolist-0.1.0.tar.gz"
+hash = "sha256-Mw70mjb7Rg4s5YYcAVMipHPEh6HiVn/OxwCCcgVaP74="
+typstDeps = []
+description = "A Typst package for creating a list of symbols"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fredericjs/symbolist"
+
 [symbolx."1.1.0"]
 url = "https://packages.typst.org/preview/symbolx-1.1.0.tar.gz"
 hash = "sha256-nimmvAlHLSmHehhe6u1mGTLmGSIQdycrRgRg6Y1wNAA="
@@ -32779,6 +34174,19 @@ license = [
 ]
 homepage = "https://github.com/typst-community/tabbyterms"
 
+[tableau-icons."0.340.0"]
+url = "https://packages.typst.org/preview/tableau-icons-0.340.0.tar.gz"
+hash = "sha256-3GZCtyn8uSBAfMvX9vrAZd2oFUK5fTOi8YTGRg8UcPo="
+typstDeps = [
+    "shadowed_0_3_0",
+    "tidy_0_4_3",
+]
+description = "Tabler.io Icons v3.40.0 for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/joelvonrotz/tableau-icons"
+
 [tableau-icons."0.336.0"]
 url = "https://packages.typst.org/preview/tableau-icons-0.336.0.tar.gz"
 hash = "sha256-SDOrMCUKqN400lgK3ufziwBqa5ri1jGUuZSeekVjSlI="
@@ -33169,6 +34577,19 @@ license = [
 ]
 homepage = "https://github.com/maxcrees/tbl.typ"
 
+[tblr."0.5.0"]
+url = "https://packages.typst.org/preview/tblr-0.5.0.tar.gz"
+hash = "sha256-Ps6KkBVxK6pyXiDd8st1Ecfbf2btuQgBIkdwFwKbX3o="
+typstDeps = [
+    "pillar_0_3_3",
+    "rowmantic_0_5_0",
+]
+description = "Table generation and alignment helpers inspired by LaTeX's Tabularray package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tshort/tblr"
+
 [tblr."0.4.4"]
 url = "https://packages.typst.org/preview/tblr-0.4.4.tar.gz"
 hash = "sha256-Q8PFFnvFY64FWwZC+oIwfZ7XlJ2UfN1FD1WdjZ49Uls="
@@ -33571,6 +34992,19 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/text-dirr"
 
+[tfgei."0.1.1"]
+url = "https://packages.typst.org/preview/tfgei-0.1.1.tar.gz"
+hash = "sha256-Nk6JvmcFqpEMUGjyVOr6S6Pw4H0mT/YTWl3mpK+wG+s="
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
 [tfgei."0.1.0"]
 url = "https://packages.typst.org/preview/tfgei-0.1.0.tar.gz"
 hash = "sha256-1XIxfhmV0qSypxkVwGl1JlKEjlhSZ1QXRu/lrMgpgzA="
@@ -33584,6 +35018,22 @@ license = [
 ]
 homepage = "https://github.com/Kioraga/TFGEI"
 
+[tfguf."0.0.4"]
+url = "https://packages.typst.org/preview/tfguf-0.0.4.tar.gz"
+hash = "sha256-G600td0sfhO1cUGhRchZMiU3yPnNV9xi4QX+rfD/T2s="
+typstDeps = [
+    "mmdr_0_2_1",
+    "physica_0_9_8",
+    "t4t_0_4_3",
+    "tablem_0_3_0",
+    "unify_0_7_1",
+]
+description = "Plantilla para hacer TFGs en el Grado en Física de UNIR"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pammacdotnet/TFGUF"
+
 [tfguf."0.0.3"]
 url = "https://packages.typst.org/preview/tfguf-0.0.3.tar.gz"
 hash = "sha256-37IYtyMv3zqpZBB08Ywb+7EUGsKMjQu9rrdmQA+LY5k="
@@ -33620,6 +35070,22 @@ license = [
 ]
 homepage = "https://github.com/pammacdotnet/TFGUF"
 
+[tgm-hit-protocol."0.2.1"]
+url = "https://packages.typst.org/preview/tgm-hit-protocol-0.2.1.tar.gz"
+hash = "sha256-zE7PTjT3puLgWAu86DQDfNkAPlY+HBK7WtqhO/Ok53Y="
+typstDeps = [
+    "ccicons_1_0_1",
+    "datify_1_0_1",
+    "glossarium_0_5_9",
+    "linguify_0_5_0",
+    "outrageous_0_4_1",
+]
+description = "Protocol template for students of the HIT department at TGM Wien"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TGM-HIT/typst-protocol"
+
 [tgm-hit-protocol."0.2.0"]
 url = "https://packages.typst.org/preview/tgm-hit-protocol-0.2.0.tar.gz"
 hash = "sha256-PHqRBHmZrfY70B7GEI41OSJTPauFYf/btQk/CdJLK40="
@@ -33781,6 +35247,16 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-diploma-thesis"
 
+[theofig."0.2.0"]
+url = "https://packages.typst.org/preview/theofig-0.2.0.tar.gz"
+hash = "sha256-Pv8ZdE6J7dGg+fhTticgMm5mimi9qWTtVad04Uz05rI="
+typstDeps = []
+description = "Simple theorem environments based on std.figure"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Danila-Bain/typst-theorems"
+
 [theofig."0.1.0"]
 url = "https://packages.typst.org/preview/theofig-0.1.0.tar.gz"
 hash = "sha256-0++2dHCCoJGyw5XAjZLBwsP0z+LNrZQBuztSlXtmclA="
@@ -33841,6 +35317,19 @@ license = [
 ]
 homepage = "https://github.com/nleanba/typst-theoretic"
 
+[theorion."0.5.0"]
+url = "https://packages.typst.org/preview/theorion-0.5.0.tar.gz"
+hash = "sha256-noK5xvxOL7KSAVUA6TPjdb+gOlxdys2Hac4UTKviLEM="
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
 [theorion."0.4.1"]
 url = "https://packages.typst.org/preview/theorion-0.4.1.tar.gz"
 hash = "sha256-Kqa1mPUAuS4XGx6F4jc+EuBAK3lOouEDksPRWBYGFD0="
@@ -34058,6 +35547,16 @@ license = [
 ]
 homepage = "https://github.com/Jzzzi/slide-thu"
 
+[tiago."0.1.0"]
+url = "https://packages.typst.org/preview/tiago-0.1.0.tar.gz"
+hash = "sha256-6O4OFTacDz3o3G/tkrkREgMZ7ktIqge4XjJyQzVIVHU="
+typstDeps = []
+description = "Draw diagrams in Typst via Diago, a D2 implementation in MoonBit"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/OverflowCat/tiago"
+
 [tiaoma."0.3.0"]
 url = "https://packages.typst.org/preview/tiaoma-0.3.0.tar.gz"
 hash = "sha256-xhVlYXBXisOzx2/R+fPNtCwEY/QoQXt071Q3m+qUHms="
@@ -34366,6 +35865,16 @@ license = [
 ]
 homepage = "https://github.com/bastienvoirin/tierpist"
 
+[timble."1.0.0"]
+url = "https://packages.typst.org/preview/timble-1.0.0.tar.gz"
+hash = "sha256-EcNRvyJW3QY6KF91ftFLSpigeVZXTFySa/isVhEzx0M="
+typstDeps = []
+description = "Draw and style precise time tables with ease"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/timble"
+
 [timeliney."0.4.0"]
 url = "https://packages.typst.org/preview/timeliney-0.4.0.tar.gz"
 hash = "sha256-atAcyhjup40j1YQgVE80wk3FNbTS5oxovEDz56yb+pQ="
@@ -34551,6 +36060,45 @@ license = [
     "MIT",
 ]
 
+[tntt."0.5.2"]
+url = "https://packages.typst.org/preview/tntt-0.5.2.tar.gz"
+hash = "sha256-PotjX2L4s5cfVD3xFyqYUpXxVYbACKLad2Mc6XO3Cfs="
+typstDeps = [
+    "cuti_0_4_0",
+    "lovelace_0_3_0",
+]
+description = "Tntt is Not an official Typst Thesis Template for Tsinghua university (THU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
+[tntt."0.5.1"]
+url = "https://packages.typst.org/preview/tntt-0.5.1.tar.gz"
+hash = "sha256-xcPAogWsNCgym2ag87z877/K0zyXN4IkvdxuxxOVI88="
+typstDeps = [
+    "cuti_0_4_0",
+    "lovelace_0_3_0",
+]
+description = "Tntt is Not an official Typst Thesis Template for Tsinghua university (THU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
+[tntt."0.5.0"]
+url = "https://packages.typst.org/preview/tntt-0.5.0.tar.gz"
+hash = "sha256-DlE1Ts/biJYeMX3MPqA2gkRy8HL7GTaPyxkj4mOn2FY="
+typstDeps = [
+    "cuti_0_4_0",
+    "lovelace_0_3_0",
+]
+description = "Tntt is Not an official Typst Thesis Template for Tsinghua university (THU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
 [tntt."0.4.1"]
 url = "https://packages.typst.org/preview/tntt-0.4.1.tar.gz"
 hash = "sha256-c1sheek5n7fHrPhqWi0HGoOVuftOKr210+fRTs1tjXo="
@@ -34779,6 +36327,16 @@ license = [
 ]
 homepage = "https://codeberg.org/jianweicheong/toffee-tufte"
 
+[tonguetoquill-usaf-memo."2.0.0"]
+url = "https://packages.typst.org/preview/tonguetoquill-usaf-memo-2.0.0.tar.gz"
+hash = "sha256-2NF+Zf3WU4AW5nCJCYwFbrJAMT476GgjofuxyrZDfdQ="
+typstDeps = []
+description = "Typeset memos that are fully compliant with AFH 33-337 'The Tongue and Quill"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nibsbin/tonguetoquill-usaf-memo"
+
 [tonguetoquill-usaf-memo."1.0.0"]
 url = "https://packages.typst.org/preview/tonguetoquill-usaf-memo-1.0.0.tar.gz"
 hash = "sha256-mkwig3bJOc9vrJyLOC78yXp+Pez6G6Nyw2RVZbSav6Y="
@@ -34841,6 +36399,21 @@ license = [
 ]
 homepage = "https://codeberg.org/a5s/toot"
 
+[touying."0.7.0"]
+url = "https://packages.typst.org/preview/touying-0.7.0.tar.gz"
+hash = "sha256-t4LnzU+reUaYCwMDS1iQdk3JhORomGRe9ByOxTHupHY="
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
 [touying."0.6.3"]
 url = "https://packages.typst.org/preview/touying-0.6.3.tar.gz"
 hash = "sha256-DQpa2oVNd4AvvWOzJOWJSTrLVa3kDzrlouD59TNtJkM="
@@ -35118,6 +36691,18 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-aqua."0.7.0"]
+url = "https://packages.typst.org/preview/touying-aqua-0.7.0.tar.gz"
+hash = "sha256-fBF3H0ozQSmUKXQj8QXOiwVumWXia29cNNV0PURoaas="
+typstDeps = [
+    "touying_0_7_0",
+]
+description = "A powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying-aqua."0.6.3"]
 url = "https://packages.typst.org/preview/touying-aqua-0.6.3.tar.gz"
 hash = "sha256-aFYr32ubFUVMQXnDOQqrizkAqGd2bz+oyerKT/9doOs="
@@ -35377,6 +36962,21 @@ license = [
 ]
 homepage = "https://github.com/RaVincentHuang/touying-dids"
 
+[touying-endfield."0.1.1"]
+url = "https://packages.typst.org/preview/touying-endfield-0.1.1.tar.gz"
+hash = "sha256-8Q52a2ThW06+8Dow3zEcdjaysllAG/ypxvOa6GOIrZE="
+typstDeps = [
+    "numbly_0_1_0",
+    "sicons_16_0_0",
+    "touying_0_6_3",
+    "zh-kit_0_1_0",
+]
+description = "Touying presentation theme inspired by Arknights: Endfield"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leostudiooo/typst-touying-theme-endfield"
+
 [touying-endfield."0.1.0"]
 url = "https://packages.typst.org/preview/touying-endfield-0.1.0.tar.gz"
 hash = "sha256-kcR9/S0EfbWCsUTHItb3sP+wP9YrmN5KzgKlTeu3WV8="
@@ -35441,6 +37041,19 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_FLOW"
 
+[touying-greyc-ambrosia."0.1.0"]
+url = "https://packages.typst.org/preview/touying-greyc-ambrosia-0.1.0.tar.gz"
+hash = "sha256-5EFYOMxzJJdwiUatoK+/PNJ8HIeKnQ3QXZfazItExK4="
+typstDeps = [
+    "numbly_0_1_0",
+    "touying_0_6_2",
+]
+description = "Touying unofficial theme for the GREYC laboratory at University Caen Normandy, France"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/inspiros/touying-greyc-ambrosia"
+
 [touying-htwk-stripes."1.0.0"]
 url = "https://packages.typst.org/preview/touying-htwk-stripes-1.0.0.tar.gz"
 hash = "sha256-1Q23yIUtmfgA6Q62xIHCcZLsPUE85V/vvRbI+FJ2FNg="
@@ -35588,6 +37201,20 @@ license = [
 ]
 homepage = "https://github.com/kazuyanagimoto/quarto-clean-typst"
 
+[touying-quick."0.4.1"]
+url = "https://packages.typst.org/preview/touying-quick-0.4.1.tar.gz"
+hash = "sha256-NcGth1yAhjdpyBaFZb89QQAdweCVPL2z7GCgMRGiSbE="
+typstDeps = [
+    "codly_1_3_0",
+    "theorion_0_5_0",
+    "touying_0_6_3",
+]
+description = "A quick-start template based on touying for academic reports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/touying-quick.git"
+
 [touying-quick."0.4.0"]
 url = "https://packages.typst.org/preview/touying-quick-0.4.0.tar.gz"
 hash = "sha256-2u2pqM5aITpqsv/QkTzp8CRrMw2XtZ93+cY5Z9TYYrA="
@@ -35960,6 +37587,20 @@ license = [
 ]
 homepage = "https://github.com/spidersouris/touying-unistra-pristine"
 
+[touying-wave-hhu."0.2.0"]
+url = "https://packages.typst.org/preview/touying-wave-hhu-0.2.0.tar.gz"
+hash = "sha256-Ng3+kkw/MN+UOkoJLQ8cddEhsdkGtJhIXkw4VDIefow="
+typstDeps = [
+    "iconic-salmon-fa_1_1_0",
+    "showybox_2_0_4",
+    "touying_0_6_3",
+]
+description = "Touying Slide Theme for Hohai University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPDell/touying-wave-hhu"
+
 [touying-wave-hhu."0.1.0"]
 url = "https://packages.typst.org/preview/touying-wave-hhu-0.1.0.tar.gz"
 hash = "sha256-AqUTvD1lD2ByEEsKZfTLEnNvKwSUFbqZM5iupS8BQ8E="
@@ -36308,6 +37949,19 @@ license = [
 ]
 homepage = "https://github.com/jomaway/typst-teacher-templates"
 
+[ttt-utils."0.2.0"]
+url = "https://packages.typst.org/preview/ttt-utils-0.2.0.tar.gz"
+hash = "sha256-FIBImdGulKmjyttWu5rM/reDgkUgYEI9lsBahLbykD8="
+typstDeps = [
+    "suiji_0_5_1",
+    "valkyrie_0_2_2",
+]
+description = "A collection of tools to make a teachers life easier"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-teacher-templates"
+
 [ttt-utils."0.1.4"]
 url = "https://packages.typst.org/preview/ttt-utils-0.1.4.tar.gz"
 hash = "sha256-cB/uCFCu/Zo5dyEbtuARs7YzdETXIRAxfu+jc0PV8aI="
@@ -36425,6 +38079,21 @@ license = [
     "MIT",
 ]
 
+[tufted."0.1.1"]
+url = "https://packages.typst.org/preview/tufted-0.1.1.tar.gz"
+hash = "sha256-/5Ok9zmLPB1n8AmtShtE8TdduGWMFkvWs+3C7fvOTx8="
+typstDeps = [
+    "citegeist_0_2_2",
+    "cmarker_0_1_8",
+    "lilaq_0_6_0",
+    "mitex_0_2_6",
+]
+description = "Responsive web layout with wide margins, elegant sidenotes, and restrained typography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/vsheg/tufted"
+
 [tufted."0.1.0"]
 url = "https://packages.typst.org/preview/tufted-0.1.0.tar.gz"
 hash = "sha256-BcSO41/udgeklcgPfSR0iQYlC9doyRAaEbCgoM06FyM="
@@ -36683,6 +38352,19 @@ license = [
 ]
 homepage = "https://github.com/QuantumRange/twig"
 
+[twilight-book."0.1.8"]
+url = "https://packages.typst.org/preview/twilight-book-0.1.8.tar.gz"
+hash = "sha256-MPM4vuCaTA+tAEEOOx2cuLcBc84QsD00zc1tuSP0YaE="
+typstDeps = [
+    "one-liner_0_2_0",
+    "twilight-book_0_1_6",
+]
+description = "Provide numerous light and dark themes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CrossDark/TwilightBook/"
+
 [twilight-book."0.1.6"]
 url = "https://packages.typst.org/preview/twilight-book-0.1.6.tar.gz"
 hash = "sha256-40l9GWIXZaVpb/HNUc6Qlct4p6pm/oZDE7A+cxnkQ4Q="
@@ -36747,6 +38429,16 @@ license = [
 ]
 homepage = "https://github.com/sgomezsal/typ2anki"
 
+[typcas."0.2.1"]
+url = "https://packages.typst.org/preview/typcas-0.2.1.tar.gz"
+hash = "sha256-LETXer/gauB+dgLWHeKMJcwsUcFrBaromCaVl6t/4gY="
+typstDeps = []
+description = "Task-centric symbolic CAS for Typst with steps and domain metadata"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sihooleebd/typCAS"
+
 [typcas."0.1.0"]
 url = "https://packages.typst.org/preview/typcas-0.1.0.tar.gz"
 hash = "sha256-euejP/mp0sOtM9vKPaqITqXAZ4aj2yx/mIX8DkPWffM="
@@ -37056,6 +38748,16 @@ license = [
 ]
 homepage = "https://github.com/Typsium/typsium-atomic"
 
+[typsium-ghs."0.1.1"]
+url = "https://packages.typst.org/preview/typsium-ghs-0.1.1.tar.gz"
+hash = "sha256-P87Rqy0yj7+QIisDxWqY7PagKC8/stWfspl7IOe4xZg="
+typstDeps = []
+description = "Display and format Hazard & Precautionary statements and GHS pictograms in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/typsium-ghs"
+
 [typsium-ghs."0.1.0"]
 url = "https://packages.typst.org/preview/typsium-ghs-0.1.0.tar.gz"
 hash = "sha256-TLMDZEs899q4NeMxssgpfudPLbUClXeo5HA1fimtX8E="
@@ -37176,6 +38878,16 @@ license = [
 ]
 homepage = "https://github.com/manjavacas/typslides"
 
+[typsqlite."0.1.0"]
+url = "https://packages.typst.org/preview/typsqlite-0.1.0.tar.gz"
+hash = "sha256-nRKKnDSiajdRjZyNNFAblPWGL0N87WmNL/iLzcDhWSA="
+typstDeps = []
+description = "Query SQLite databases at compile time"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/jrossi/typst-wasm-sqlite"
+
 [typsy."0.2.2"]
 url = "https://packages.typst.org/preview/typsy-0.2.2.tar.gz"
 hash = "sha256-tv+DWBqgSU6VfZPnO7GPg02bZLTG/QIr9cMxMLUUiL8="
@@ -37342,6 +39054,21 @@ license = [
 ]
 homepage = "https://github.com/angelonazzaro/typxidian"
 
+[uastw-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/uastw-thesis-0.1.0.tar.gz"
+hash = "sha256-OSB1L2Y2+f1qFKig4HdRJhfBWQHbZVF5dHrG9j1f9R4="
+typstDeps = [
+    "codly_1_3_0",
+    "fletcher_0_5_8",
+    "gentle-clues_1_3_1",
+    "in-dexter_0_7_2",
+]
+description = "Typst template for bachelor and master thesis at UAS Technikum Wien"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/mhorauer/typst-packages"
+
 [ucpc-solutions."0.1.1"]
 url = "https://packages.typst.org/preview/ucpc-solutions-0.1.1.tar.gz"
 hash = "sha256-7zHpbpKm0aUQ2UeOqUMG4ZayEmcHG9bYi6+5elZHaXk="
@@ -37362,6 +39089,19 @@ license = [
 ]
 homepage = "https://github.com/ShapeLayer/ucpc-solutions__typst"
 
+[ucph-nielsine-touying."0.1.3"]
+url = "https://packages.typst.org/preview/ucph-nielsine-touying-0.1.3.tar.gz"
+hash = "sha256-rq9j2T/CZ8dG0kKw+gbZbzffeHY2msVScC94JD8hpiE="
+typstDeps = [
+    "theorion_0_5_0",
+    "touying_0_6_3",
+]
+description = "Slide template built on Touying for the University of Copenhagen"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jorgenhost/ucph-nielsine-touying"
+
 [ucph-nielsine-touying."0.1.2"]
 url = "https://packages.typst.org/preview/ucph-nielsine-touying-0.1.2.tar.gz"
 hash = "sha256-ElidoO/ZHhj1Qr/QT5omgPB+FMYN1d81UzY0mBz7Ok8="
@@ -37400,6 +39140,26 @@ license = [
 ]
 homepage = "https://github.com/jorgenhost/ucph-nielsine-touying"
 
+[ufpr-unofficial."2022.1.0"]
+url = "https://packages.typst.org/preview/ufpr-unofficial-2022.1.0.tar.gz"
+hash = "sha256-2KX4g+17pfzxEg9DJiQKnpmn+C8fzYvjvg4vv+UWbf0="
+typstDeps = []
+description = "An unofficial Typst template for academic work following ABNT standards, designed for UFPR students"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/chrispdobb/ufpr-unofficial"
+
+[ufpr-unofficial."2022.0.0"]
+url = "https://packages.typst.org/preview/ufpr-unofficial-2022.0.0.tar.gz"
+hash = "sha256-cYi7BQS5cD2qxWiDNMLhL86p1rJXaBhYVsa5pv2+Kpc="
+typstDeps = []
+description = "An unofficial Typst template for academic work following ABNT standards, designed for UFPR students"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/chrispdobb/ufpr-unofficial"
+
 [ufscholar."0.2.0"]
 url = "https://packages.typst.org/preview/ufscholar-0.2.0.tar.gz"
 hash = "sha256-LqPG8m7gsKNC0AfXXy2ahd/6yxPhLPdIKgsDtks57ng="
@@ -37525,6 +39285,18 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/unichar"
 
+[unidep."0.1.1"]
+url = "https://packages.typst.org/preview/unidep-0.1.1.tar.gz"
+hash = "sha256-CiVBJNspKQ0JoQaiP6CmLKxT8uD1rAXXpykq1+LKkqA="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render beautiful, customizable Universal Dependencies (CoNLL-U) dependency trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/unidep"
+
 [unidep."0.1.0"]
 url = "https://packages.typst.org/preview/unidep-0.1.0.tar.gz"
 hash = "sha256-hynFigkXN5HkFMBBmOOw/qBtR451XC7ru0W4Tl6SVaE="
@@ -37979,6 +39751,16 @@ license = [
 ]
 homepage = "https://github.com/TomVer99/FHICT-typst-template"
 
+[unofficial-fhs-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-fhs-thesis-0.1.0.tar.gz"
+hash = "sha256-o3xn1M0TXySAzdWIVtoD5iDKlYdJhuq9eRNS2Mf1peg="
+typstDeps = []
+description = "Projects and BA/MA thesis FH Salzburg"
+license = [
+    "MIT",
+]
+homepage = "https://its-git.fh-salzburg.ac.at/fhs46581/fhs-its-thesis-typst"
+
 [unofficial-fontys-paper-template."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-fontys-paper-template-0.1.0.tar.gz"
 hash = "sha256-Om8rgOfWADg2tV36qv+PonSZWPBbpCjNw0y7hGobVQU="
@@ -38149,6 +39931,32 @@ license = [
 ]
 homepage = "https://github.com/GrooveWJH/unofficial-sdu-thesis"
 
+[unofficial-sorbonne-presentation."0.3.1"]
+url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.3.1.tar.gz"
+hash = "sha256-S/bw84D3/Kv9WKSsiC9tZdYmwQRSA8U/JYoF5IU1C7k="
+typstDeps = [
+    "cetz_0_4_2",
+    "navigator_0_1_3",
+    "presentate_0_2_5",
+]
+description = "A unofficial structured presentation theme for Sorbonne University and IPLESP, based on presentate and navigator"
+license = [
+    "MIT",
+]
+
+[unofficial-sorbonne-presentation."0.3.0"]
+url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.3.0.tar.gz"
+hash = "sha256-1JIspoa4v2QLQ6PGJYO57m/SX9QbxgjlsmCFSw1/+W4="
+typstDeps = [
+    "cetz_0_4_2",
+    "navigator_0_1_3",
+    "presentate_0_2_5",
+]
+description = "A unofficial structured presentation theme for Sorbonne University and IPLESP, based on presentate and navigator"
+license = [
+    "MIT",
+]
+
 [unofficial-sorbonne-presentation."0.2.0"]
 url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.2.0.tar.gz"
 hash = "sha256-nscZhrPYuWklaL+U+ED68ZngFbUfNb0th8PSaFVNLDE="
@@ -38419,6 +40227,18 @@ license = [
 ]
 homepage = "https://codeberg.org/Kuchenmampfer/upb-corporate-design-slides"
 
+[upsetter."0.1.0"]
+url = "https://packages.typst.org/preview/upsetter-0.1.0.tar.gz"
+hash = "sha256-PndFbjLaL22xt187EGvYOBqaRRERYHr5iABhQlFsyLU="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render set intersections using UpSet plots"
+license = [
+    "BSD-2-Clause",
+]
+homepage = "https://github.com/goll72/upsetter"
+
 [use-academicons."0.1.0"]
 url = "https://packages.typst.org/preview/use-academicons-0.1.0.tar.gz"
 hash = "sha256-AoXb2XZQvfZIKXRidR+tT1Iv6pPxog1x1cZOHGz8f8s="
@@ -38429,6 +40249,36 @@ license = [
 ]
 homepage = "https://github.com/bpkleer/typst-academicons"
 
+[use-tabler-icons."0.20.0"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.20.0.tar.gz"
+hash = "sha256-bMtfaZKgNm9Te+wMlut1EPhhWz1ID4tP528SlQlfmmo="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
+[use-tabler-icons."0.19.1"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.19.1.tar.gz"
+hash = "sha256-tC7EMoe8t7AIiKlC4usl7Rlt82hmR6uCBDyTDqp97zk="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
+[use-tabler-icons."0.19.0"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.19.0.tar.gz"
+hash = "sha256-n5s6WVbNi4GBEr52+fiPwoz1YZshy5X3cJ1hDupUNUc="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
 [use-tabler-icons."0.18.0"]
 url = "https://packages.typst.org/preview/use-tabler-icons-0.18.0.tar.gz"
 hash = "sha256-DttcLEUWUQRVC7ClBoJ4EWibBHEStl5V1ODr7JGqZFw="
@@ -38769,6 +40619,18 @@ license = [
 ]
 homepage = "https://git.ortolo.eu/typst-varioref.git/"
 
+[vartable."0.2.4"]
+url = "https://packages.typst.org/preview/vartable-0.2.4.tar.gz"
+hash = "sha256-a8oIka2nsN1bULicxgBlEJ9WHBDCqJEtGQLUPwxtnlk="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A simple package to make variation table"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Le-foucheur/Typst-VarTable"
+
 [vartable."0.2.3"]
 url = "https://packages.typst.org/preview/vartable-0.2.3.tar.gz"
 hash = "sha256-ywR3RoomMM2YTwZsQOLetX1g5VzZGdlj+27pBV+wTpo="
@@ -39113,6 +40975,27 @@ license = [
 ]
 homepage = "https://github.com/sasetz/fiit_template"
 
+[visillos-excelencia."0.1.0"]
+url = "https://packages.typst.org/preview/visillos-excelencia-0.1.0.tar.gz"
+hash = "sha256-Ss3aNOfvXp1+ucT4ZefUi1RE8HyL9+h/ux0qfWMz8/E="
+typstDeps = [
+    "lilaq_0_6_0",
+]
+description = "Unofficial template for Excellence Baccalaureate projects at IES Carmen Martín Gaite (Spain) // Plantilla para los proyectos del Bachillerato de Excelencia del IES Carmen Martín Gaite"
+license = [
+    "MIT",
+]
+
+[vitis."0.1.0"]
+url = "https://packages.typst.org/preview/vitis-0.1.0.tar.gz"
+hash = "sha256-44WkcIdGcxy/EsrknhCxwN2Q0sX9vjAqbqCCw9WuB70="
+typstDeps = []
+description = "An automatic organizer for beautiful line breaking in scripts without whitespace word separators"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/3w36zj6/typst-vitis"
+
 [vlna."0.1.1"]
 url = "https://packages.typst.org/preview/vlna-0.1.1.tar.gz"
 hash = "sha256-g26sPFG6Jb92aI657KAW1sbgaCZzKqUMiCqvha1CdcU="
@@ -39701,6 +41584,16 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/xodec"
 
+[xyznote."0.5.0"]
+url = "https://packages.typst.org/preview/xyznote-0.5.0.tar.gz"
+hash = "sha256-hllDryRqz/+mPneS/lovEaQUNJd8sGUaXMv6P7LsIsQ="
+typstDeps = []
+description = "Simple and Functional Typst Note Template"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/wardenxyz/xyznote"
+
 [xyznote."0.4.0"]
 url = "https://packages.typst.org/preview/xyznote-0.4.0.tar.gz"
 hash = "sha256-XTTZF60IxFdXkd3O9qMvR01PkNjgqLmRPVfYJNIP2ZY="
@@ -40153,6 +42046,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.3.0"]
+url = "https://packages.typst.org/preview/zen-zine-0.3.0.tar.gz"
+hash = "sha256-dfYg9l75BqJZ75KXQ7sy7pTmU0bwsLyCfsDdCFjfs0Y="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tomeichlersmith/zen-zine"
+
 [zen-zine."0.2.1"]
 url = "https://packages.typst.org/preview/zen-zine-0.2.1.tar.gz"
 hash = "sha256-gUDurcALP9Yv3AvqhYJ2tsjfDrc2w6ObjxjvvSRx6ww="
