From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-03-11
Date: Wed, 11 Mar 2026 00:39:13 +0000
Message-ID: <498682.patch.53fac5b386f3@nixpkgs.nixlore.dev>
In-Reply-To: <498682@nixpkgs.nixlore.dev>
References: <498682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498682/commits/53fac5b386f39ed5b6ffd2f85f3c048f2cbf12c4
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match the Typst Universe as of 2026-03-11, at commit df00004d553f9a20c023723db13843793064926c.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages Data source: typst/packages@df00004.
- Nixpkgs Upstream reference: NixOS/nixpkgs@e57ea99
---
 .../typst/typst-packages-from-universe.toml   | 1784 ++++++++++++++++-
 1 file changed, 1674 insertions(+), 110 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 4b4051304c5c..e3a74d54f99c 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -104,6 +104,30 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/ifacconf-typst"
 
+[abntyp."0.1.2"]
+url = "https://packages.typst.org/preview/abntyp-0.1.2.tar.gz"
+hash = "sha256-XYE32895uZmhaW14I5b3wAQRUE/oQiZpaOAbE69wUt8="
+typstDeps = [
+    "touying_0_6_2",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
+[abntyp."0.1.0"]
+url = "https://packages.typst.org/preview/abntyp-0.1.0.tar.gz"
+hash = "sha256-ueo5sy8zqlte5N50dKhXAvnjNBfHMRgJ0y6kY6uHm3A="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "Format academic documents following Brazilian ABNT standards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/abntyp"
+
 [abyss-book."0.2.9"]
 url = "https://packages.typst.org/preview/abyss-book-0.2.9.tar.gz"
 hash = "sha256-mBsXJ5sW4w4UMpOS812ZQcz/DUoNEPLKx7H95tXiNoU="
@@ -116,6 +140,18 @@ license = [
 ]
 homepage = "https://github.com/CrossDark/AbyssBook"
 
+[academi-notes-gr."0.1.0"]
+url = "https://packages.typst.org/preview/academi-notes-gr-0.1.0.tar.gz"
+hash = "sha256-LtsoJoZyinS/lPkVvfmj5oM35C66eBlQFlFV9qTzl7A="
+typstDeps = [
+    "fontawesome_0_5_0",
+]
+description = "Notes and academic papers for University of Granada students"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Miguevrgo/Typst-template-ugr"
+
 [academic-alt."0.1.0"]
 url = "https://packages.typst.org/preview/academic-alt-0.1.0.tar.gz"
 hash = "sha256-dxm2Mjwm3t+W593lg1JOZfACz/nwYx0kr7VhAFfN/o0="
@@ -162,6 +198,18 @@ license = [
 ]
 homepage = "https://github.com/roaldarbol/academicv"
 
+[acadennial-cv."0.1.0"]
+url = "https://packages.typst.org/preview/acadennial-cv-0.1.0.tar.gz"
+hash = "sha256-lf7E5/IhGYnvZVJve0vGXJmPqzVCaUJOtfyPrQZ7xWk="
+typstDeps = [
+    "scienceicons_0_1_0",
+]
+description = "A professional, lifelong (perennial) academic CV template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/whliao5am/acadennial-cv-typst-template"
+
 [accelerated-jacow."0.14.0"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.14.0.tar.gz"
 hash = "sha256-Lq9oWMItaB25qqDZiukAOJTCz/kpkci10JE8NN4Deas="
@@ -194,22 +242,6 @@ license = [
 ]
 homepage = "https://github.com/eltos/accelerated-jacow/"
 
-[accelerated-jacow."0.1.3"]
-url = "https://packages.typst.org/preview/accelerated-jacow-0.1.3.tar.gz"
-hash = "sha256-rdamQ3duwAyaQNJqdZ7QdOJ22fTs5l0aSVu5Ykv78bQ="
-typstDeps = [
-    "glossy_0_7_0",
-    "lilaq_0_1_0",
-    "physica_0_9_5",
-    "unify_0_7_1",
-]
-description = "Paper template for conference proceedings in accelerator physics"
-license = [
-    "GPL-3.0-only",
-    "MIT-0",
-]
-homepage = "https://github.com/eltos/accelerated-jacow/"
-
 [accelerated-jacow."0.1.2"]
 url = "https://packages.typst.org/preview/accelerated-jacow-0.1.2.tar.gz"
 hash = "sha256-juQdPIDbJ6goVgn4HqgHp8gw+Ztx6QBjTo24jh6P3iw="
@@ -536,6 +568,26 @@ license = [
 ]
 homepage = "https://github.com/tristanduncombe/aero-navigator"
 
+[agregyst."1.1.1"]
+url = "https://packages.typst.org/preview/agregyst-1.1.1.tar.gz"
+hash = "sha256-BfKu1Oqep1JOZ3sRScABE+CMP8dihdHQ8DhlD0hHnFM="
+typstDeps = []
+description = "Two-column agrégation lesson with summary at the end"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pauladam94/agregyst"
+
+[agregyst."1.1.0"]
+url = "https://packages.typst.org/preview/agregyst-1.1.0.tar.gz"
+hash = "sha256-VdLcNuPImdQDAHVg/r2LajAIJv5Vfy+R8ZbvsLS9MsA="
+typstDeps = []
+description = "Two-column agrégation lesson with summary at the end"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pauladam94/agregyst"
+
 [agregyst."1.0.0"]
 url = "https://packages.typst.org/preview/agregyst-1.0.0.tar.gz"
 hash = "sha256-d6j8erbKAk1MBJBiYr2yodfWca9EAcfBN2h0UdaKA2s="
@@ -968,6 +1020,18 @@ license = [
 ]
 homepage = "https://github.com/lf-/typst-algorithmic"
 
+[algotel."0.1.0"]
+url = "https://packages.typst.org/preview/algotel-0.1.0.tar.gz"
+hash = "sha256-lKzcPSAwPpli28wDGqPbc6T8VEIwWY6m9AqG7KXcKvw="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "Template for AlgoTel/CoRes conference submissions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/balouf/algotel"
+
 [almost-tud-letter."0.1.0"]
 url = "https://packages.typst.org/preview/almost-tud-letter-0.1.0.tar.gz"
 hash = "sha256-92+hJJRON4bktPx9JhLPbYeYBKZe3RX9QfAv3F0Uy6M="
@@ -1472,6 +1536,18 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[arborly."0.3.3"]
+url = "https://packages.typst.org/preview/arborly-0.3.3.tar.gz"
+hash = "sha256-/zBYHcjZ9l9UbwY+kkqSY5jD6FiLiTC19d1cVQX0eAM="
+typstDeps = [
+    "mantys_1_0_2",
+]
+description = "A library for producing beautiful syntax tree graphs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pearcebasmanm/arborly"
+
 [arborly."0.3.2"]
 url = "https://packages.typst.org/preview/arborly-0.3.2.tar.gz"
 hash = "sha256-q50izXGjCGEmik54xQ72wxRTk1WU5DWnG2RD9YLzOBQ="
@@ -1640,6 +1716,15 @@ license = [
 ]
 homepage = "https://github.com/waterlens/ascii-matrix"
 
+[asian-power."0.1.0"]
+url = "https://packages.typst.org/preview/asian-power-0.1.0.tar.gz"
+hash = "sha256-viGWnit0M98Ebv7R1DDMtE2KbyEGNq0EidPtSK2fvOU="
+typstDeps = []
+description = "Force CJK characters to be emphasized"
+license = [
+    "MIT",
+]
+
 [aspirationally."0.1.1"]
 url = "https://packages.typst.org/preview/aspirationally-0.1.1.tar.gz"
 hash = "sha256-oK4uuoVuGKYUnh005kKjocnWMtfqsJZfd1QREcV1xhg="
@@ -1685,6 +1770,18 @@ license = [
 ]
 homepage = "https://github.com/JeyRunner/tuda-typst-templates"
 
+[athena-tu-darmstadt-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/athena-tu-darmstadt-thesis-0.1.2.tar.gz"
+hash = "sha256-yg4gTiFa7b7pxJejr+H2U3p9mME7LO2pD3TdSlHqsL0="
+typstDeps = [
+    "i-figured_0_2_3",
+]
+description = "Thesis template for TU Darmstadt (Technische Universität Darmstadt"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JeyRunner/tuda-typst-templates"
+
 [athena-tu-darmstadt-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/athena-tu-darmstadt-thesis-0.1.1.tar.gz"
 hash = "sha256-z9ZlsCzidynlnCPaQrniwAhS71lcOYv61mvCy8oczss="
@@ -1751,6 +1848,28 @@ license = [
 ]
 homepage = "https://github.com/aybangueco/ats-friendly-resume"
 
+[auto-bidi."0.1.0"]
+url = "https://packages.typst.org/preview/auto-bidi-0.1.0.tar.gz"
+hash = "sha256-U05E+Wh2LuEmzUISGrqcZOqh20DPez9n4S8jIaA60MU="
+typstDeps = []
+description = "Automatic bidirectional text direction for Hebrew, Arabic, and Farsi in Typst — write RTL without manual setup"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/manemajef/typst-auto-lang"
+
+[auto-canto."0.2.3"]
+url = "https://packages.typst.org/preview/auto-canto-0.2.3.tar.gz"
+hash = "sha256-/Dd0lzYAO9eyBEpCPFz8iwJRU33iVTXu7dj6mOgtu0Y="
+typstDeps = [
+    "canto-parser_0_2_1",
+]
+description = "Automatic conversion to Cantonese romanizations from Chinese characters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VincentTam/auto-canto"
+
 [auto-div."0.1.0"]
 url = "https://packages.typst.org/preview/auto-div-0.1.0.tar.gz"
 hash = "sha256-nQk0gdBfX95TKBS3LFAORTX6/3tL8iBMx+TetMH+HCA="
@@ -1847,6 +1966,16 @@ license = [
 ]
 homepage = "https://github.com/rice8y/auto-jrubby"
 
+[auto-pinyin."0.1.0"]
+url = "https://packages.typst.org/preview/auto-pinyin-0.1.0.tar.gz"
+hash = "sha256-MlHWOyKkyMfz0PyBA2gI8VoJe9VlHOb6MOE2bBexyNU="
+typstDeps = []
+description = "Convert Chinese to pinyin with multiple styles and overrides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lucifer1004/auto-pinyin"
+
 [autofletcher."0.1.1"]
 url = "https://packages.typst.org/preview/autofletcher-0.1.1.tar.gz"
 hash = "sha256-ELyFlfYqV8unjzWmNs9FfDOifSAUYBOgt4R7ZzCQRdg="
@@ -1875,6 +2004,19 @@ license = [
 ]
 homepage = "https://github.com/3akev/autofletcher"
 
+[autograph."0.1.0"]
+url = "https://packages.typst.org/preview/autograph-0.1.0.tar.gz"
+hash = "sha256-kDCaYsKKD+/OVK1TPpuVKggsygUvXIlBQWoIu7d8evE="
+typstDeps = [
+    "diagraph-layout_0_0_1",
+    "fletcher_0_5_8",
+]
+description = "Automatic graph layout for fletcher"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felsenhower/typst-autograph.git"
+
 [axiom."0.1.0"]
 url = "https://packages.typst.org/preview/axiom-0.1.0.tar.gz"
 hash = "sha256-X3oNohSxztgI2VM51ascgXgVwegIlKT6GaXXnNAvdmI="
@@ -2307,6 +2449,16 @@ license = [
 ]
 homepage = "https://github.com/polylux-typ/basic"
 
+[basic-postcard."1.0.0"]
+url = "https://packages.typst.org/preview/basic-postcard-1.0.0.tar.gz"
+hash = "sha256-3egr/lEZxlJ0fq/+IjNp3T++8u2TbbaUv64eRrYjwJ0="
+typstDeps = []
+description = "Design and print your own postcards"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/GrossKahn/basic-typst-postcard-template"
+
 [basic-report."0.4.0"]
 url = "https://packages.typst.org/preview/basic-report-0.4.0.tar.gz"
 hash = "sha256-t37OUsuPiQNpr0u9C59j5ptUy7Q5yp6ClOB5Hnnxqlc="
@@ -2475,16 +2627,6 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
-[basic-resume."0.2.0"]
-url = "https://packages.typst.org/preview/basic-resume-0.2.0.tar.gz"
-hash = "sha256-Wc8SSm0D4qf4s/UxSNYczdG8pyrVAmRyviYUXlakeug="
-typstDeps = []
-description = "A simple, standard resume, designed to work well with ATS"
-license = [
-    "Unlicense",
-]
-homepage = "https://github.com/stuxf/basic-typst-resume-template"
-
 [basic-resume."0.1.4"]
 url = "https://packages.typst.org/preview/basic-resume-0.1.4.tar.gz"
 hash = "sha256-AgKKQ9hmyQGbTC6HyE8y5A0O4QFezibOLRgpXxQHbfY="
@@ -2645,6 +2787,25 @@ license = [
 ]
 homepage = "https://github.com/pikaju/typst-biceps"
 
+[bidi-flow."0.1.1"]
+url = "https://packages.typst.org/preview/bidi-flow-0.1.1.tar.gz"
+hash = "sha256-Rg7hOMxD9k6S1OWVg4irrGmH82rC4qNI1RHrJgB/YaI="
+typstDeps = []
+description = "Automatic RTL/LTR direction detection for mixed-direction documents (Hebrew, Arabic, Latin"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/manemajef/bidi-flow"
+
+[bidi-flow."0.1.0"]
+url = "https://packages.typst.org/preview/bidi-flow-0.1.0.tar.gz"
+hash = "sha256-FEvUXOA1aMRYJaDdIPMOk+BE60ulXbsn4RPhMdFyg1U="
+typstDeps = []
+description = "Automatic RTL/LTR direction detection for mixed-direction documents (Hebrew, Arabic, Latin"
+license = [
+    "MIT",
+]
+
 [big-rati."0.1.0"]
 url = "https://packages.typst.org/preview/big-rati-0.1.0.tar.gz"
 hash = "sha256-g5YmNTI6FpHbGIOkexiBXVkZOWiw2ylvhmFyNhkVE+I="
@@ -2749,6 +2910,15 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[blindex."0.3.0"]
+url = "https://packages.typst.org/preview/blindex-0.3.0.tar.gz"
+hash = "sha256-DfexI5bLYVUR+ICViqYMU9UEae/hyKu8L9BCt1CurlI="
+typstDeps = []
+description = "Index-making of Biblical literature citations in Typst"
+license = [
+    "MIT",
+]
+
 [blindex."0.1.0"]
 url = "https://packages.typst.org/preview/blindex-0.1.0.tar.gz"
 hash = "sha256-/yYkghkgeF6yTm6fVK2Qj5HEf/XDeJ2oQ7M1jIW6TDU="
@@ -3259,18 +3429,6 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
-[brilliant-cv."3.1.2"]
-url = "https://packages.typst.org/preview/brilliant-cv-3.1.2.tar.gz"
-hash = "sha256-/EHDJJv0VnBISKE5WGklGh/UbpN4aodDVT6zG7pT6ec="
-typstDeps = [
-    "fontawesome_0_6_0",
-]
-description = "💼 another CV template for your job application, yet powered by Typst and more"
-license = [
-    "Apache-2.0",
-]
-homepage = "https://github.com/yunanwg/brilliant-CV"
-
 [brilliant-cv."3.1.1"]
 url = "https://packages.typst.org/preview/brilliant-cv-3.1.1.tar.gz"
 hash = "sha256-g+TrJAUxdMV6zola36MNWBweZRqzPlvc+BlwZ8bsEmg="
@@ -3532,6 +3690,18 @@ license = [
 ]
 homepage = "https://github.com/DJDuque/bye-ubc"
 
+[bytefield."0.0.8"]
+url = "https://packages.typst.org/preview/bytefield-0.0.8.tar.gz"
+hash = "sha256-fV2+Mv9DoMpYBKwljBCvlWhNiyWMwDeJCHPaa+y9aeA="
+typstDeps = [
+    "oxifmt_1_0_0",
+]
+description = "A package to create network protocol headers, memory map, register definitions and more"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-bytefield"
+
 [bytefield."0.0.7"]
 url = "https://packages.typst.org/preview/bytefield-0.0.7.tar.gz"
 hash = "sha256-9DfhrwSRR/W/YC5N0IdYyh/ILP+2n+C88tWdCekWnt0="
@@ -3775,6 +3945,16 @@ license = [
 ]
 homepage = "https://codeberg.org/kotatsuyaki/canonical-nthu-thesis"
 
+[canto-parser."0.2.1"]
+url = "https://packages.typst.org/preview/canto-parser-0.2.1.tar.gz"
+hash = "sha256-Y1xW6Y7T2092tmlmsHglvrX/8uomofK9whYRy8KbROU="
+typstDeps = []
+description = "A package for displaying Cantonese characters with Jyutping (粵拼) / Yale (耶魯) from raw JSON data"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VincentTam/pycantonese-parser"
+
 [cartao."0.2.0"]
 url = "https://packages.typst.org/preview/cartao-0.2.0.tar.gz"
 hash = "sha256-EN47shdewOszij89m1kqWciX9C27PGTIfpJsV29zA+s="
@@ -4723,17 +4903,18 @@ license = [
 ]
 homepage = "https://github.com/ljgago/typst-chords"
 
-[chordx."0.1.0"]
-url = "https://packages.typst.org/preview/chordx-0.1.0.tar.gz"
-hash = "sha256-no3xDZiroQghV591FPQnRrCFYa5h9EG803xmVdqB/nQ="
+[chribel."1.2.0"]
+url = "https://packages.typst.org/preview/chribel-1.2.0.tar.gz"
+hash = "sha256-9emfIIdaNtqo3qRjI1xarnOnAjPUXSZ+s76dQ7zEcXg="
 typstDeps = [
-    "cetz_0_0_1",
+    "chribel_1_0_0",
+    "tableau-icons_0_336_0",
 ]
-description = "A library to write song lyrics with chord diagrams in Typst"
+description = "A compact summary template with custom callouts"
 license = [
-    "MIT",
+    "EUPL-1.2",
 ]
-homepage = "https://github.com/ljgago/typst-chords"
+homepage = "https://codeberg.org/joelvonrotz/typst-chribel-template"
 
 [chribel."1.1.1"]
 url = "https://packages.typst.org/preview/chribel-1.1.1.tar.gz"
@@ -5325,6 +5506,23 @@ license = [
 ]
 homepage = "https://github.com/NicolaiSchmid/clean-ats-cv"
 
+[clean-cnam-template."1.6.4"]
+url = "https://packages.typst.org/preview/clean-cnam-template-1.6.4.tar.gz"
+hash = "sha256-34CKrY9mkuYN3ewmWW75W//OV/AHIPpV38m36Vb+ASw="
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
 [clean-cnam-template."1.6.2"]
 url = "https://packages.typst.org/preview/clean-cnam-template-1.6.2.tar.gz"
 hash = "sha256-Gr55C4dq7bZQGIJVZ1fA9NOeqCGaZObHXW2N6sbA4LI="
@@ -5430,6 +5628,20 @@ license = [
 ]
 homepage = "https://github.com/TomPlanche/clean-cnam-template"
 
+[clean-dhbw."0.4.0"]
+url = "https://packages.typst.org/preview/clean-dhbw-0.4.0.tar.gz"
+hash = "sha256-YuKtATVD96E7qU0rQSgjacpRdY4l/joGiCLMetdafX4="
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
 [clean-dhbw."0.3.1"]
 url = "https://packages.typst.org/preview/clean-dhbw-0.3.1.tar.gz"
 hash = "sha256-aJkpx80Hh56YvrPHSpPW1hYP8UZsbPBwJvq9vlROROM="
@@ -5551,6 +5763,21 @@ license = [
 ]
 homepage = "https://github.com/stefan-ctrl/clean-hda-typst-template"
 
+[clean-hwr."0.2.0"]
+url = "https://packages.typst.org/preview/clean-hwr-0.2.0.tar.gz"
+hash = "sha256-UZaGiYDaCU1aKyzLeQcB45vm33TsxjB3tpJAx+oF9Ys="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+    "wordometer_0_1_5",
+]
+description = "A simple and good looking template for the Berlin School for Economics and Law"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/testspieler09/clean-hwr"
+
 [clean-hwr."0.1.5"]
 url = "https://packages.typst.org/preview/clean-hwr-0.1.5.tar.gz"
 hash = "sha256-6EG/DYsncerdOaXcrpmaQLFBh4rN5AxVEk8lz/BFZLU="
@@ -5981,6 +6208,18 @@ license = [
 ]
 homepage = "https://github.com/EzraCerpac/tub-typst-presentation"
 
+[clearly-hm."0.1.1"]
+url = "https://packages.typst.org/preview/clearly-hm-0.1.1.tar.gz"
+hash = "sha256-Wq1y5abzQAknvJ/Ao0M9VThGqEx3UCrlZGMIGihbeKw="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "Unofficial Polylux theme for HM Hochschule München University of Applied Sciences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/towoe/clearly-hm"
+
 [clearly-hm."0.1.0"]
 url = "https://packages.typst.org/preview/clearly-hm-0.1.0.tar.gz"
 hash = "sha256-kfVKEYm9qVDEHJZOzUb2wzV0KsS/+ieJa1l0tXlwR+E="
@@ -6117,18 +6356,6 @@ license = [
 ]
 homepage = "https://github.com/SabrinaJewson/cmarker.typ"
 
-[cob-unofficial."0.1.2"]
-url = "https://packages.typst.org/preview/cob-unofficial-0.1.2.tar.gz"
-hash = "sha256-P2VZnAH1K7FhKlkFDyhvuT0M3zGbfSfcj1Fci3vBoA4="
-typstDeps = [
-    "hallon_0_1_3",
-]
-description = "Unofficial CoB (The Company of Biologists) template for Typst"
-license = [
-    "0BSD",
-]
-homepage = "https://github.com/mewmew/cob-unofficial"
-
 [cob-unofficial."0.1.1"]
 url = "https://packages.typst.org/preview/cob-unofficial-0.1.1.tar.gz"
 hash = "sha256-nsh2cpLyoXF9cHbTmSi9kPp2eQTG6i8HAOtEduXqToA="
@@ -6153,6 +6380,17 @@ license = [
 ]
 homepage = "https://github.com/mewmew/cob-unofficial"
 
+[cobalt-cv."0.1.0"]
+url = "https://packages.typst.org/preview/cobalt-cv-0.1.0.tar.gz"
+hash = "sha256-0S64h9oe0JLPkZogNwowbcCbwelUqkat7Lkz/XJ/81k="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A clean two-column resume template with a shaded sidebar, Font Awesome icons, and a customizable accent color"
+license = [
+    "MIT",
+]
+
 [codedis."0.3.0"]
 url = "https://packages.typst.org/preview/codedis-0.3.0.tar.gz"
 hash = "sha256-i0RGwC2NfKBsv8+EHDL+gQuYGa6pV2vP2kojnTi6b8g="
@@ -6781,6 +7019,24 @@ license = [
 ]
 homepage = "https://github.com/sitandr/conchord"
 
+[conforming-uio-master."1.0.1"]
+url = "https://packages.typst.org/preview/conforming-uio-master-1.0.1.tar.gz"
+hash = "sha256-N961t4LRbozz5HRODhgqfz0C2Jj99c4SWTdz1AjdFow="
+typstDeps = []
+description = "Unofficcial Master's thesis at the University of Oslo"
+license = [
+    "MIT-0",
+]
+
+[conforming-uio-master."1.0.0"]
+url = "https://packages.typst.org/preview/conforming-uio-master-1.0.0.tar.gz"
+hash = "sha256-Fwg9heIpvN+NpPqya3fNDfAhGXNofbBSvc0whdAJjd0="
+typstDeps = []
+description = "Unofficcial Master's thesis at the University of Oslo"
+license = [
+    "MIT-0",
+]
+
 [conforming-uio-master."0.1.0"]
 url = "https://packages.typst.org/preview/conforming-uio-master-0.1.0.tar.gz"
 hash = "sha256-7cE3JxQYCxEo30Z1XUzoTNTGhaIP+HP4jzfVhwsiphU="
@@ -6990,18 +7246,6 @@ license = [
 ]
 homepage = "https://github.com/sahasatvik/typst-theorems"
 
-[ctheorems."0.1.0"]
-url = "https://packages.typst.org/preview/ctheorems-0.1.0.tar.gz"
-hash = "sha256-H8s5x8SHKT83w0W7fVDiajg4CY7h4AiVgZdqm6FwEFQ="
-typstDeps = [
-    "ctheorems_1_0_0",
-]
-description = "Theorem library based on (and compatible) with the classic typst-theorem module"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/DVDTSB/ctheorems"
-
 [ctxjs."0.3.2"]
 url = "https://packages.typst.org/preview/ctxjs-0.3.2.tar.gz"
 hash = "sha256-vkyxCsaEGn8Myhfzk4YGqZxQ9JbBbXxb1S2WaElIW/E="
@@ -7543,6 +7787,16 @@ license = [
 ]
 homepage = "https://github.com/ErrorTeaPot/Cyberschool_template"
 
+[cycle-ensaj."0.1.0"]
+url = "https://packages.typst.org/preview/cycle-ensaj-0.1.0.tar.gz"
+hash = "sha256-Ds+FKbbw0VHKDu0sVDDofyU7emLexisvvg+/sqWM8RE="
+typstDeps = []
+description = "Professional Typst report template with custom cover page and code blocks for ENSA El Jadida"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Achraf-saadali/ENSAJ-REPORT"
+
 [dashing-dept-news."0.1.1"]
 url = "https://packages.typst.org/preview/dashing-dept-news-0.1.1.tar.gz"
 hash = "sha256-lV1llDhUz5VkUppRdrVqWHKxjcaX4BP0dtGKCDQ5hfQ="
@@ -8414,6 +8668,42 @@ license = [
 ]
 homepage = "https://github.com/ParaN3xus/digestify"
 
+[digidraw."0.9.1"]
+url = "https://packages.typst.org/preview/digidraw-0.9.1.tar.gz"
+hash = "sha256-GPJn18nDvucaeK23u1S/5MdtBbeuQZmJc4++6tCxdiM="
+typstDeps = [
+    "cetz_0_4_2",
+    "chribel_1_2_0",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "fletcher_0_5_8",
+    "tableau-icons_0_336_0",
+    "tidy_0_4_3",
+]
+description = "Drawing digital timing diagrams with style and (almost all of) the WaveDrom syntax"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-digidraw"
+
+[digidraw."0.9.0"]
+url = "https://packages.typst.org/preview/digidraw-0.9.0.tar.gz"
+hash = "sha256-HMhHnME+wW+tJVMK+8g46qvWR7GNOHPTSlpfDdiZCi0="
+typstDeps = [
+    "cetz_0_4_2",
+    "chribel_1_2_0",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "fletcher_0_5_8",
+    "tableau-icons_0_336_0",
+    "tidy_0_4_3",
+]
+description = "Drawing digital timing diagrams with style and (almost all of) the WaveDrom syntax"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/joelvonrotz/typst-digidraw"
+
 [dining-table."0.1.0"]
 url = "https://packages.typst.org/preview/dining-table-0.1.0.tar.gz"
 hash = "sha256-JoZd2QGPf0JK6pPiaMTB88JEoBR/JUvgsXclq0gvhxE="
@@ -8424,6 +8714,15 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/dining-table"
 
+[diverential."0.3.0"]
+url = "https://packages.typst.org/preview/diverential-0.3.0.tar.gz"
+hash = "sha256-Z/AT1EQLvok2R1oevMeIbM6iUPXNqe28aPYxIOJVjvc="
+typstDeps = []
+description = "Format differentials conveniently"
+license = [
+    "MIT",
+]
+
 [diverential."0.2.0"]
 url = "https://packages.typst.org/preview/diverential-0.2.0.tar.gz"
 hash = "sha256-llW9ALoGx7qiILMIundWdv+YSkUpzlXQg1ctSMntuXA="
@@ -8893,6 +9192,30 @@ license = [
     "MIT",
 ]
 
+[eggs."0.5.1"]
+url = "https://packages.typst.org/preview/eggs-0.5.1.tar.gz"
+hash = "sha256-arkir6WmkDtRVrCjITwjZZV8H9lom4xdBok6pG8ynkU="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
+[eggs."0.5.0"]
+url = "https://packages.typst.org/preview/eggs-0.5.0.tar.gz"
+hash = "sha256-TrLwjziDk9u+fq5yNzlO9tBlvcf/LlaeaDMe1SrHbNw="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.4.2"]
 url = "https://packages.typst.org/preview/eggs-0.4.2.tar.gz"
 hash = "sha256-wtwK3Rb7rpoDvx9aChJ/tjfc51GMeBhdNBJg1IqKJbo="
@@ -9014,6 +9337,24 @@ license = [
 ]
 homepage = "https://github.com/ctypst/elegant-paper-typst"
 
+[elegant-polimi-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/elegant-polimi-thesis-0.2.0.tar.gz"
+hash = "sha256-bVwhNct/vguHHxH+ytdmPpT/qwvTkU3h5QEs5PS7aak="
+typstDeps = [
+    "algo_0_3_6",
+    "great-theorems_0_1_2",
+    "headcount_0_1_0",
+    "lovelace_0_3_0",
+    "metalogo_1_2_0",
+    "smartaref_0_1_0",
+    "tidy_0_4_3",
+]
+description = "Unofficial theses and summaries templates for the Polytechnic University of Milan"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/VictuarVi/PoliMi-PhD-Thesis"
+
 [elegant-polimi-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/elegant-polimi-thesis-0.1.1.tar.gz"
 hash = "sha256-bt14wB+1v4iq0Zxp+4upsTS00uzmwuED1qPCn5O3rMw="
@@ -9846,6 +10187,16 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
+[ezexam."0.2.9"]
+url = "https://packages.typst.org/preview/ezexam-0.2.9.tar.gz"
+hash = "sha256-xFbNwqGrhB1L/xKZwkNFhNN8eOmgB3IaomT8bUqN+fc="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [ezexam."0.2.8"]
 url = "https://packages.typst.org/preview/ezexam-0.2.8.tar.gz"
 hash = "sha256-w0dalByMG6rsVpSfFKSpXA9aHV6mmT4DkdjgTNygAUs="
@@ -10129,6 +10480,18 @@ license = [
 ]
 homepage = "https://github.com/dei-layborer/o-rly-typst"
 
+[ferrmat."0.1.0"]
+url = "https://packages.typst.org/preview/ferrmat-0.1.0.tar.gz"
+hash = "sha256-1lm2LlHeBY3e73S4cZGF+GcNd8O9FcrJErU4REg9uB4="
+typstDeps = [
+    "cetz_0_4_0",
+]
+description = "Decorative boxes, math environments, and styled code in Portuguese"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/ferrmat"
+
 [fervojo."0.1.0"]
 url = "https://packages.typst.org/preview/fervojo-0.1.0.tar.gz"
 hash = "sha256-icOqJl4Gc0H88UBPbS5XWTzhA3XqtTdtYykJjEIDSaA="
@@ -10356,6 +10719,20 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[finite."0.5.1"]
+url = "https://packages.typst.org/preview/finite-0.5.1.tar.gz"
+hash = "sha256-sAmboiWn6MNQjeZ8u3n8QBVaEwB56wFo2zTCh3VFyM8="
+typstDeps = [
+    "cetz_0_4_2",
+    "diagraph-layout_0_0_1",
+    "t4t_0_4_3",
+]
+description = "Typst-setting finite automata with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jneug/typst-finite"
+
 [finite."0.5.0"]
 url = "https://packages.typst.org/preview/finite-0.5.0.tar.gz"
 hash = "sha256-l8AimokuwprzRMbjy3Cmq/d20x/ZfM2YyAiYD9EO0i4="
@@ -10840,6 +11217,16 @@ license = [
 ]
 homepage = "https://github.com/MultisampledNight/flow"
 
+[flow-way."0.2.0"]
+url = "https://packages.typst.org/preview/flow-way-0.2.0.tar.gz"
+hash = "sha256-b5OsRAyH1XqOFTuL+p45a2waVi7mNCPHuO/y0z1Eh6w="
+typstDeps = []
+description = "A simple Typst template for creating awesome notes and documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fexh10/flow-way"
+
 [flow-way."0.1.0"]
 url = "https://packages.typst.org/preview/flow-way-0.1.0.tar.gz"
 hash = "sha256-vsm19dHTTdWN5qRd0r/z28opU1qyD0y/0SChNbpIfXU="
@@ -11035,6 +11422,16 @@ license = [
 ]
 homepage = "https://github.com/vsheg/formal"
 
+[formal-homework."0.1.0"]
+url = "https://packages.typst.org/preview/formal-homework-0.1.0.tar.gz"
+hash = "sha256-F0qbqrtJGpBJ1TLsADfg0KwVMkiSktk9xlfHjIBX0CQ="
+typstDeps = []
+description = "Submit homeworks with simplicity and formality"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/daqnal/formal-homework"
+
 [formalettre."0.3.1"]
 url = "https://packages.typst.org/preview/formalettre-0.3.1.tar.gz"
 hash = "sha256-aZInGfB258B8Y+uaTentyxmxogJZW6zFuUYb3nenuYs="
@@ -11361,6 +11758,16 @@ license = [
 ]
 homepage = "https://github.com/HSGamer/fsb-thesis-template"
 
+[fubell."0.1.0"]
+url = "https://packages.typst.org/preview/fubell-0.1.0.tar.gz"
+hash = "sha256-p0vrrFse8F/swSET+0pA3if2L18ndoX6M9lmfqOni9c="
+typstDeps = []
+description = "Thesis template for National Taiwan University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/confusedkernel/fubell"
+
 [funarray."0.4.0"]
 url = "https://packages.typst.org/preview/funarray-0.4.0.tar.gz"
 hash = "sha256-PSl/2p8rEH7KxYuzs/gnUcUfWTQUHj9wODNwv8xmwlk="
@@ -11711,6 +12118,18 @@ license = [
 ]
 homepage = "https://gitlab.com/john_t/typst-gantty"
 
+[gb7714-bilingual."0.2.2"]
+url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.2.tar.gz"
+hash = "sha256-4i534I/xgZrEwcj+9Npu0ViHHtnu2Lsm12FlUikJl8g="
+typstDeps = [
+    "citegeist_0_2_2",
+]
+description = "GB/T 7714-2015/2025 bilingual bibliography for Typst with automatic Chinese/English term switching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/gb7714-bilingual"
+
 [gb7714-bilingual."0.2.1"]
 url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.1.tar.gz"
 hash = "sha256-D8MThGeRid4KaFnoQgNarGMeZYhDLKi/U2i+p32k8LE="
@@ -11788,6 +12207,18 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.6.0"]
+url = "https://packages.typst.org/preview/genotypst-0.6.0.tar.gz"
+hash = "sha256-1DDDz6ChsHYX7XQw0U7g55aYo1w4AO2VaYKPT5NFRoE="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.4.0"]
 url = "https://packages.typst.org/preview/genotypst-0.4.0.tar.gz"
 hash = "sha256-qtwtUf5S666q/h+oFD08A4O+N/BBy2aBaXq6UBVhtEU="
@@ -11832,6 +12263,18 @@ license = [
 ]
 homepage = "https://github.com/apcamargo/genotypst"
 
+[gentle-clues."1.3.1"]
+url = "https://packages.typst.org/preview/gentle-clues-1.3.1.tar.gz"
+hash = "sha256-mPtaZ8EA96C3rUmUHuDwH2+4xYyjDqMO4GFzTxWrkT0="
+typstDeps = [
+    "linguify_0_5_0",
+]
+description = "A package to simply create and add some admonitions to your documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-gentle-clues"
+
 [gentle-clues."1.3.0"]
 url = "https://packages.typst.org/preview/gentle-clues-1.3.0.tar.gz"
 hash = "sha256-h4eD9d/DSPWeOa1z8tPY3jSma9x9crVtjBGhfZ36N/E="
@@ -12502,6 +12945,16 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[golixp-resume-zh-cn."0.1.0"]
+url = "https://packages.typst.org/preview/golixp-resume-zh-cn-0.1.0.tar.gz"
+hash = "sha256-omoNeTozrgWe7s5TgwTvj3nAzigT4mff6zcLXucHl0k="
+typstDeps = []
+description = "面向简体中文的模块化 Typst 简历模板，支持自定义主题色、字体和排版配置"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/golixp/typst-resume-zh-cn"
+
 [gqe-lemoulon-presentation."0.0.7"]
 url = "https://packages.typst.org/preview/gqe-lemoulon-presentation-0.0.7.tar.gz"
 hash = "sha256-fM9fVRzsWx4h6g0FeXqHluRIuUsu3dsOXCOESNQVT0M="
@@ -12932,17 +13385,6 @@ license = [
     "MIT",
 ]
 
-[grotesk-cv."0.1.2"]
-url = "https://packages.typst.org/preview/grotesk-cv-0.1.2.tar.gz"
-hash = "sha256-6s8z8PhAXBLmip3D/9Rlcu5/lkvLd97r/bPk9sbFi0E="
-typstDeps = [
-    "fontawesome_0_2_1",
-]
-description = "Clean CV template based on the awesome-cv and Skywalker templates"
-license = [
-    "MIT",
-]
-
 [grotesk-cv."0.1.1"]
 url = "https://packages.typst.org/preview/grotesk-cv-0.1.1.tar.gz"
 hash = "sha256-hvMDjoUsepnu0s5fwcBdx4Lvfa9LZU28iDuzUTQO1eM="
@@ -13018,6 +13460,22 @@ license = [
 ]
 homepage = "https://github.com/chaoticgoodcomputing/typst-resume-starter"
 
+[guido."0.1.0"]
+url = "https://packages.typst.org/preview/guido-0.1.0.tar.gz"
+hash = "sha256-CppM7FpXyrZi7n6ioLaUjVcj3bRKiscMr7JkI2XhON0="
+typstDeps = [
+    "catppuccin_1_1_0",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "gentle-clues_1_3_1",
+    "hydra_0_6_2",
+]
+description = "A template for creating beatuiful documents in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-guido"
+
 [gviz."0.1.0"]
 url = "https://packages.typst.org/preview/gviz-0.1.0.tar.gz"
 hash = "sha256-Yn7PVGMfOMIZTTALXYrevbFL5rKe2MTNdgHVYBWwa6g="
@@ -13028,6 +13486,28 @@ license = [
 ]
 homepage = "https://codeberg.org/Sekoia/gviz-typst"
 
+[h-brs-thesis-unofficial."0.1.1"]
+url = "https://packages.typst.org/preview/h-brs-thesis-unofficial-0.1.1.tar.gz"
+hash = "sha256-vZ83btyh+1VEF63Vw4zGmdcb1noDtrP5QIhRQR0tzLw="
+typstDeps = [
+    "abbr_0_3_0",
+]
+description = "Unofficial thesis template for Hochschule Bonn-Rhein-Sieg"
+license = [
+    "MIT",
+]
+
+[h-brs-thesis-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/h-brs-thesis-unofficial-0.1.0.tar.gz"
+hash = "sha256-pSJ6681BMl2chgZopzv4F+BYDQ5HmNlvqYmAkdYZl2I="
+typstDeps = [
+    "abbr_0_3_0",
+]
+description = "Unofficial thesis template for Hochschule Bonn-Rhein-Sieg"
+license = [
+    "MIT",
+]
+
 [h-graph."0.1.0"]
 url = "https://packages.typst.org/preview/h-graph-0.1.0.tar.gz"
 hash = "sha256-GnjgPD5TP4tET7aV8YRK8IIlUs45NpD6WFon1zn28bM="
@@ -14078,6 +14558,18 @@ license = [
     "AGPL-3.0-or-later",
 ]
 
+[herodot."1.0.0"]
+url = "https://packages.typst.org/preview/herodot-1.0.0.tar.gz"
+hash = "sha256-tMUsC9BhABqBtZLBrYs78tX1DL5k0Je3opqFstuWlz4="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package for making linear timelines, inspired by chronology"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/gnist-dev/herodot"
+
 [herodot."0.4.0"]
 url = "https://packages.typst.org/preview/herodot-0.4.0.tar.gz"
 hash = "sha256-qiyijB/qla8uB1ZiVfm3u9Lqm6xkZeK80AAtFxGRdYM="
@@ -14156,6 +14648,17 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-heroic"
 
+[hetvid."0.2.0"]
+url = "https://packages.typst.org/preview/hetvid-0.2.0.tar.gz"
+hash = "sha256-WJUvjKgAIaxV9KSM9+nCuylTF00GNaGeO585vnokj9E="
+typstDeps = [
+    "zebraw_0_6_1",
+]
+description = "A template for light notes"
+license = [
+    "MIT-0",
+]
+
 [hetvid."0.1.0"]
 url = "https://packages.typst.org/preview/hetvid-0.1.0.tar.gz"
 hash = "sha256-UxljXgBDSIoKK5vBu7V6tU3OZPkx4Ps5BS+Hbqujnyk="
@@ -14249,6 +14752,19 @@ license = [
 ]
 homepage = "https://github.com/ShabbyGayBar/hitec"
 
+[hsmz-thesis-unofficial."0.2.0"]
+url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.2.0.tar.gz"
+hash = "sha256-/QGSkrK/5y0BxbcGOQ6G7uH9R0RAhHW5CbRtPC7ogTw="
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
 [hsmz-thesis-unofficial."0.1.0"]
 url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.1.0.tar.gz"
 hash = "sha256-H46n1xDWa5savU9tvU0hs+rEtrh81/FrB0kuHKaamtk="
@@ -14850,6 +15366,16 @@ license = [
 ]
 homepage = "https://github.com/Fricsion/typst-template_ieee-style-single-column"
 
+[ieee-vgtc."0.0.3"]
+url = "https://packages.typst.org/preview/ieee-vgtc-0.0.3.tar.gz"
+hash = "sha256-FtL57Df99IrucJ8Fvh3BwAybTvMN0p/j2lqDO0s6/wc="
+typstDeps = []
+description = "Templates for IEEE VGTC conferences and TVCG journal papers"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ieeevgtc/ieee-vgtc-typst"
+
 [ieee-vgtc."0.0.2"]
 url = "https://packages.typst.org/preview/ieee-vgtc-0.0.2.tar.gz"
 hash = "sha256-WkRs/RIF+sRuSQ5ou1UL4b6Fm4hqHtXeKmvVAHaObPQ="
@@ -15231,6 +15757,19 @@ license = [
 ]
 homepage = "https://github.com/jskherman/imprecv"
 
+[impressive-impression."0.2.1"]
+url = "https://packages.typst.org/preview/impressive-impression-0.2.1.tar.gz"
+hash = "sha256-1kzDCcf0jhP11sf33+NAsXKirShCH2B/9ZCzxjGQmeU="
+typstDeps = [
+    "fontawesome_0_5_0",
+    "nth_1_0_1",
+]
+description = "A Typst template for a professional and readable curriculum vitae"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JeppeKlitgaard/impressive-impression"
+
 [impressive-impression."0.1.0"]
 url = "https://packages.typst.org/preview/impressive-impression-0.1.0.tar.gz"
 hash = "sha256-bcnoPACzE3kI/ZXxjEqb2UzCeklM8Ofk9hD0l831ZJ4="
@@ -15324,16 +15863,6 @@ license = [
 ]
 homepage = "https://github.com/RolfBremer/in-dexter"
 
-[in-dexter."0.0.6"]
-url = "https://packages.typst.org/preview/in-dexter-0.0.6.tar.gz"
-hash = "sha256-C8ZctB6P7eQ9+fhp7aW+m+vcVLnk934zZR1kWtN0eco="
-typstDeps = []
-description = "Hand Picked Index for Typst"
-license = [
-    "Apache-2.0",
-]
-homepage = "https://github.com/RolfBremer/in-dexter"
-
 [in-dexter."0.0.5"]
 url = "https://packages.typst.org/preview/in-dexter-0.0.5.tar.gz"
 hash = "sha256-YhCLddQ2HrI9c/DgpmkT9ePezKzZYL6rMgJvZ9zUHg4="
@@ -15621,6 +16150,22 @@ license = [
     "MIT-0",
 ]
 
+[isc-hei-bthesis."0.7.0"]
+url = "https://packages.typst.org/preview/isc-hei-bthesis-0.7.0.tar.gz"
+hash = "sha256-ghTvqKxtEdmO6I4BZGNuOMn+VfNol2VPviuQLJrB7Rw="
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
 [isc-hei-bthesis."0.6.0"]
 url = "https://packages.typst.org/preview/isc-hei-bthesis-0.6.0.tar.gz"
 hash = "sha256-n3e2GMZHLKtnz8WqshHjbo32eK/TW5SrQDG+Ot7qkMI="
@@ -15681,6 +16226,38 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[isc-hei-document."0.7.0"]
+url = "https://packages.typst.org/preview/isc-hei-document-0.7.0.tar.gz"
+hash = "sha256-oZNc6PqrcTrd+E8j4VtVgP146qZptKi81soYEl7Pm1w="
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
+[isc-hei-exec-summary."0.7.0"]
+url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.7.0.tar.gz"
+hash = "sha256-VgKA5oY51C+QDEYv7BsiNwMkWQpALSTPRLfSZw7One4="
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
 [isc-hei-exec-summary."0.6.0"]
 url = "https://packages.typst.org/preview/isc-hei-exec-summary-0.6.0.tar.gz"
 hash = "sha256-SE0U10GbKFfHndhan6jH7vY6L0AZgjmya97j62XX1y0="
@@ -15729,6 +16306,22 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
 
+[isc-hei-report."0.7.0"]
+url = "https://packages.typst.org/preview/isc-hei-report-0.7.0.tar.gz"
+hash = "sha256-HeW49Lau1mKC2iMPsH7I3qhAwliJkbtS316u6ZIKjoA="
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
 [isc-hei-report."0.6.0"]
 url = "https://packages.typst.org/preview/isc-hei-report-0.6.0.tar.gz"
 hash = "sha256-26k85qM7WxpRdRJM+qQ8hC7jY17zIVsAIGyV0FKoC3s="
@@ -15847,6 +16440,21 @@ license = [
 ]
 homepage = "https://github.com/ISC-HEI/ISC-report"
 
+[isc-hei-tb-assignment."0.7.0"]
+url = "https://packages.typst.org/preview/isc-hei-tb-assignment-0.7.0.tar.gz"
+hash = "sha256-viZpkoEz1RXQ7hJefjVI4iTViDdj0TU2Un6NA9qgpTg="
+typstDeps = [
+    "codelst_2_0_2",
+    "datify_1_0_1",
+    "gentle-clues_1_3_1",
+    "showybox_2_0_4",
+]
+description = "Official bachelor thesis assignment sheet ('Données du travail de bachelor') for the 'Informatique et systèmes de communication' (ISC) bachelor degree programme, School of Engineering (HEI) in Sion, Switzerland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ISC-HEI/isc-hei-student-templates"
+
 [itemize."0.2.0"]
 url = "https://packages.typst.org/preview/itemize-0.2.0.tar.gz"
 hash = "sha256-lpYFxvv5BT9M29CVn3GSDqBv3r3PAEpSR070caAcF7M="
@@ -15905,6 +16513,40 @@ license = [
 ]
 homepage = "https://github.com/danielFHcode/typst-screenplay"
 
+[iut-orsay-report-flat."0.1.1"]
+url = "https://packages.typst.org/preview/iut-orsay-report-flat-0.1.1.tar.gz"
+hash = "sha256-zF2CrEbvZGDuWDFPBtfCbffkwGJre+2UNJh5erI/VoE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_1",
+    "hydra_0_6_2",
+    "outrageous_0_4_1",
+]
+description = "An unofficial, flat-design template for IUT Orsay reports"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Epithumia/typst-iut-orsay-report-flat"
+
+[iut-orsay-report-flat."0.1.0"]
+url = "https://packages.typst.org/preview/iut-orsay-report-flat-0.1.0.tar.gz"
+hash = "sha256-rSNc5GnynYauBMrQmRx68hoe0mOuQ25oe8BHqYQ8TVg="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_1",
+    "hydra_0_6_2",
+    "outrageous_0_4_1",
+]
+description = "An unofficial, flat-design template for IUT Orsay reports"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Epithumia/typst-iut-orsay-report-flat"
+
 [iversymbols."1.0.0"]
 url = "https://packages.typst.org/preview/iversymbols-1.0.0.tar.gz"
 hash = "sha256-AwzFq8VodBokrIFXF3iWJM+iOGA5UV0xiPrwyssVxmk="
@@ -16361,6 +17003,15 @@ license = [
     "MIT",
 ]
 
+[justwhitee-notes."0.1.0"]
+url = "https://packages.typst.org/preview/justwhitee-notes-0.1.0.tar.gz"
+hash = "sha256-vFUH7FWjXSU1QgILGJ/hlLjtYytPr6h5KH5O2mWmdjY="
+typstDeps = []
+description = "Modern justwhitee-like template for notes"
+license = [
+    "AGPL-3.0-or-later",
+]
+
 [juti."0.0.3"]
 url = "https://packages.typst.org/preview/juti-0.0.3.tar.gz"
 hash = "sha256-z3OllgBctVj++hEOV3Gz4l/idgmw3+ry/yFWcOadzKA="
@@ -16458,6 +17109,18 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/kantan"
 
+[karnaugh-express."0.1.0"]
+url = "https://packages.typst.org/preview/karnaugh-express-0.1.0.tar.gz"
+hash = "sha256-TYkisIfI9uiLg37Yd2OfR+tONWf0mksmDc1ZWPIUAJg="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package for creating highly customizable karnaugh maps"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/uzzlius/typst-karnaugh-express"
+
 [kdl-unofficial-template."0.1.0"]
 url = "https://packages.typst.org/preview/kdl-unofficial-template-0.1.0.tar.gz"
 hash = "sha256-GDTzRTc+9O/8QJ50qZZZlXUxhVYPzq2NRym6yKZ/3v4="
@@ -16600,6 +17263,16 @@ license = [
 ]
 homepage = "https://github.com/gabrielluizep/klaro-ifsc-sj"
 
+[kleene."0.2.0"]
+url = "https://packages.typst.org/preview/kleene-0.2.0.tar.gz"
+hash = "sha256-5H/rpQB01eQIbFSitu5vIwuqnWSeUH0JFbX5+7vsegQ="
+typstDeps = []
+description = "PEG-based parser combinator"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/kleene"
+
 [km."0.1.0"]
 url = "https://packages.typst.org/preview/km-0.1.0.tar.gz"
 hash = "sha256-kWhaIc5GTBxodLNQcVP82mD7CKnuwKzLOnK8em3SLeI="
@@ -16925,6 +17598,18 @@ license = [
 ]
 homepage = "https://github.com/HellOwhatAs/larnt/tree/master/examples/larnt_typst"
 
+[larrow."1.0.1"]
+url = "https://packages.typst.org/preview/larrow-1.0.1.tar.gz"
+hash = "sha256-zPQKqYvJ2RB8FL/FR0c2o2LsRxXAX+uTszpXZkR8DAY="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw and style arrows between labels"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/larrow"
+
 [larrow."1.0.0"]
 url = "https://packages.typst.org/preview/larrow-1.0.0.tar.gz"
 hash = "sha256-mzfcZVzldR9+gvq+An1j/Fc1Oh26NqGcU96TbIXxtXs="
@@ -17751,6 +18436,16 @@ license = [
 ]
 homepage = "https://github.com/leonieziechmann/loom"
 
+[lovelace."0.3.1"]
+url = "https://packages.typst.org/preview/lovelace-0.3.1.tar.gz"
+hash = "sha256-R0kFZrQtEHRyEqL8Gh6C8I33ZlYOC56QuJeSTrLyNtE="
+typstDeps = []
+description = "Algorithms in pseudocode, unopinionated and flexible"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/andreasKroepelin/lovelace"
+
 [lovelace."0.3.0"]
 url = "https://packages.typst.org/preview/lovelace-0.3.0.tar.gz"
 hash = "sha256-thSCDGxcTfykwUYjUsxBC7Xnei6dXiGybA8wyUoqKjo="
@@ -17877,6 +18572,16 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/typst-lure"
 
+[luzid-checkbox."0.2.0"]
+url = "https://packages.typst.org/preview/luzid-checkbox-0.2.0.tar.gz"
+hash = "sha256-3xDRpYu8vdih0vPrmumBj+t+k+3Hu4qYuUjzCIlzVBo="
+typstDeps = []
+description = "Write checklists in a markdown syntax and use icons like many Obsidian themes"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/z1glr/luzid-checkbox"
+
 [luzid-checkbox."0.1.0"]
 url = "https://packages.typst.org/preview/luzid-checkbox-0.1.0.tar.gz"
 hash = "sha256-URcEcKfVf7js9Hp2JztKXb7cIWZ/8rZst7B4Re6wwj8="
@@ -17978,6 +18683,26 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-presets."1.1.0"]
+url = "https://packages.typst.org/preview/malos-presets-1.1.0.tar.gz"
+hash = "sha256-40CTWToCEvA6DocLLqfInPIaKE5fXRqMmLlmWenj0Yk="
+typstDeps = []
+description = "A set of bare-bones presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-presets"
+
+[malos-presets."1.0.0"]
+url = "https://packages.typst.org/preview/malos-presets-1.0.0.tar.gz"
+hash = "sha256-tY6A2IezYszWG6VmHrW0VlibjwpBxZA3f4HtQA1rocY="
+typstDeps = []
+description = "A set of bare-bones presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-presets"
+
 [mandolin."1.0.0"]
 url = "https://packages.typst.org/preview/mandolin-1.0.0.tar.gz"
 hash = "sha256-75GzcH9q9X4HhYuyZPheaFVEPhHMgKKVU3kHkCLT5v4="
@@ -17988,6 +18713,34 @@ license = [
 ]
 homepage = "https://github.com/lluchs/mandolin"
 
+[manifesto."0.1.0"]
+url = "https://packages.typst.org/preview/manifesto-0.1.0.tar.gz"
+hash = "sha256-GdNgORJUqv0VYMPTxiZMP7Q1JEy3tGqGnzy1nHeVl4g="
+typstDeps = [
+    "zap_0_5_0",
+]
+description = "Create stunning documentation websites using native HTML export"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/l0uisgrange/manifesto"
+
+[mannot."0.3.2"]
+url = "https://packages.typst.org/preview/mannot-0.3.2.tar.gz"
+hash = "sha256-/8Nj4YOn8yEc800mJZYFwIOFMJriPtNuio4Cj3gsIR8="
+typstDeps = [
+    "cetz_0_4_2",
+    "codly_1_3_0",
+    "note-me_0_6_0",
+    "tidy_0_4_3",
+    "tiptoe_0_4_0",
+]
+description = "A package for marking and annotating in math blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/mannot"
+
 [mannot."0.3.1"]
 url = "https://packages.typst.org/preview/mannot-0.3.1.tar.gz"
 hash = "sha256-s1lGFHMpauJBO9OsHTHg5XtFqLZLTZOJjs6X6ANN/Nw="
@@ -18198,6 +18951,16 @@ license = [
 ]
 homepage = "https://github.com/jneug/typst-mantys"
 
+[manuscr-ismin."0.3.0"]
+url = "https://packages.typst.org/preview/manuscr-ismin-0.3.0.tar.gz"
+hash = "sha256-H6+WjcYLZ1DYth87ZRE7P2uGQG32HMYKUpurwI3xcig="
+typstDeps = []
+description = "Writing reports and/or various documents at Mines Saint-Étienne (unofficial"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/senaalem/manuscr-ismin"
+
 [manuscr-ismin."0.2.0"]
 url = "https://packages.typst.org/preview/manuscr-ismin-0.2.0.tar.gz"
 hash = "sha256-HOU9kquP0+ndRIS5kTopJXqVe0jSG6l3o4tDMVqOhU0="
@@ -18440,6 +19203,20 @@ license = [
 ]
 homepage = "https://github.com/OptimisticPeach/matset"
 
+[may."0.1.2"]
+url = "https://packages.typst.org/preview/may-0.1.2.tar.gz"
+hash = "sha256-MSHRR3jBjQ36KDpQ6FRT2s47RZHcOIFnlgQPWD+PDmc="
+typstDeps = [
+    "physica_0_9_8",
+    "touying_0_6_2",
+    "wrap-it_0_1_1",
+]
+description = "A simple and elegant document template for multiple daily tasks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Carlos-Mero/may"
+
 [may."0.1.1"]
 url = "https://packages.typst.org/preview/may-0.1.1.tar.gz"
 hash = "sha256-qXCnwn4gk5x3rsmTVdBitdU40dSi3/NC5IOc4w96SO8="
@@ -18505,6 +19282,18 @@ license = [
 ]
 homepage = "https://github.com/sxdl/MCM-Typst-template"
 
+[mcx."0.3.0"]
+url = "https://packages.typst.org/preview/mcx-0.3.0.tar.gz"
+hash = "sha256-aPlouAc11Zs7+jwIhNZzy3XcVvA6gcWec6FOGDQ8atU="
+typstDeps = [
+    "suiji_0_5_1",
+]
+description = "Typesetting randomized multiple-choice exams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/1zumiSagiri/mcx"
+
 [mcx."0.2.1"]
 url = "https://packages.typst.org/preview/mcx-0.2.1.tar.gz"
 hash = "sha256-FoeeeO6vm/aTZkzldlw8bCwm2BMbxfExCPjN51cbL8A="
@@ -18553,6 +19342,16 @@ license = [
 ]
 homepage = "https://github.com/1zumiSagiri/mcx"
 
+[meander."0.4.1"]
+url = "https://packages.typst.org/preview/meander-0.4.1.tar.gz"
+hash = "sha256-TbklmX7pmtxPDXD6q95y1Usm70ok3sE88Cqz8llireo="
+typstDeps = []
+description = "Page layout engine with image wrap-around and text threading"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vanille-N/meander.typ"
+
 [meander."0.4.0"]
 url = "https://packages.typst.org/preview/meander-0.4.0.tar.gz"
 hash = "sha256-3BbN7u6R61DJmh+7pMOX1amEeSCxMR3DKOmsrhFEKzU="
@@ -18709,16 +19508,6 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/mephistypsteles"
 
-[mephistypsteles."0.2.0"]
-url = "https://packages.typst.org/preview/mephistypsteles-0.2.0.tar.gz"
-hash = "sha256-/hSShsjHrPIH+XqXDpAZvXXRr6bc7eBWWP9LttWzb18="
-typstDeps = []
-description = "The devil's reflection, using typst in typst"
-license = [
-    "MIT-0",
-]
-homepage = "https://codeberg.org/T0mstone/mephistypsteles"
-
 [mephistypsteles."0.1.0"]
 url = "https://packages.typst.org/preview/mephistypsteles-0.1.0.tar.gz"
 hash = "sha256-vwiyuUYAZInRyHUljVUZCZl4fTP2H/41zE3S5m5dmOM="
@@ -19668,6 +20457,26 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/mitex"
 
+[mmdr."0.2.1"]
+url = "https://packages.typst.org/preview/mmdr-0.2.1.tar.gz"
+hash = "sha256-QjxGCTj4mIDwXAg6tiDL88Lnp/quQ1tOcspzqF7SywI="
+typstDeps = []
+description = "A Typst plugin to render Mermaid diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HSGamer/typst-mmdr"
+
+[mmdr."0.2.0"]
+url = "https://packages.typst.org/preview/mmdr-0.2.0.tar.gz"
+hash = "sha256-k2nsvjBslz98H0K0jT13RMRXkQ0nkne0kDecIPreWzw="
+typstDeps = []
+description = "A Typst plugin to render Mermaid diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HSGamer/typst-mmdr"
+
 [mmdr."0.1.0"]
 url = "https://packages.typst.org/preview/mmdr-0.1.0.tar.gz"
 hash = "sha256-3aBfjhi20ncVBfUhR96CqDigCINaMcoUKDvVPHdWNC4="
@@ -20438,6 +21247,18 @@ license = [
 ]
 homepage = "https://github.com/Paulkm2006/modern-hust-cs-report"
 
+[modern-hust-cse-report."0.1.1"]
+url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.1.tar.gz"
+hash = "sha256-AwXDuFK0CD4mimEOkI8ugSQpynBhr0SazF0IodlCBVE="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "An unofficial lab report template for the School of Cyber Science and Engineering at HUST"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://nest.pijul.com/DzmingLi/hust-cse-report"
+
 [modern-hust-cse-report."0.1.0"]
 url = "https://packages.typst.org/preview/modern-hust-cse-report-0.1.0.tar.gz"
 hash = "sha256-xp03V7PC+OnC/NnQUm5A4awBjg9W2XXRwgyZUqYzaYY="
@@ -21042,6 +21863,20 @@ license = [
 ]
 homepage = "https://github.com/XY-cpp/typst-shu-thesis"
 
+[modern-sjtu-report."0.2.0"]
+url = "https://packages.typst.org/preview/modern-sjtu-report-0.2.0.tar.gz"
+hash = "sha256-LmJztZcTs4X/rlBLvdNhyKNrHtHMJGLpRPebOoREdMk="
+typstDeps = [
+    "cuti_0_4_0",
+    "lilaq_0_5_0",
+    "lovelace_0_3_0",
+]
+description = "A lab report template for SJTU in Typst"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/StellarLane/modern-sjtu-report"
+
 [modern-sjtu-report."0.1.1"]
 url = "https://packages.typst.org/preview/modern-sjtu-report-0.1.1.tar.gz"
 hash = "sha256-9gzp7S49zKKyGzGXXGmxlHppnsjQy0QpFSsHOkj48Ls="
@@ -21054,6 +21889,31 @@ license = [
 ]
 homepage = "https://github.com/StellarLane/modern-sjtu-report"
 
+[modern-sjtu-thesis."0.6.0"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.6.0.tar.gz"
+hash = "sha256-c0IU7G9BrNr3etELsJNBdLKt+UrfICnn0gLB44P8e4I="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "equate_0_3_2",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "lilaq_0_5_0",
+    "lovelace_0_3_1",
+    "numbly_0_1_0",
+    "suiji_0_5_1",
+    "theorion_0_4_1",
+    "unify_0_7_1",
+    "wordometer_0_1_5",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sjtug/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.5.2"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.5.2.tar.gz"
 hash = "sha256-dBu3xnmXTwq30/VhdSIeMpfsskRv8aSSrbcGIbfsZnE="
@@ -22254,6 +23114,18 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/modpattern"
 
+[molchemist."0.1.0"]
+url = "https://packages.typst.org/preview/molchemist-0.1.0.tar.gz"
+hash = "sha256-H/5b8x4MTVqRxm2+cvNniaOBJX8w7OdEk48Ys4xsJUU="
+typstDeps = [
+    "alchemist_0_1_8",
+]
+description = "Render beautiful chemical structures directly from Molfile (.mol) and Structure-Data File (.sdf) formats"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molchemist"
+
 [moodular."0.1.0"]
 url = "https://packages.typst.org/preview/moodular-0.1.0.tar.gz"
 hash = "sha256-DdYByRv7l7idU6PCXSjmfwr/yVlZYn/U8yvLIE1Q470="
@@ -22384,6 +23256,20 @@ license = [
 ]
 homepage = "https://github.com/Emberwhirl/muw-touying-community"
 
+[mythographer-5e."0.0.2"]
+url = "https://packages.typst.org/preview/mythographer-5e-0.0.2.tar.gz"
+hash = "sha256-5zKMwSyWHj9PcCWKkMdYo7XqeIlR+UQlIQQVMmaGh1A="
+typstDeps = [
+    "droplet_0_3_1",
+    "t4t_0_4_2",
+    "transl_0_2_0",
+]
+description = "Unofficial template for typsetting documents in the style of the fifth edition of Dungeon&Dragons"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sa1g/dnd-typst-template"
+
 [mythographer-5e."0.0.1"]
 url = "https://packages.typst.org/preview/mythographer-5e-0.0.1.tar.gz"
 hash = "sha256-LjjQyKVgtiF+Uwd6SAvLSona8uV0jfmVKeWX0EadQGU="
@@ -22397,6 +23283,18 @@ license = [
 ]
 homepage = "https://github.com/sa1g/dnd-typst-template"
 
+[nabcv."0.1.0"]
+url = "https://packages.typst.org/preview/nabcv-0.1.0.tar.gz"
+hash = "sha256-1emo1I238TwYLfzSK5WJpGc6x0N55LuhadYSuZLqqNI="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A Typst template package for not-a-boring CV"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xrsl/nabcv"
+
 [naifs-islamic-research-toolkit."0.1.0"]
 url = "https://packages.typst.org/preview/naifs-islamic-research-toolkit-0.1.0.tar.gz"
 hash = "sha256-QfcmGnCsVUSZjDOhm8LbHuxtbLI5IaLB9Uf7ee9AHwk="
@@ -22563,6 +23461,19 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-cv."0.7.0"]
+url = "https://packages.typst.org/preview/neat-cv-0.7.0.tar.gz"
+hash = "sha256-TwH9hf85+Sa03m2iD1pwPvleqv19zZClIJrdkViE6Lg="
+typstDeps = [
+    "datify_1_0_1",
+    "fontawesome_0_6_0",
+]
+description = "A modern and elegant CV template for Typst, inspired by Awesome CV and simple-hisptercv"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/dialvarezs/neat-cv"
+
 [neat-cv."0.6.2"]
 url = "https://packages.typst.org/preview/neat-cv-0.6.2.tar.gz"
 hash = "sha256-j/FXF60M2MYnDp6umsXEsra2PnPH6dMHkMDuXmdtWsM="
@@ -23128,6 +24039,16 @@ license = [
 ]
 homepage = "https://github.com/tarunjana/noteworthy"
 
+[notionly."0.1.0"]
+url = "https://packages.typst.org/preview/notionly-0.1.0.tar.gz"
+hash = "sha256-Y5TV1mh/nATp/G4x16Hqh+oNddRZZYeFY+Xs/AYQdZI="
+typstDeps = []
+description = "A Typst package for obtaining the Notion look "
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Mapaor/notionly"
+
 [now-radboud-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/now-radboud-thesis-0.1.0.tar.gz"
 hash = "sha256-W/FUD0C7nUw70CviXnzJsAPOr6wZDNW8eq1dLIv5rFQ="
@@ -23612,6 +24533,18 @@ license = [
 ]
 homepage = "https://github.com/mtolk/one-liner"
 
+[onyx-itu-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/onyx-itu-unofficial-0.1.0.tar.gz"
+hash = "sha256-MFyPIcssW9AxVgHcsKQCm7alLXODzfK/xqM6lLmHSgM="
+typstDeps = [
+    "glossarium_0_5_10",
+]
+description = "An academic document template for students at IT University of Copenhagen (ITU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/FrederikBertelsen/onyx-itu-unofficial"
+
 [optimal-ovgu-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/optimal-ovgu-thesis-0.1.1.tar.gz"
 hash = "sha256-O9pjyJ5SQ8cWtXAQt9x/DqtGDijqqwvDKlreCNT2bx4="
@@ -23866,6 +24799,18 @@ license = [
 ]
 homepage = "https://github.com/TobiBeh/HS-Emden-Leer-Typst-Template"
 
+[ott-ng."0.1.0"]
+url = "https://packages.typst.org/preview/ott-ng-0.1.0.tar.gz"
+hash = "sha256-Z414wB0qcKnfQF4AYgCDT2k5snnNRr7yD5cTu3JeBeA="
+typstDeps = [
+    "curryst_0_6_0",
+]
+description = "Parse Ott snippets and render Typst math through WASM"
+license = [
+    "BSD-2-Clause",
+]
+homepage = "https://github.com/pe200012/ott-typst"
+
 [ourchat."0.2.2"]
 url = "https://packages.typst.org/preview/ourchat-0.2.2.tar.gz"
 hash = "sha256-w+0DQsa1yAcj4w9gDCPSksAvZgw/k2F6MHTEWRe8PJY="
@@ -24208,6 +25153,19 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[parcio-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/parcio-thesis-0.3.0.tar.gz"
+hash = "sha256-n/zBHyPaT0BBIe+6YBYhdOEUJUM5XxE2bjkPyaeNvGU="
+typstDeps = [
+    "drafting_0_2_2",
+    "subpar_0_2_2",
+]
+description = "A simple thesis template based on the ParCIO working group at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/parcio-typst/"
+
 [parcio-thesis."0.2.3"]
 url = "https://packages.typst.org/preview/parcio-thesis-0.2.3.tar.gz"
 hash = "sha256-jk2Y6GCdKicvO/ZnLLUfpBaZ4v9lMCB0i+I0UYDjNoc="
@@ -24273,6 +25231,30 @@ license = [
 ]
 homepage = "https://github.com/xkevio/parcio-typst/"
 
+[pariman."0.2.2"]
+url = "https://packages.typst.org/preview/pariman-0.2.2.tar.gz"
+hash = "sha256-DrJW3PVQcFt1m8g2JpkuS6Brh8AZBNL4Z/UVhqePpRE="
+typstDeps = [
+    "zero_0_6_1",
+]
+description = "Calculations with Units in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/pariman"
+
+[pariman."0.2.1"]
+url = "https://packages.typst.org/preview/pariman-0.2.1.tar.gz"
+hash = "sha256-4mb+b6nwIPPSL/NGYvn/tjxJ6vNLepVDBZ+f9jYHz7U="
+typstDeps = [
+    "zero_0_6_1",
+]
+description = "Calculations with Units in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/pariman"
+
 [pariman."0.2.0"]
 url = "https://packages.typst.org/preview/pariman-0.2.0.tar.gz"
 hash = "sha256-abBQ7B5LxCITWH/XZdkHnM1JsALCNrDVDNT1n0EWR5Q="
@@ -24309,6 +25291,16 @@ license = [
 ]
 homepage = "https://github.com/sebmestrallet/typst-paris-saclay-thesis-flat"
 
+[parsely."0.1.0"]
+url = "https://packages.typst.org/preview/parsely-0.1.0.tar.gz"
+hash = "sha256-7KqZ9d+ZcAOXCg8/Hww3WGBYoNot014M3Qc8f+ejioI="
+typstDeps = []
+description = "Parse equations and content into expression trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jollywatt/typst-parsely"
+
 [patatrac."0.5.0"]
 url = "https://packages.typst.org/preview/patatrac-0.5.0.tar.gz"
 hash = "sha256-muCkMYjZVVBMWEZIQ7cToLtSalsT4EZvtQHJyQ+AQgY="
@@ -24656,6 +25648,16 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/penpo.typ"
 
+[pepentation."0.2.0"]
+url = "https://packages.typst.org/preview/pepentation-0.2.0.tar.gz"
+hash = "sha256-j0PODq2U1b1MlPY4DiLwq+sGj3BCbnpuIuSLU6YU0HA="
+typstDeps = []
+description = "Convenient slides for your university's presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pepengu/pepentation"
+
 [pepentation."0.1.0"]
 url = "https://packages.typst.org/preview/pepentation-0.1.0.tar.gz"
 hash = "sha256-Ep498Us5269VIpAcfwwv+hH9kPn0+DRxMgYbg+QYTjY="
@@ -24904,6 +25906,42 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.4.6"]
+url = "https://packages.typst.org/preview/phonokit-0.4.6.tar.gz"
+hash = "sha256-BEN02Yf14dWliKiCNroBV+sIFzyfTRwbU7RjQ7gp5cE="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.4.5"]
+url = "https://packages.typst.org/preview/phonokit-0.4.5.tar.gz"
+hash = "sha256-jO/T0AWr1YX6d3dov4R34yf0pYxEN0ROq8fV0jCW93M="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.4.1"]
+url = "https://packages.typst.org/preview/phonokit-0.4.1.tar.gz"
+hash = "sha256-WJ/xJuYZ2Lq+58aV5Lp9B1ZTGqpmcckwB7R5HB2WmEo="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.4.0"]
 url = "https://packages.typst.org/preview/phonokit-0.4.0.tar.gz"
 hash = "sha256-+VykBhTntpXPK9rv8tgZCJYPmCsZ4XKFp6XsPkgO2/w="
@@ -24988,16 +26026,6 @@ license = [
 ]
 homepage = "https://github.com/guilhermegarcia/phonokit"
 
-[physica."0.9.8"]
-url = "https://packages.typst.org/preview/physica-0.9.8.tar.gz"
-hash = "sha256-mPUFvFMLx+sajWWGtDXL3TDrHufYz1WF+AHfL4fZAu8="
-typstDeps = []
-description = "Math constructs for science and engineering: derivative, differential, vector field, matrix, tensor, Dirac braket, hbar, transpose, conjugate, many operators, and more"
-license = [
-    "MIT",
-]
-homepage = "https://github.com/Leedehai/typst-physics"
-
 [physica."0.9.7"]
 url = "https://packages.typst.org/preview/physica-0.9.7.tar.gz"
 hash = "sha256-YIhz9AiVFZlwsrY+xX0Xu+MQjdX+Q5Spy3AUa0ZDKmw="
@@ -25385,6 +26413,16 @@ license = [
 ]
 homepage = "https://github.com/taylorh140/typst-pintora"
 
+[pintorita-neo."0.1.0"]
+url = "https://packages.typst.org/preview/pintorita-neo-0.1.0.tar.gz"
+hash = "sha256-nMWdlbTdwYGH/fInKcaFByuWgzcGX4UkLwnkGS4T6Ts="
+typstDeps = []
+description = "Package to draw Diagrams based on Pintora (a fork of pintorita"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HSGamer/pintora4typst"
+
 [pioneering-rlj."0.7.0"]
 url = "https://packages.typst.org/preview/pioneering-rlj-0.7.0.tar.gz"
 hash = "sha256-KsjCjnLLtDXWDUHqLF06cunbXkw4ULgTQzrXi5bY2qo="
@@ -25405,6 +26443,18 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[pixel-family."0.1.0"]
+url = "https://packages.typst.org/preview/pixel-family-0.1.0.tar.gz"
+hash = "sha256-9uuGBD6qj1QVDVZfUVuDoOdp7Cm5wGUyJl8+T1p3d4s="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Inline pixel art characters for Typst — drop them into text like emoji"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/pixel-family"
+
 [placard."0.1.0"]
 url = "https://packages.typst.org/preview/placard-0.1.0.tar.gz"
 hash = "sha256-AtQqZg/abpIZeA67OigVL3vXkoUr4eRbmS7udVJHryY="
@@ -25578,6 +26628,17 @@ license = [
 ]
 homepage = "https://github.com/AlanJs26/politemplate"
 
+[polito-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/polito-thesis-0.1.3.tar.gz"
+hash = "sha256-9H+mcc/E5DUrnxf+qoxKYC2m7njI2IV5jVm+utMdXsE="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Thesis at Politecnico di Torino (unofficial"
+license = [
+    "MIT-0",
+]
+
 [polito-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/polito-thesis-0.1.2.tar.gz"
 hash = "sha256-rGdXT+DAf+wXU3ZjQCXql9A66BPgJKx0RP0NwPvzGOk="
@@ -25621,6 +26682,17 @@ license = [
 ]
 homepage = "https://github.com/taka255/pollux"
 
+[polly-style."0.3.0"]
+url = "https://packages.typst.org/preview/polly-style-0.3.0.tar.gz"
+hash = "sha256-1aI7DaYd/xKu3iFAIpWUkQ6R1PHQ5rkRBuqYe96Myj8="
+typstDeps = [
+    "intextual_0_1_1",
+]
+description = "Create align blocks for CMU 15150 SML proofs"
+license = [
+    "MIT",
+]
+
 [polylux."0.4.0"]
 url = "https://packages.typst.org/preview/polylux-0.4.0.tar.gz"
 hash = "sha256-bhceuU/TCLHCItOw0EPWUIm/fraa4YzVZxbgvIlqYtk="
@@ -25748,6 +26820,18 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-prequery"
 
+[presentate."0.2.5"]
+url = "https://packages.typst.org/preview/presentate-0.2.5.tar.gz"
+hash = "sha256-zkqYaewrwUR+02Z6vA3ooxZRxRz/ynQ80BVPYvKBf6Y="
+typstDeps = [
+    "navigator_0_1_3",
+]
+description = "Simple dynamic presentation with flexible package integration framework"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/typst-presentate"
+
 [presentate."0.2.4"]
 url = "https://packages.typst.org/preview/presentate-0.2.4.tar.gz"
 hash = "sha256-kLxhXAE3rB7to3TT89Tj27PxG12xJtFnZ272jLc8gj4="
@@ -25834,6 +26918,26 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.4.1"]
+url = "https://packages.typst.org/preview/primaviz-0.4.1.tar.gz"
+hash = "sha256-V920U/4Ym+OHyyTzUNZ5sAPN3thFmJ4uIo8+e/jFD9k="
+typstDeps = []
+description = "A pure-Typst charting library with 50+ chart types, 6 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
+[primaviz."0.1.1"]
+url = "https://packages.typst.org/preview/primaviz-0.1.1.tar.gz"
+hash = "sha256-qMMP6xmmifbC/XVOvxWyVyRlY527wCscgTot1BeduWg="
+typstDeps = []
+description = "A pure-Typst charting library with 50 chart types, 6 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [prismath."0.1.0"]
 url = "https://packages.typst.org/preview/prismath-0.1.0.tar.gz"
 hash = "sha256-O7PaP1OUcba6j5MBMOmggdPAQDsQkJT5O8RgjP6qfjs="
@@ -25956,6 +27060,18 @@ license = [
 ]
 homepage = "https://github.com/chicoferreira/prometeu-thesis"
 
+[prooflists."0.1.0"]
+url = "https://packages.typst.org/preview/prooflists-0.1.0.tar.gz"
+hash = "sha256-iQJrBR56bmYEMuI9GoF/TFOkdFgkznp0M+yCo8OqkZM="
+typstDeps = [
+    "curryst_0_6_0",
+]
+description = "Typeset proof trees with minimal syntax"
+license = [
+    "0BSD",
+]
+homepage = "https://codeberg.org/apropos/typst-prooflists"
+
 [prooftrees."0.1.0"]
 url = "https://packages.typst.org/preview/prooftrees-0.1.0.tar.gz"
 hash = "sha256-ZT9zOgl/6lXC9NIUTV7Rzl57pZbS3WROx4fQlBmALcQ="
@@ -26883,6 +27999,18 @@ license = [
 ]
 homepage = "https://github.com/sjfhsjfh/typst-relescope"
 
+[rendercv."0.2.0"]
+url = "https://packages.typst.org/preview/rendercv-0.2.0.tar.gz"
+hash = "sha256-Nzt2o+QnZ2prjzkiCBi5onsfiY2ggFKcHhHgDHffu4w="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "Create professional resumes and CVs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rendercv/rendercv-typst"
+
 [rendercv."0.1.0"]
 url = "https://packages.typst.org/preview/rendercv-0.1.0.tar.gz"
 hash = "sha256-zcCqsWbjPjeJuiu4iOI4QRXmQmcKoo2DeITlpRv/hpA="
@@ -27320,6 +28448,18 @@ license = [
 ]
 homepage = "https://github.com/rose-pine/typst"
 
+[roumnd."0.1.0"]
+url = "https://packages.typst.org/preview/roumnd-0.1.0.tar.gz"
+hash = "sha256-88hlKZOGWtfCsub68UwpyZDNMXeoxOHpP6hJXD6Agxc="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Roumnd and squimshy cetz icons"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://codeberg.org/MultisampledNight/roumnd"
+
 [rowmantic."0.5.0"]
 url = "https://packages.typst.org/preview/rowmantic-0.5.0.tar.gz"
 hash = "sha256-jisIDc09G3Us+O4wylU5WNypTTjRzJPfQebA48e0/2U="
@@ -27380,6 +28520,19 @@ license = [
 ]
 homepage = "https://github.com/typst-community/rowmantic"
 
+[rubber-article."0.5.2"]
+url = "https://packages.typst.org/preview/rubber-article-0.5.2.tar.gz"
+hash = "sha256-lRU05qWeqwFD9kK1ROwnwBwbvsRy1Tv7pc+vcfc1+8E="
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
 [rubber-article."0.5.1"]
 url = "https://packages.typst.org/preview/rubber-article-0.5.1.tar.gz"
 hash = "sha256-I6ei1kbeh637Gpmx5WNr0Arfo1CShkGKjZg+fFyNbew="
@@ -27597,6 +28750,16 @@ license = [
 ]
 homepage = "https://codeberg.org/fussgaenger/rustycure"
 
+[rut-physica-labs."0.1.0"]
+url = "https://packages.typst.org/preview/rut-physica-labs-0.1.0.tar.gz"
+hash = "sha256-/9nxYe1M1l1+F7UHrhnSV6myny6dSgSuHf3TbyaktbA="
+typstDeps = []
+description = "Шаблон отчёта по лабораторной работе кафедры «Физика» РУТ (МИИТ). Template for physics lab reports at Russian University of transport"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/unexpectedCoder/miit-phisica-labwork-typst"
+
 [s6t5-page-bordering."1.0.0"]
 url = "https://packages.typst.org/preview/s6t5-page-bordering-1.0.0.tar.gz"
 hash = "sha256-djet6k3bfA6oi+IpfoN6bsZ8sPkR0y2RVPB0bKKcgI4="
@@ -27712,6 +28875,26 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.19.3"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.19.3.tar.gz"
+hash = "sha256-yowgpBkAhd1wTRriNcKB8fs7MqZP2aWjQMHqdQwgc0k="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
+[scholarly-tauthesis."0.19.1"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.19.1.tar.gz"
+hash = "sha256-bWvRwI80Gx3PoDGoBdq4BW+ldBDriyXmITiQkHVZbbY="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.18.0"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.18.0.tar.gz"
 hash = "sha256-ZCLHylk3Mf+59VwLk3x7NkF6c8jn41LTEp1vr4V2j7o="
@@ -27982,6 +29165,20 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scribbling-hm."0.1.7"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.7.tar.gz"
+hash = "sha256-CKaJWLrZg1pvtYYA4AsgVYJubL1WwU1GAS559Ern18o="
+typstDeps = [
+    "datify_1_0_1",
+    "glossarium_0_5_10",
+    "zebraw_0_6_1",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.6"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.6.tar.gz"
 hash = "sha256-z9DHa9kuSpLejhReAloBwkfnYEzg8sorDOduo6CF82M="
@@ -28123,6 +29320,16 @@ license = [
 ]
 homepage = "https://github.com/An-314/typst-templates"
 
+[scriptie."0.1.0"]
+url = "https://packages.typst.org/preview/scriptie-0.1.0.tar.gz"
+hash = "sha256-sEhEcrk54x8mZX6qp02MPrBDBs3+pawtKCAoNm+Gpws="
+typstDeps = []
+description = "A template for movie scripts"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/KauriP/scriptie"
+
 [scrutinize."0.3.0"]
 url = "https://packages.typst.org/preview/scrutinize-0.3.0.tar.gz"
 hash = "sha256-SgigAFxJZ9/diWE3jUcMRnu0SX5fiZyzejyrsk7mRpA="
@@ -28318,6 +29525,16 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
 
+[se-jyutcitzi."0.3.2"]
+url = "https://packages.typst.org/preview/se-jyutcitzi-0.3.2.tar.gz"
+hash = "sha256-9Wep28Eazp32ug4Y+WZiC/E6WcHZeDV4BlrgT7uwUEg="
+typstDeps = []
+description = "A system for displaying Jyutcitzi characters (粵切字"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/VincentTam/jyutcitzi"
+
 [se-jyutcitzi."0.3.0"]
 url = "https://packages.typst.org/preview/se-jyutcitzi-0.3.0.tar.gz"
 hash = "sha256-dQ5k0++CVe45K6ElXAJ4tsdT9Kq0xwRrIAKbgLdJWCU="
@@ -28895,6 +30112,18 @@ license = [
     "MIT",
 ]
 
+[shuimu-touying."0.3.0"]
+url = "https://packages.typst.org/preview/shuimu-touying-0.3.0.tar.gz"
+hash = "sha256-nB0kNST3RbYF9K8EjX8IAx0ZI7CKDMXreNfqoCD9rUA="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "A clean, Beamer-style presentation template for Tsinghua University"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/JSB-Unscarred/shuimu-touying"
+
 [shuimu-touying."0.2.0"]
 url = "https://packages.typst.org/preview/shuimu-touying-0.2.0.tar.gz"
 hash = "sha256-aMHUz3oFB9OXBTlYd/OoYYUR40TtFJkaw2w3FxurGGA="
@@ -29462,6 +30691,18 @@ license = [
 ]
 homepage = "https://github.com/torsteinnh/simple-ntnu-report"
 
+[simple-plot."0.3.0"]
+url = "https://packages.typst.org/preview/simple-plot-0.3.0.tar.gz"
+hash = "sha256-Id25SnAtCgdjJeNIkDIai5GYQiOVG0eqOgxWkTA/Gwk="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Simple, pgfplots-like function plotting for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-simple-plot"
+
 [simple-plot."0.2.6"]
 url = "https://packages.typst.org/preview/simple-plot-0.2.6.tar.gz"
 hash = "sha256-5n5/7LENH26CJt/S1QfBNlxt61kaQZG7m9dlewOFO08="
@@ -29604,6 +30845,17 @@ license = [
 ]
 homepage = "https://github.com/Cangarw/simple-tubs-letter"
 
+[simple-unibo-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/simple-unibo-thesis-0.1.0.tar.gz"
+hash = "sha256-2EOGdrrQyZtXOA7u4Vq7Xq9lIlkwgg6ptu+BccMODYE="
+typstDeps = []
+description = "Unofficial Thesis cover and document template for the University of Bologna"
+license = [
+    "LGPL-3.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/soliprem/unibo-thesis-template"
+
 [simple-unimi-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/simple-unimi-thesis-0.1.0.tar.gz"
 hash = "sha256-Wx/unndXVOQVl4JHMejOpdCicB7ZWaCkAfuYDSn0XVc="
@@ -29693,6 +30945,16 @@ license = [
     "MIT",
 ]
 
+[sitdown."1.0.0"]
+url = "https://packages.typst.org/preview/sitdown-1.0.0.tar.gz"
+hash = "sha256-gNc2kGPCsSt7jHFDqAt4WQXtd1BSNLpXdAtrO5JxKek="
+typstDeps = []
+description = "Easily draw and style seating charts"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://github.com/Mambouna/sitdown"
+
 [slashion."0.1.1"]
 url = "https://packages.typst.org/preview/slashion-0.1.1.tar.gz"
 hash = "sha256-+Of97r2QKogqS4nkYjWDbZxZLb2zcribS/rsthXLoTg="
@@ -29733,6 +30995,15 @@ license = [
 ]
 homepage = "https://github.com/UtkarshVerma/sleek-university-assignment"
 
+[sleiden-lei."1.0.0"]
+url = "https://packages.typst.org/preview/sleiden-lei-1.0.0.tar.gz"
+hash = "sha256-JRpgkzBNi2s0BcYs3xvSXlauFowqRuWP2oTq2Dme10c="
+typstDeps = []
+description = "An unofficial recreation of the Leiden University house style presentation template"
+license = [
+    "Unlicense",
+]
+
 [slipst."0.2.0"]
 url = "https://packages.typst.org/preview/slipst-0.2.0.tar.gz"
 hash = "sha256-FfcO9QPW9/rU+lCjHhX0BTApbRGWDCtX6/PSpfYyj3c="
@@ -29905,6 +31176,26 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[solo-lu-df."1.1.1"]
+url = "https://packages.typst.org/preview/solo-lu-df-1.1.1.tar.gz"
+hash = "sha256-xNxwn2UktI5UfLx0eCFntjdsl94mfML81CmAreHF9kU="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
+[solo-lu-df."1.1.0"]
+url = "https://packages.typst.org/preview/solo-lu-df-1.1.0.tar.gz"
+hash = "sha256-6efbd5QGKJOyegu3HafKW3YJLClW8INuobr5vi3RfVM="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
 [solo-lu-df."1.0.0"]
 url = "https://packages.typst.org/preview/solo-lu-df-1.0.0.tar.gz"
 hash = "sha256-s/lBjW9HzcxfsJoylHxdX+LECUrvQDkjGVBdRDd3S4k="
@@ -32027,6 +33318,42 @@ license = [
 ]
 homepage = "https://github.com/YDX-2147483647/best-of-typst"
 
+[tdtr."0.5.4"]
+url = "https://packages.typst.org/preview/tdtr-0.5.4.tar.gz"
+hash = "sha256-Lh0oxPOAiYZfCmvpwjY2F3Qm0ogXW0lTPblN2WBNFSI="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.5.3"]
+url = "https://packages.typst.org/preview/tdtr-0.5.3.tar.gz"
+hash = "sha256-lhC8d1SdUA3UR0m77eFJ7nYRWViSg+mbvW6S2qOtfzk="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.5.2"]
+url = "https://packages.typst.org/preview/tdtr-0.5.2.tar.gz"
+hash = "sha256-qGZt6/MPD+JMhCbe806UOPyCEVWIr1/vGwuDrVVTsvA="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [tdtr."0.5.1"]
 url = "https://packages.typst.org/preview/tdtr-0.5.1.tar.gz"
 hash = "sha256-RZC0neB/GZtCSC4BFfXUapkwP4AnBZwbAb5fndSX2Yk="
@@ -32857,6 +34184,17 @@ license = [
     "MIT",
 ]
 
+[tiefbubbles."0.1.0"]
+url = "https://packages.typst.org/preview/tiefbubbles-0.1.0.tar.gz"
+hash = "sha256-qHGwKITwkvsmDaGG1gkEkjoNyxjY7o6PWt2KrIi8tjQ="
+typstDeps = [
+    "linguify_0_5_0",
+]
+description = "Chat bubbles for everybody. Simple template for whatever bubbly future you aspire to"
+license = [
+    "MIT",
+]
+
 [tiefcars."0.2.0"]
 url = "https://packages.typst.org/preview/tiefcars-0.2.0.tar.gz"
 hash = "sha256-cWomBJaIKVi5k+QHQR8t3SGsTu8qYblciqM7exG8ZV4="
@@ -33491,6 +34829,48 @@ license = [
 ]
 homepage = "https://github.com/SnpM/tonguetoquill-usaf-memo"
 
+[toot."0.1.0"]
+url = "https://packages.typst.org/preview/toot-0.1.0.tar.gz"
+hash = "sha256-bDNCXJKBEfJ21cZIwd2w+oPLM553WYgm179LXuumuWY="
+typstDeps = [
+    "example_0_1_0",
+]
+description = "Typst Opinionated Online Tutorials"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/a5s/toot"
+
+[touying."0.6.3"]
+url = "https://packages.typst.org/preview/touying-0.6.3.tar.gz"
+hash = "sha256-DQpa2oVNd4AvvWOzJOWJSTrLVa3kDzrlouD59TNtJkM="
+typstDeps = [
+    "cetz_0_4_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "theorion_0_4_1",
+]
+description = "A powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
+[touying."0.6.2"]
+url = "https://packages.typst.org/preview/touying-0.6.2.tar.gz"
+hash = "sha256-WJjTYZ8fnY/FyX6mnHVKydblsDFws3hRTFT/2yHRjFc="
+typstDeps = [
+    "cetz_0_4_2",
+    "fletcher_0_5_8",
+    "numbly_0_1_0",
+    "theorion_0_4_1",
+]
+description = "A powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying."0.6.1"]
 url = "https://packages.typst.org/preview/touying-0.6.1.tar.gz"
 hash = "sha256-AutRIIoJa75hrDTQVyoVAxajm1nmkypFLwYkmAyp39A="
@@ -33738,6 +35118,30 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-aqua."0.6.3"]
+url = "https://packages.typst.org/preview/touying-aqua-0.6.3.tar.gz"
+hash = "sha256-aFYr32ubFUVMQXnDOQqrizkAqGd2bz+oyerKT/9doOs="
+typstDeps = [
+    "touying_0_6_3",
+]
+description = "Aqua theme in Touying - a powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
+[touying-aqua."0.6.2"]
+url = "https://packages.typst.org/preview/touying-aqua-0.6.2.tar.gz"
+hash = "sha256-+YiPT5qg0jn13IFolHGm8nEhBIj+tGuT9BgB0PZ9GMo="
+typstDeps = [
+    "touying_0_6_2",
+]
+description = "Aqua theme in Touying - a powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying-aqua."0.6.0"]
 url = "https://packages.typst.org/preview/touying-aqua-0.6.0.tar.gz"
 hash = "sha256-VgpcfwRNnzXA7QaWNA7YFaxQOejQMtYnHUnPVSm7NwY="
@@ -34037,6 +35441,18 @@ license = [
 ]
 homepage = "https://github.com/Quaternijkon/Typst_FLOW"
 
+[touying-htwk-stripes."1.0.0"]
+url = "https://packages.typst.org/preview/touying-htwk-stripes-1.0.0.tar.gz"
+hash = "sha256-1Q23yIUtmfgA6Q62xIHCcZLsPUE85V/vvRbI+FJ2FNg="
+typstDeps = [
+    "touying_0_6_2",
+]
+description = "Touying theme inspired by the presentation template of Leipzig University of Applied Sciences (HTWK Leipzig"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/klnsdr/touying-htwk-stripes"
+
 [touying-ppt-hustvn."0.1.0"]
 url = "https://packages.typst.org/preview/touying-ppt-hustvn-0.1.0.tar.gz"
 hash = "sha256-GoTSBixslKUMrn24VT3g/galjwOPKzBAkrJ1ImhyF+A="
@@ -34435,6 +35851,19 @@ license = [
 ]
 homepage = "https://github.com/thy0s/touying-simpres"
 
+[touying-unistra-pristine."1.4.3"]
+url = "https://packages.typst.org/preview/touying-unistra-pristine-1.4.3.tar.gz"
+hash = "sha256-tRM4pgUnz84szHvMfOMdoMxA/TjSgHIB9IYxbE1UjuI="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "touying_0_6_2",
+]
+description = "Touying theme adhering to the core principles of the style guide of the University of Strasbourg, France"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/spidersouris/touying-unistra-pristine"
+
 [touying-unistra-pristine."1.4.2"]
 url = "https://packages.typst.org/preview/touying-unistra-pristine-1.4.2.tar.gz"
 hash = "sha256-EudAdb0VLoAgUUJX5Hwyfd/9xE3RG7NjSeqF2d+VRTg="
@@ -34821,6 +36250,16 @@ license = [
 ]
 homepage = "https://github.com/ThumusLive/truthfy"
 
+[tsinswreng-auto-heading."0.1.0"]
+url = "https://packages.typst.org/preview/tsinswreng-auto-heading-0.1.0.tar.gz"
+hash = "sha256-ZC1KrkNudcfIDCL156X3anzf6pMjTgFf3280WOwGDWU="
+typstDeps = []
+description = "Automatic heading level management for Typst - create nested headings without manually tracking levels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Tsinswreng/TypAutoHeading"
+
 [ttq-classic-resume."0.1.0"]
 url = "https://packages.typst.org/preview/ttq-classic-resume-0.1.0.tar.gz"
 hash = "sha256-Ogyhrw0dxVC1Fq+t59IbDK00U8GyTdR32/+nn2bsO+g="
@@ -35308,6 +36747,16 @@ license = [
 ]
 homepage = "https://github.com/sgomezsal/typ2anki"
 
+[typcas."0.1.0"]
+url = "https://packages.typst.org/preview/typcas-0.1.0.tar.gz"
+hash = "sha256-euejP/mp0sOtM9vKPaqITqXAZ4aj2yx/mIX8DkPWffM="
+typstDeps = []
+description = "Compute algebraic expressions symbolically"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sihooleebd/typCAS"
+
 [typearea."0.2.0"]
 url = "https://packages.typst.org/preview/typearea-0.2.0.tar.gz"
 hash = "sha256-YjXKZHr12XZ2jur3FL2AnR1odkVu13SpXZeo7yAejac="
@@ -35348,6 +36797,16 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/typhorm.git"
 
+[typixel."0.1.1"]
+url = "https://packages.typst.org/preview/typixel-0.1.1.tar.gz"
+hash = "sha256-Y8IClUoKd8gvClvcLZkP4egrrgWyKH1X9D95k6FyB9I="
+typstDeps = []
+description = "Render pixel art from images or text grids with custom shapes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/typixel"
+
 [typixel."0.1.0"]
 url = "https://packages.typst.org/preview/typixel-0.1.0.tar.gz"
 hash = "sha256-Jk1PaQJAjhOjcuamHozf8Cl66nFVl/mLgpHs4gDkUpA="
@@ -35358,6 +36817,16 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typixel"
 
+[typographic-resume."0.2.0"]
+url = "https://packages.typst.org/preview/typographic-resume-0.2.0.tar.gz"
+hash = "sha256-T7ihhyNdlyXEDeihjugz+q7R2JVCEe0BxqISImDSMrY="
+typstDeps = []
+description = "A stylish and customizable résumé template for Typst, designed with elegant typographic variations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tsnobip/typst-typographic-resume"
+
 [typographic-resume."0.1.0"]
 url = "https://packages.typst.org/preview/typographic-resume-0.1.0.tar.gz"
 hash = "sha256-0E3XQBFLGniJMBpbyLUReNhYh99CpCd7VkiX0GAEZVQ="
@@ -35758,6 +37227,24 @@ license = [
 ]
 homepage = "https://github.com/T1mVo/typwire"
 
+[typxidian."1.1.1"]
+url = "https://packages.typst.org/preview/typxidian-1.1.1.tar.gz"
+hash = "sha256-BiUhDAaiPvBuqnd33Yo2BpQpQAQhKAcCruOcoornRj8="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "decasify_0_11_3",
+    "fontawesome_0_6_0",
+    "subpar_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "Modern note-taking, thesis and academic reports inspried by Obsidian and 'Alice in a Differentiable Wonderland"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/angelonazzaro/typxidian"
+
 [typxidian."1.1.0"]
 url = "https://packages.typst.org/preview/typxidian-1.1.0.tar.gz"
 hash = "sha256-6fjib/dLCeMwEJ2wFzYpE9Pm5iPeJVBoouWF8Ii+85s="
@@ -36038,6 +37525,18 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/unichar"
 
+[unidep."0.1.0"]
+url = "https://packages.typst.org/preview/unidep-0.1.0.tar.gz"
+hash = "sha256-hynFigkXN5HkFMBBmOOw/qBtR451XC7ru0W4Tl6SVaE="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Render beautiful, customizable Universal Dependencies (CoNLL-U) dependency trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/unidep"
+
 [unified-uia-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/unified-uia-thesis-0.1.0.tar.gz"
 hash = "sha256-C9B4/mYW35RRWqMf/yxLgPLRW2Z+Ro6ZtMfCXd8vew8="
@@ -36650,6 +38149,19 @@ license = [
 ]
 homepage = "https://github.com/GrooveWJH/unofficial-sdu-thesis"
 
+[unofficial-sorbonne-presentation."0.2.0"]
+url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.2.0.tar.gz"
+hash = "sha256-nscZhrPYuWklaL+U+ED68ZngFbUfNb0th8PSaFVNLDE="
+typstDeps = [
+    "cetz_0_4_2",
+    "navigator_0_1_3",
+    "presentate_0_2_5",
+]
+description = "A community-built, unofficial structured presentation theme for Sorbonne University and IPLESP, based on presentate and navigator"
+license = [
+    "MIT",
+]
+
 [unofficial-sorbonne-presentation."0.1.1"]
 url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.1.1.tar.gz"
 hash = "sha256-raDMMbsei2fWGUpQBI4FfOIAUMmaqwFRP7HDOYMgCpI="
@@ -36917,6 +38429,16 @@ license = [
 ]
 homepage = "https://github.com/bpkleer/typst-academicons"
 
+[use-tabler-icons."0.18.0"]
+url = "https://packages.typst.org/preview/use-tabler-icons-0.18.0.tar.gz"
+hash = "sha256-DttcLEUWUQRVC7ClBoJ4EWibBHEStl5V1ODr7JGqZFw="
+typstDeps = []
+description = "Tabler Icons for Typst using webfont"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zyf722/typst-tabler-icons"
+
 [use-tabler-icons."0.17.0"]
 url = "https://packages.typst.org/preview/use-tabler-icons-0.17.0.tar.gz"
 hash = "sha256-/svB2BQa58F9k5KahZzx98eo5hHI1YHTZhIDhw+/SCE="
@@ -37554,6 +39076,18 @@ license = [
 ]
 homepage = "https://github.com/npikall/vienna-tech.git"
 
+[vintage-fiit-thesis."1.1.1"]
+url = "https://packages.typst.org/preview/vintage-fiit-thesis-1.1.1.tar.gz"
+hash = "sha256-khnDBqaDadICWL28ESYY++3kR9WvP+vLoV98Gzuw8QE="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Bachelor's or master's thesis at Faculty of Informatics and Information Technologies (FIIT), STU"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/sasetz/fiit_template"
+
 [vintage-fiit-thesis."1.1.0"]
 url = "https://packages.typst.org/preview/vintage-fiit-thesis-1.1.0.tar.gz"
 hash = "sha256-zaQLM4K8B0nzVXmrnGsm4DCt013z2V025OV709Kvq4A="
@@ -37599,6 +39133,16 @@ license = [
 ]
 homepage = "https://github.com/ShinoYumi/typst-vlna/"
 
+[vocabulo."0.2.0"]
+url = "https://packages.typst.org/preview/vocabulo-0.2.0.tar.gz"
+hash = "sha256-jMadO/jlPFQ3DnnVq1huA6NRqpO8Ohf/1ByNZ3NHEc8="
+typstDeps = []
+description = "Create training sheets for vocabulary learning"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/towoe/vocabulo"
+
 [vocabulo."0.1.0"]
 url = "https://packages.typst.org/preview/vocabulo-0.1.0.tar.gz"
 hash = "sha256-U1nqEF5SPJ5SQ4N4jJumE3QaIW4KvhhpMQjPVwFlaJ8="
@@ -38363,6 +39907,16 @@ license = [
 ]
 homepage = "https://github.com/rojul/typst-zebra"
 
+[zebra-notes."0.1.0"]
+url = "https://packages.typst.org/preview/zebra-notes-0.1.0.tar.gz"
+hash = "sha256-mPKE/lwkSuXx0R8Xm+ny/dYysZh1p6pKn4QmjgHRM0k="
+typstDeps = []
+description = "Elegant, non-intrusive collaborative note-taking and task marking for Typst documents. Features automatic numbering, bilingual support, and automated summary tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lartpang/zebra-notes"
+
 [zebraw."0.6.1"]
 url = "https://packages.typst.org/preview/zebraw-0.6.1.tar.gz"
 hash = "sha256-zixd/XpbcsmSQQjc0dIsivNAOWUWCh+KqB4usGvAeLg="
@@ -38569,6 +40123,16 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-zebraw"
 
+[zeitline."0.1.1"]
+url = "https://packages.typst.org/preview/zeitline-0.1.1.tar.gz"
+hash = "sha256-Hu/67vS8kt5FRaupED+L/ya7XZB5jN0/aG28v32X4iw="
+typstDeps = []
+description = "Plot timelines"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/teismar/typst-zeitline"
+
 [zeitline."0.1.0"]
 url = "https://packages.typst.org/preview/zeitline-0.1.0.tar.gz"
 hash = "sha256-YZJVjU6WMnnxNzGb45T0JaExxMgWsK8Bw8qZ2LKaLvI="
