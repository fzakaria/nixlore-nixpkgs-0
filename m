From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: Update typst packages from typst universe 05/07/2026
Date: Thu, 07 May 2026 14:48:19 +0000
Message-ID: <517713.patch.416b51ca7ba0@nixpkgs.nixlore.dev>
In-Reply-To: <517713@nixpkgs.nixlore.dev>
References: <517713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517713/commits/416b51ca7ba0b7c3447c1e260f94bda96d8fc3ea
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typst/typst-packages-from-universe.toml   | 1295 +++++++++++++++++
 1 file changed, 1295 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 9b3c869859c7..9f4ec4eaa061 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -1744,6 +1744,16 @@ license = [
 ]
 homepage = "https://github.com/mgoulao/arkheion"
 
+[arnoptical."0.1.0"]
+url = "https://packages.typst.org/preview/arnoptical-0.1.0.tar.gz"
+hash = "sha256-F0NWM2AgC5Yq97Hzu3d0X8jkZIL95IGPYxAv1RXLihc="
+typstDeps = []
+description = "Select Arno Pro optical text faces by point size"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/adam-rocska/arno-pro-optical-text-typst"
+
 [articulate-coderscompass."0.1.7"]
 url = "https://packages.typst.org/preview/articulate-coderscompass-0.1.7.tar.gz"
 hash = "sha256-XyH0cQZHBNGCN8Abq95anO9nGt5bS8e7tC2AknVIiuY="
@@ -1854,6 +1864,19 @@ license = [
 ]
 homepage = "https://github.com/breezykermo/aspirationally"
 
+[astro."0.1.0"]
+url = "https://packages.typst.org/preview/astro-0.1.0.tar.gz"
+hash = "sha256-ID/j5J+5g2jADqSWOB38iKjLzzk2nNJ6xNbBYyUsLUA="
+typstDeps = [
+    "cetz_0_5_0",
+    "suiji_0_5_1",
+]
+description = "Draw beautiful astronomical diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AnvarAtayev/astro"
+
 [athena-tu-darmstadt-exercise."0.2.0"]
 url = "https://packages.typst.org/preview/athena-tu-darmstadt-exercise-0.2.0.tar.gz"
 hash = "sha256-dtDAL9DwtJStoXylWkSWIfYJcV24lB5kw9fC9YXwJME="
@@ -2133,6 +2156,18 @@ license = [
 ]
 homepage = "https://github.com/felsenhower/typst-autograph.git"
 
+[awesome-mff-cuni."0.1.0"]
+url = "https://packages.typst.org/preview/awesome-mff-cuni-0.1.0.tar.gz"
+hash = "sha256-Iw2kwl07R8vJh3FgZeW61FGNotQQwAY4VFuFhQCVhgk="
+typstDeps = [
+    "ctheorems_1_1_3",
+]
+description = "Thesis at the Faculty of Mathematics and Physics, Charles University, Prague"
+license = [
+    "MIT",
+]
+homepage = "https://git.brloh.is/petrvel/awesome-mff-cuni"
+
 [axiom."0.1.0"]
 url = "https://packages.typst.org/preview/axiom-0.1.0.tar.gz"
 hash = "sha256-X3oNohSxztgI2VM51ascgXgVwegIlKT6GaXXnNAvdmI="
@@ -2143,6 +2178,18 @@ license = [
 ]
 homepage = "https://github.com/SimonBure/axiom"
 
+[axiomst."0.2.1"]
+url = "https://packages.typst.org/preview/axiomst-0.2.1.tar.gz"
+hash = "sha256-fBnNsF02s/sEP8DYTEA5tAEId0tJH33p11lLhoaQf64="
+typstDeps = [
+    "showybox_2_0_4",
+]
+description = "Academic homework and presentation slides template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rezaarezvan/axiomst"
+
 [axiomst."0.2.0"]
 url = "https://packages.typst.org/preview/axiomst-0.2.0.tar.gz"
 hash = "sha256-ybl0v51WBzb5BZTq0F8FQX/as8Q+ET0bcInejK/OpqM="
@@ -3141,6 +3188,16 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-blinky"
 
+[bloated-neurips."0.8.0"]
+url = "https://packages.typst.org/preview/bloated-neurips-0.8.0.tar.gz"
+hash = "sha256-pRHdBzn1FPdIN0qXNM1DSQ9W8eq4X3LkIClUVcNrtgo="
+typstDeps = []
+description = "NeurIPS-style paper template to publish at the Conference and Workshop on\nNeural Information Processing Systems"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daskol/typst-templates"
+
 [bloated-neurips."0.7.0"]
 url = "https://packages.typst.org/preview/bloated-neurips-0.7.0.tar.gz"
 hash = "sha256-9keS/3dURmiljmkXje5HEnrGRclAPsclMFry8IEEA54="
@@ -3193,6 +3250,16 @@ license = [
 ]
 homepage = "https://github.com/daleione/blockcell"
 
+[blockst."0.2.0"]
+url = "https://packages.typst.org/preview/blockst-0.2.0.tar.gz"
+hash = "sha256-CPJfG++y2NXbdFRsMxjE2MyGjywVd4CpP9NCnVTONc0="
+typstDeps = []
+description = "Render Scratch-style blocks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/blockst"
+
 [blockst."0.1.0"]
 url = "https://packages.typst.org/preview/blockst-0.1.0.tar.gz"
 hash = "sha256-32T2QAleiOZZ1tFREdvsv3wos8oP01GpM8P0KJuXFV0="
@@ -3203,6 +3270,30 @@ license = [
 ]
 homepage = "https://github.com/Loewe1000/blockst"
 
+[bluenote-ist."0.1.1"]
+url = "https://packages.typst.org/preview/bluenote-ist-0.1.1.tar.gz"
+hash = "sha256-WmxgjBEQMulU6rAZ/F88w1xaKJQVHSaTfmknvfklkJA="
+typstDeps = [
+    "numbly_0_1_0",
+    "touying_0_7_3",
+]
+description = "Seminar slides at the Institute of Science Tokyo"
+license = [
+    "MIT",
+]
+
+[bluenote-ist."0.1.0"]
+url = "https://packages.typst.org/preview/bluenote-ist-0.1.0.tar.gz"
+hash = "sha256-CaRN+GQn6SUrgB2DS7SoxSl0/t0PeMqxe8cOFZDRZrA="
+typstDeps = [
+    "numbly_0_1_0",
+    "touying_0_7_2",
+]
+description = "Seminar slides at the Institute of Science Tokyo"
+license = [
+    "MIT",
+]
+
 [board-n-pieces."0.9.0"]
 url = "https://packages.typst.org/preview/board-n-pieces-0.9.0.tar.gz"
 hash = "sha256-al0YD3QVzCTSLoDpNPKeRNhNIMzkKigDtenEuMKZVwQ="
@@ -3321,6 +3412,18 @@ license = [
 ]
 homepage = "https://github.com/LucaCiucci/bob-typ"
 
+[bone."0.1.0"]
+url = "https://packages.typst.org/preview/bone-0.1.0.tar.gz"
+hash = "sha256-ufg5R3huYGdc4jm4YVJXyFDNXJCKwLaZz+1qBVjeB2U="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "A package to draw structural analysis and kinematic diagrams"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://codeberg.org/grangelouis/bone"
+
 [bone-resume."0.3.1"]
 url = "https://packages.typst.org/preview/bone-resume-0.3.1.tar.gz"
 hash = "sha256-ExZTdl1lFzyqLs8hyV55awurZ7ITRo5bHuc++YpYM7A="
@@ -3400,6 +3503,24 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."3.1.1"]
+url = "https://packages.typst.org/preview/bookly-3.1.1.tar.gz"
+hash = "sha256-Vn6lpfnmposJzEpMph/Ev9KfiBELfTrAD23V51fLXzE="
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
 [bookly."3.1.0"]
 url = "https://packages.typst.org/preview/bookly-3.1.0.tar.gz"
 hash = "sha256-naxtI0cJfWQ6GiZO5MDuItfGqzAo4pPnkOXWogEBYjQ="
@@ -3740,6 +3861,18 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
+[brilliant-cv."4.0.1"]
+url = "https://packages.typst.org/preview/brilliant-cv-4.0.1.tar.gz"
+hash = "sha256-4VKrhm5fQg9dJoXYLqvb/+kKuGzB4klWtHawKZ/C7CA="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
 [brilliant-cv."3.3.0"]
 url = "https://packages.typst.org/preview/brilliant-cv-3.3.0.tar.gz"
 hash = "sha256-L1Y8wjiZah/KMUsVVKikf2rMtw3Q4OsacL4tepdwuMo="
@@ -4309,6 +4442,16 @@ license = [
 ]
 homepage = "https://github.com/knuesel/callisto"
 
+[calloutly."1.1.0"]
+url = "https://packages.typst.org/preview/calloutly-1.1.0.tar.gz"
+hash = "sha256-0F6IRJa4trVMSOCNLZ1UzfQ4zmvkP7gxfHL69jk3VdA="
+typstDeps = []
+description = "Create customizable Markdown-style Callouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Alpha9463/typst-callout"
+
 [calloutly."1.0.0"]
 url = "https://packages.typst.org/preview/calloutly-1.0.0.tar.gz"
 hash = "sha256-DlcM6IksbBoXbyT2Dn2nmLJWhWQ8B34dzzxO0xFkQgQ="
@@ -4383,6 +4526,30 @@ license = [
 ]
 homepage = "https://github.com/VincentTam/pycantonese-parser"
 
+[cap-able."0.1.0"]
+url = "https://packages.typst.org/preview/cap-able-0.1.0.tar.gz"
+hash = "sha256-HYKhutXlxFYdkSu5+BpynmyaUnNWCx2emHWRDc8ARmg="
+typstDeps = [
+    "tablem_0_3_0",
+]
+description = "Professional three-line tables and figures with bilingual captions, continued tables/figures, subfigures, and 25+ language support for academic documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-cap-able"
+
+[cap-able."0.0.2"]
+url = "https://packages.typst.org/preview/cap-able-0.0.2.tar.gz"
+hash = "sha256-omVA2eYF55lnlgP5M466KkOIZvdEnnuS6Jj1K7EWYIs="
+typstDeps = [
+    "tablem_0_3_0",
+]
+description = "Professional three-line tables and figures with bilingual captions, continued tables/figures, subfigures, and 25+ language support for academic documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-cap-able"
+
 [cap-able."0.0.1"]
 url = "https://packages.typst.org/preview/cap-able-0.0.1.tar.gz"
 hash = "sha256-4kAQOkYi5T6Ch8R8lPFPoSpJ7GITGu3dwUBNZ7u5Ro8="
@@ -5061,6 +5228,16 @@ license = [
 ]
 homepage = "https://github.com/csimide/SEU-Typst-Template"
 
+[chef-cookbook."0.3.0"]
+url = "https://packages.typst.org/preview/chef-cookbook-0.3.0.tar.gz"
+hash = "sha256-APKz/NWasu4lOeps8Rd/Xaq5qPKJ5h6td+GN1pM2S6Q="
+typstDeps = []
+description = "Create simple recipe collections and cookbooks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Paulmue0/cookbook"
+
 [chef-cookbook."0.2.0"]
 url = "https://packages.typst.org/preview/chef-cookbook-0.2.0.tar.gz"
 hash = "sha256-J1Ml51ay/V1GYAperDxeSP/5cqXYIkYXAo7fm9o8WIY="
@@ -5135,6 +5312,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/chemicoms-paper"
 
+[cheq."0.3.1"]
+url = "https://packages.typst.org/preview/cheq-0.3.1.tar.gz"
+hash = "sha256-ZvBXeudBgoDhLcRfLiQO1WyDZylvXzNxQe66qsqVNB8="
+typstDeps = []
+description = "Write markdown-like checklist easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/OrangeX4/typst-cheq"
+
 [cheq."0.3.0"]
 url = "https://packages.typst.org/preview/cheq-0.3.0.tar.gz"
 hash = "sha256-v/iuiH/dHNHTXRF9beWMQ61GCyo1qBh6/mSbrjhYUxw="
@@ -5326,6 +5513,16 @@ license = [
 ]
 homepage = "https://github.com/soxfox42/chordish"
 
+[chordx."0.7.0"]
+url = "https://packages.typst.org/preview/chordx-0.7.0.tar.gz"
+hash = "sha256-BtSAZgbtM9qnom95CVJWWAW6a5OMQvT8hbx2vFG8Ak0="
+typstDeps = []
+description = "A package to write song lyrics with chord diagrams in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ljgago/typst-chords"
+
 [chordx."0.6.1"]
 url = "https://packages.typst.org/preview/chordx-0.6.1.tar.gz"
 hash = "sha256-qmXQLHMDGw98RjjzJnKPXTJTjjtRB1aR9teNeI4UEdE="
@@ -5908,6 +6105,28 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[classic-thesis-uct."0.1.1"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.1.tar.gz"
+hash = "sha256-LXxM8JARS/v/X0IwmpKFXdSMlB9wJTxbWfFL0C0Z3Xk="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
+[classic-thesis-uct."0.1.0"]
+url = "https://packages.typst.org/preview/classic-thesis-uct-0.1.0.tar.gz"
+hash = "sha256-4bdYUY7IpVaoUr+lVAx72JT111OYAboh4f8CsQqB0LY="
+typstDeps = []
+description = "PhD thesis at the University of Cape Town in the Classic Thesis tradition"
+license = [
+    "GPL-2.0-or-later",
+    "MIT-0",
+]
+homepage = "https://github.com/james-hepworth/classic-thesis-uct"
+
 [classic-tud-math-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/classic-tud-math-thesis-0.1.0.tar.gz"
 hash = "sha256-X4uqbg+mWkXzX/fgO+knjwvTTSqnzcNYC14fU9782T4="
@@ -6042,6 +6261,21 @@ license = [
 ]
 homepage = "https://github.com/NicolaiSchmid/clean-ats-cv"
 
+[clean-barm."1.0.1"]
+url = "https://packages.typst.org/preview/clean-barm-1.0.1.tar.gz"
+hash = "sha256-8nXyqAuxOuCivLVKedaof+uQAKjCjNJXxCQIDblrY8c="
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
 [clean-barm."1.0.0"]
 url = "https://packages.typst.org/preview/clean-barm-1.0.0.tar.gz"
 hash = "sha256-ojy672eEkugGw9Clq8GUNlNpKbokI6GOzoO8RohLmgE="
@@ -6270,6 +6504,20 @@ license = [
 ]
 homepage = "https://github.com/ahmed-bahlaoui/clean-ensam"
 
+[clean-fuh."0.1.0"]
+url = "https://packages.typst.org/preview/clean-fuh-0.1.0.tar.gz"
+hash = "sha256-ckiIOYHU7gy+CF8TQF/jmkCJAlfkFXqdG4l08uLt8h0="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_10",
+    "hydra_0_6_2",
+]
+description = "An inofficial Typst Template for University Hagen"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xxchillkroetexx/fuh-typst-template"
+
 [clean-hda."0.3.0"]
 url = "https://packages.typst.org/preview/clean-hda-0.3.0.tar.gz"
 hash = "sha256-4463tTJ+FQ2KyYEihSSYL/9/0KtoauqBl4yukzM794A="
@@ -6673,6 +6921,17 @@ license = [
 ]
 homepage = "https://codeberg.org/ruebe5w/clean-othaw"
 
+[clean-print-cv."0.1.0"]
+url = "https://packages.typst.org/preview/clean-print-cv-0.1.0.tar.gz"
+hash = "sha256-s2n3gMqsucEiXQj2x8Zo6vYh6N7tLHbg9OaYmTyo0nY="
+typstDeps = []
+description = "Create clean, print-friendly, YAML-driven CVs"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/guillermodotn/clean-print-cv"
+
 [clean-uoft-thesis."0.1.1"]
 url = "https://packages.typst.org/preview/clean-uoft-thesis-0.1.1.tar.gz"
 hash = "sha256-huXwGuCGWGowQ0pu2T5vgKMLVMOmuylsuA0/LIxj+6w="
@@ -7734,6 +7993,18 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/conjak"
 
+[consketcher."0.2.0"]
+url = "https://packages.typst.org/preview/consketcher-0.2.0.tar.gz"
+hash = "sha256-F5c9DXhksu4S/sEQ08AU6wYwKrUM8cZ6MRk8RsCX/iM="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "Draws control blocks using CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ivaquero/typst-consketcher"
+
 [consketcher."0.1.0"]
 url = "https://packages.typst.org/preview/consketcher-0.1.0.tar.gz"
 hash = "sha256-vKgtYoXFkZcAq4n8sGhTP+WR0o+/DAorlttKMwHObZI="
@@ -8714,6 +8985,20 @@ license = [
 ]
 homepage = "https://github.com/Jeomhps/datify-core"
 
+[deal-us-tfc-template."1.1.1"]
+url = "https://packages.typst.org/preview/deal-us-tfc-template-1.1.1.tar.gz"
+hash = "sha256-MA0TaARGT4PMYZYPhPKVSBEIYPLKiwYB/p4teJd22z8="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_1",
+    "hydra_0_6_2",
+    "outrageous_0_4_0",
+]
+description = "Template for TFCs at ETSII directed by the DEAL group"
+license = [
+    "MIT-0",
+]
+
 [deal-us-tfc-template."1.1.0"]
 url = "https://packages.typst.org/preview/deal-us-tfc-template-1.1.0.tar.gz"
 hash = "sha256-7km2ERzTY0oPKTZp+IxTr2DIaMr4VayB0kUZq6xvJ6w="
@@ -9421,6 +9706,16 @@ license = [
     "MIT",
 ]
 
+[digestify."0.2.0"]
+url = "https://packages.typst.org/preview/digestify-0.2.0.tar.gz"
+hash = "sha256-zhWY1dLELc/Rh8PiRKgY3FAAHbpHcJVyPuIVIa3gVGk="
+typstDeps = []
+description = "A blazing fast cryptographic hash package for Typst, powered by WebAssembly"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ParaN3xus/digestify"
+
 [digestify."0.1.0"]
 url = "https://packages.typst.org/preview/digestify-0.1.0.tar.gz"
 hash = "sha256-Qc8OG1dYAsF2vgw0+APLNG/hrMqg/g05s+V/7zpnOGs="
@@ -9558,6 +9853,17 @@ license = [
 ]
 homepage = "https://github.com/Nifalu/dmi-basilea-thesis"
 
+[documenting-tbre."0.1.0"]
+url = "https://packages.typst.org/preview/documenting-tbre-0.1.0.tar.gz"
+hash = "sha256-wZ8ryncRj39atgnjzsZBpWbvGs37zyF0u/G7smKTRT4="
+typstDeps = [
+    "wordometer_0_1_5",
+]
+description = "A Typst template for Team Bath Racing Electric Documentation, has support for git-cliff changelogs and acronym tracking"
+license = [
+    "MIT",
+]
+
 [dovenv."0.1.0"]
 url = "https://packages.typst.org/preview/dovenv-0.1.0.tar.gz"
 hash = "sha256-H0yY6dW6FwFTkTE6K8A0UmjSbPbIFuh+RH2ggD6JbZw="
@@ -9637,6 +9943,16 @@ license = [
     "Unlicense",
 ]
 
+[dragonling."0.3.0"]
+url = "https://packages.typst.org/preview/dragonling-0.3.0.tar.gz"
+hash = "sha256-jbn/XMhBEAKZi5c2In3eqVz6Dec7eYGFbRJ+oH/E0nk="
+typstDeps = []
+description = "For creating Dungeons & Dragons 5E content including adventures, stat blocks, spell cards"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coljac/typst-dnd5e"
+
 [dragonling."0.2.0"]
 url = "https://packages.typst.org/preview/dragonling-0.2.0.tar.gz"
 hash = "sha256-9zRApaho2RpPKhMTjY6hAT+ZPOKxCMpa6b2iXl+mtDc="
@@ -9776,6 +10092,20 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[easy-wi-hwr."0.1.2"]
+url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.2.tar.gz"
+hash = "sha256-SzbOoiEBE2xXfQhMvWdZ+8YxtpXR0DJDraXd4+laIUE="
+typstDeps = [
+    "glossarium_0_5_10",
+    "linguify_0_5_0",
+    "mmdr_0_2_1",
+]
+description = "Paper template for HWR Berlin (Wirtschaftsinformatik"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lultoni/easy-wi-hwr"
+
 [easy-wi-hwr."0.1.1"]
 url = "https://packages.typst.org/preview/easy-wi-hwr-0.1.1.tar.gz"
 hash = "sha256-gWUB+bImYiPNxsURDAA9sbaqBqsJ/0KCEv6D4HFi61A="
@@ -10040,6 +10370,19 @@ license = [
     "MIT",
 ]
 
+[eggs."0.7.0"]
+url = "https://packages.typst.org/preview/eggs-0.7.0.tar.gz"
+hash = "sha256-vcgg3bVIGTPe1YDh2LZtcRlNIFiCE14lHboHSFItwoY="
+typstDeps = [
+    "elembic_1_1_1",
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.6.0"]
 url = "https://packages.typst.org/preview/eggs-0.6.0.tar.gz"
 hash = "sha256-R3+PHTaGSVm4kNWrtMW1lkheTKlvHkMA9sxBuHaqhDw="
@@ -10291,6 +10634,19 @@ license = [
 ]
 homepage = "https://github.com/PgBiel/elembic"
 
+[elsearticle."3.0.0"]
+url = "https://packages.typst.org/preview/elsearticle-3.0.0.tar.gz"
+hash = "sha256-h1hInT2dBFuu8hftVNxVOI6CA6kI+CPuUS6CLLx9zXc="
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
 [elsearticle."2.1.0"]
 url = "https://packages.typst.org/preview/elsearticle-2.1.0.tar.gz"
 hash = "sha256-PCJKHstprcidlbqhoy4QVB4ZOK1APhAtW0IkeLybkwI="
@@ -10566,6 +10922,16 @@ license = [
     "GPL-3.0-or-later",
 ]
 
+[endfield-doc."0.1.1"]
+url = "https://packages.typst.org/preview/endfield-doc-0.1.1.tar.gz"
+hash = "sha256-xruMhvMEVHx2aglikhTZwMyV5sLJIzS0Usaf9m08e+Y="
+typstDeps = []
+description = "A4 document theme styled after the Arknights: Endfield aesthetic"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ives-Natsume/typst-endfield-doc-theme.git"
+
 [endfield-doc."0.1.0"]
 url = "https://packages.typst.org/preview/endfield-doc-0.1.0.tar.gz"
 hash = "sha256-jXypE1mpEr7pP92ebnh3dHzm8l3SAXx8bkWdsEYft6Q="
@@ -10699,6 +11065,16 @@ license = [
 ]
 homepage = "https://github.com/7ijme/eqalc"
 
+[eqrun."0.1.0"]
+url = "https://packages.typst.org/preview/eqrun-0.1.0.tar.gz"
+hash = "sha256-nGpz7rKbIIRVImqKneVfM4993c+LuTFaF3ddeqPTZMc="
+typstDeps = []
+description = "Evaluate equations, use the results in further equations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/snlxnet/eqrun"
+
 [equate."0.3.2"]
 url = "https://packages.typst.org/preview/equate-0.3.2.tar.gz"
 hash = "sha256-WogaNLFpCsysRfkwnxph0OVFJGs9CTKQYYAG9+7xKhA="
@@ -10900,6 +11276,18 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-etykett"
 
+[euler-math."0.1.0"]
+url = "https://packages.typst.org/preview/euler-math-0.1.0.tar.gz"
+hash = "sha256-IYOyrMUl8rLQmS5nLb0oK4GE0KLRANG5bR/GZDEwFrw="
+typstDeps = [
+    "theorion_0_6_0",
+]
+description = "Modern and robust Math Olympiad problems and exams template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gmborjasb/euler-math"
+
 [examify."0.1.1"]
 url = "https://packages.typst.org/preview/examify-0.1.1.tar.gz"
 hash = "sha256-1dgSCLdqpxvX9/eVDAG83hkwlMpJfyrWEk2SqNFHjYQ="
@@ -11420,6 +11808,18 @@ license = [
 ]
 homepage = "https://github.com/han190/fancy-affil"
 
+[fancy-cookbook."2.1.0"]
+url = "https://packages.typst.org/preview/fancy-cookbook-2.1.0.tar.gz"
+hash = "sha256-fku8Y/m2TJr3NjUA2TLkyqI8XrMLfPG66NilYMfuZAQ="
+typstDeps = [
+    "datify_1_0_1",
+]
+description = "Create simple recipe collections and cookbooks in color and your language"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Ajrarn/fancy-cookbook"
+
 [fancy-cookbook."2.0.0"]
 url = "https://packages.typst.org/preview/fancy-cookbook-2.0.0.tar.gz"
 hash = "sha256-rsNVo/c1kVyqZryIuFS5PG+FWORvdopfNs5xJvi99TE="
@@ -11516,6 +11916,18 @@ license = [
 ]
 homepage = "https://github.com/dei-layborer/o-rly-typst"
 
+[ferrmat."0.1.2"]
+url = "https://packages.typst.org/preview/ferrmat-0.1.2.tar.gz"
+hash = "sha256-qiMKwxldWpW0nPtggaGu/TISLPJ5W5hTVPmWriySDzo="
+typstDeps = [
+    "cetz_0_4_0",
+]
+description = "Visual toolkit for Typst in Portuguese: heading themes with color palettes, math environments, decorative boxes, Gantt charts, exams and annotations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/3sdras/ferrmat"
+
 [ferrmat."0.1.0"]
 url = "https://packages.typst.org/preview/ferrmat-0.1.0.tar.gz"
 hash = "sha256-1lm2LlHeBY3e73S4cZGF+GcNd8O9FcrJErU4REg9uB4="
@@ -11687,6 +12099,30 @@ license = [
 ]
 homepage = "https://github.com/itpyi/typst-plot"
 
+[fine-lncs."0.5.1"]
+url = "https://packages.typst.org/preview/fine-lncs-0.5.1.tar.gz"
+hash = "sha256-5i6itNAeT7qsoL3x/u4VOVFto0BYOc+8aG2CcITwT8o="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
+[fine-lncs."0.5.0"]
+url = "https://packages.typst.org/preview/fine-lncs-0.5.0.tar.gz"
+hash = "sha256-BdDOYy6rFsJAzQM7ki4feGtiH3WACZ/HMuXTpUWNYY4="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
 [fine-lncs."0.4.0"]
 url = "https://packages.typst.org/preview/fine-lncs-0.4.0.tar.gz"
 hash = "sha256-5MLCrwPQTIbHrqXURRf8VZyenO9kJIYvtjAvMmw7AHc="
@@ -12380,6 +12816,15 @@ license = [
 ]
 homepage = "https://github.com/Tetragramm/flying-circus-typst-template"
 
+[folklore."0.1.0"]
+url = "https://packages.typst.org/preview/folklore-0.1.0.tar.gz"
+hash = "sha256-fgQlBk6QjRBDOWGIY5bKuo+265j1gIPY/NIgTD1aX+M="
+typstDeps = []
+description = "Typeset fiction novels, with facilities for author commentary"
+license = [
+    "MIT",
+]
+
 [fontawesome."0.6.0"]
 url = "https://packages.typst.org/preview/fontawesome-0.6.0.tar.gz"
 hash = "sha256-17IcZiVwT6xCucSIi5kfMDqWG1a503vVyLiiaTyoASU="
@@ -12485,6 +12930,16 @@ license = [
 ]
 homepage = "https://github.com/vsheg/formal"
 
+[formal-homework."0.1.1"]
+url = "https://packages.typst.org/preview/formal-homework-0.1.1.tar.gz"
+hash = "sha256-sexh6p/N3ZNTGyo+9kDMDsmD5WUEAQMfEdyU2gYoCbc="
+typstDeps = []
+description = "Submit homeworks with simplicity and formality"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/daqnal/formal-homework"
+
 [formal-homework."0.1.0"]
 url = "https://packages.typst.org/preview/formal-homework-0.1.0.tar.gz"
 hash = "sha256-F0qbqrtJGpBJ1TLsADfg0KwVMkiSktk9xlfHjIBX0CQ="
@@ -13283,6 +13738,18 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.10.0"]
+url = "https://packages.typst.org/preview/genotypst-0.10.0.tar.gz"
+hash = "sha256-0IQS3A7P14ZFxcFmki1tUEN6Suk8IkY4RUntHBr1idA="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.9.0"]
 url = "https://packages.typst.org/preview/genotypst-0.9.0.tar.gz"
 hash = "sha256-2xolKSP1CDCv1qdRL00cWAVtBJgS1U6nYyt9cl+ypHM="
@@ -13587,6 +14054,18 @@ license = [
 ]
 homepage = "https://github.com/2color/typst-german-fx-invoice"
 
+[gh-minimal-slides."0.1.0"]
+url = "https://packages.typst.org/preview/gh-minimal-slides-0.1.0.tar.gz"
+hash = "sha256-WpoRyeGABC56wgXQj7A4GyeZVFbhKaNMmfbtdEyWCGU="
+typstDeps = [
+    "touying_0_7_3",
+]
+description = "Style slides as a rendered GitHub README"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xingjian-zhang/gh-minimal-slides"
+
 [gibz-script."0.1.0"]
 url = "https://packages.typst.org/preview/gibz-script-0.1.0.tar.gz"
 hash = "sha256-EeO7J3h6bv3HWPRPIZ6cC5dIIAq0HCHqIqP+FXkjUcA="
@@ -15994,6 +16473,16 @@ license = [
 ]
 homepage = "https://github.com/ShabbyGayBar/hitec"
 
+[homiework."0.1.0"]
+url = "https://packages.typst.org/preview/homiework-0.1.0.tar.gz"
+hash = "sha256-zWiAxdMCD2gvlhv24dbK7MPTDVOfGBs29osc711s018="
+typstDeps = []
+description = "Homework template for university students"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tcfollett/homework-template"
+
 [hsmz-thesis-unofficial."0.3.0"]
 url = "https://packages.typst.org/preview/hsmz-thesis-unofficial-0.3.0.tar.gz"
 hash = "sha256-UDRRyoaZUwvQ5p4U309e94AnQ3k4HD1whvx+xL91wWM="
@@ -16061,6 +16550,18 @@ license = [
 ]
 homepage = "https://github.com/HTL3R-Typst/htl3r-da"
 
+[htlium."1.1.1"]
+url = "https://packages.typst.org/preview/htlium-1.1.1.tar.gz"
+hash = "sha256-xwd8R9qyhLGEyv01Yp+NfKumH6APpbnkGHMuQ+WvWdI="
+typstDeps = [
+    "icu-datetime_0_2_2",
+]
+description = "A template for school protocols, designed for HTL Salzburg, but adaptable to other schools as well"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DeltaAT/htl-protocol"
+
 [htlwienwest-da."0.3.3"]
 url = "https://packages.typst.org/preview/htlwienwest-da-0.3.3.tar.gz"
 hash = "sha256-MFvkmwBGhKRC1308oznAnKWAT1fKuo0l00hmHw/Vljk="
@@ -17389,6 +17890,21 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.3.0"]
+url = "https://packages.typst.org/preview/invoice-pro-0.3.0.tar.gz"
+hash = "sha256-rRLJOZ5MZCFf77l5lt22ckeqs0vME64xJb+vl5uNsrE="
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
 [invoice-pro."0.2.0"]
 url = "https://packages.typst.org/preview/invoice-pro-0.2.0.tar.gz"
 hash = "sha256-bV/9IGp/8gpOwOKmwDmpzNFMguvJbH1/UIgINtJQnHQ="
@@ -17455,6 +17971,18 @@ license = [
     "MIT",
 ]
 
+[ioppub."0.1.1"]
+url = "https://packages.typst.org/preview/ioppub-0.1.1.tar.gz"
+hash = "sha256-XJuLIadzoJW8VblO9Q8gWkJA7Equ2mQ83jbWzMEsAoE="
+typstDeps = [
+    "equate_0_3_2",
+]
+description = "IOP Publishing article template for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/munechika-koyo/ioppub"
+
 [ioppub."0.1.0"]
 url = "https://packages.typst.org/preview/ioppub-0.1.0.tar.gz"
 hash = "sha256-Sv3iJjQShjHbZtrC6gynLvPhmq38tSMD3z7/22XRo8o="
@@ -18240,6 +18768,19 @@ license = [
 ]
 homepage = "https://github.com/raygo0312/jastylest.git"
 
+[jastylest-zh."0.1.2"]
+url = "https://packages.typst.org/preview/jastylest-zh-0.1.2.tar.gz"
+hash = "sha256-QGrUdAI86Xivg1nJJXbcyedIi6h9nQuMTWGp4nMU4Jo="
+typstDeps = [
+    "cjk-unbreak_0_1_1",
+    "pointless-size_0_1_1",
+]
+description = "Article optimized for Chinese typesetting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mike-unk/jastylest-zh.git"
+
 [jastylest-zh."0.1.1"]
 url = "https://packages.typst.org/preview/jastylest-zh-0.1.1.tar.gz"
 hash = "sha256-3uAg9oFE0K3dmNJqJHvVnreHTPmXPgsnmCPc1f8SfOQ="
@@ -18446,6 +18987,16 @@ license = [
 ]
 homepage = "https://git.kb28.ch/HEL/jumble"
 
+[jurlstify."0.1.0"]
+url = "https://packages.typst.org/preview/jurlstify-0.1.0.tar.gz"
+hash = "sha256-mnUFYSegR1Ytx3nI0JsSp8KxNTbwUnjy00lKgxAPdRk="
+typstDeps = []
+description = "URL typesetting with line-break opportunities, inspired by LaTeX's url package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-jurlstify"
+
 [jurz."0.1.0"]
 url = "https://packages.typst.org/preview/jurz-0.1.0.tar.gz"
 hash = "sha256-m/Mj05WArGW5YDoKNdyt1F0YQTS1Dz5Jw9er8w2vyas="
@@ -19568,6 +20119,36 @@ license = [
 ]
 homepage = "https://github.com/Sematre/typst-letter-pro"
 
+[letterloom."3.0.0"]
+url = "https://packages.typst.org/preview/letterloom-3.0.0.tar.gz"
+hash = "sha256-Wy99MXOeF+tpIFbNxXm2I8xHJVvfZXQKwjDZLG/riPs="
+typstDeps = []
+description = "A highly customizable template for polished and professional letters"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/letterloom"
+
+[letterloom."2.1.0"]
+url = "https://packages.typst.org/preview/letterloom-2.1.0.tar.gz"
+hash = "sha256-jONbw7JhT47sBobqYTY5Z2CFTilvyovXRcfVlC6slc0="
+typstDeps = []
+description = "The letterloom package is a user-friendly and customizable template designed to streamline the creation of professional-looking letters"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/letterloom"
+
+[letterloom."2.0.0"]
+url = "https://packages.typst.org/preview/letterloom-2.0.0.tar.gz"
+hash = "sha256-97XFhwoB8aDZs2t8xLJe47wSBhQo9DcvRAj3/xDedo8="
+typstDeps = []
+description = "The letterloom package is a user-friendly and customizable template designed to streamline the creation of professional-looking letters"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/letterloom"
+
 [letterloom."1.0.0"]
 url = "https://packages.typst.org/preview/letterloom-1.0.0.tar.gz"
 hash = "sha256-f15LQT7JF0NxpkNHACNrbLO1fJtyIHVYxxFETEkvEVk="
@@ -19986,6 +20567,16 @@ license = [
     "MIT",
 ]
 
+[loom."0.1.1"]
+url = "https://packages.typst.org/preview/loom-0.1.1.tar.gz"
+hash = "sha256-VW1jJF9OtFQ01ZERhZiVETEU+Dkx7mPWy8I/OLHPhJ8="
+typstDeps = []
+description = "A meta-engine for reactive documents, bidirectional data flow, and global state management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leonieziechmann/loom"
+
 [loom."0.1.0"]
 url = "https://packages.typst.org/preview/loom-0.1.0.tar.gz"
 hash = "sha256-ZIq/CpRRe+52A4MHCXcgz+Z+kH1Ook+rypVXn+knp60="
@@ -20252,6 +20843,16 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-presets."1.3.0"]
+url = "https://packages.typst.org/preview/malos-presets-1.3.0.tar.gz"
+hash = "sha256-6LNt7JeWRSuEwvGnK1e1B2vmyVo0SsCxXgziIL1/NEg="
+typstDeps = []
+description = "A set of bare-bones presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-presets"
+
 [malos-presets."1.2.0"]
 url = "https://packages.typst.org/preview/malos-presets-1.2.0.tar.gz"
 hash = "sha256-PziN2OFY6MAi5z73YaXJ8QBD+mAHm+6rX518lZhBQrc="
@@ -20292,6 +20893,18 @@ license = [
 ]
 homepage = "https://github.com/lluchs/mandolin"
 
+[manifesto."0.2.0"]
+url = "https://packages.typst.org/preview/manifesto-0.2.0.tar.gz"
+hash = "sha256-a0wH3MPet0kUBYVfJywQUB68Y4kier2xBbsWI+ibt64="
+typstDeps = [
+    "zap_0_5_0",
+]
+description = "Create stunning documentation websites using native HTML export"
+license = [
+    "MPL-2.0",
+]
+homepage = "https://codeberg.org/grangelouis/manifesto"
+
 [manifesto."0.1.1"]
 url = "https://packages.typst.org/preview/manifesto-0.1.1.tar.gz"
 hash = "sha256-7O/ECFMbaW2EBjqX3wn/WXIfcLnWQTPYau6biwzrkVc="
@@ -20316,6 +20929,18 @@ license = [
 ]
 homepage = "https://github.com/l0uisgrange/manifesto"
 
+[mannot."0.3.3"]
+url = "https://packages.typst.org/preview/mannot-0.3.3.tar.gz"
+hash = "sha256-J/3lXe+tRQ9kDma1mplsMPQ0UKtikk8pTMde1QwdsSg="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "A package for marking and annotating in math blocks"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ryuryu-ymj/mannot"
+
 [mannot."0.3.2"]
 url = "https://packages.typst.org/preview/mannot-0.3.2.tar.gz"
 hash = "sha256-/8Nj4YOn8yEc800mJZYFwIOFMJriPtNuio4Cj3gsIR8="
@@ -21084,6 +21709,19 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/meander.typ"
 
+[mechanical-system-cetz-34j."1.1.5"]
+url = "https://packages.typst.org/preview/mechanical-system-cetz-34j-1.1.5.tar.gz"
+hash = "sha256-H9jq/g2tCJP/D3ZpK1PxnF54KNev6RaobJzcMJlAtzA="
+typstDeps = [
+    "cetz_0_4_2",
+    "cetz_0_5_0",
+]
+description = "CeTZ library for drawing mechanical systems"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/34j/typst-cetz-mechanical-system"
+
 [mechanical-system-cetz-34j."0.1.0"]
 url = "https://packages.typst.org/preview/mechanical-system-cetz-34j-0.1.0.tar.gz"
 hash = "sha256-PPoQ0Gy6Xh19JPPnL2uyGhVomZbOHOOUCFJDp/U/cTc="
@@ -21717,6 +22355,20 @@ license = [
 ]
 homepage = "https://github.com/lelimacon/typst-minimal-cv"
 
+[minimal-note."0.10.1"]
+url = "https://packages.typst.org/preview/minimal-note-0.10.1.tar.gz"
+hash = "sha256-wy+vT1yORhTNXkaa/RqZqCwq2T6N1cOfkLKXTh8HkR4="
+typstDeps = [
+    "algorithmic_1_0_7",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+]
+description = "Notes with colorful minimalism"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/Michel-Liao/minimal-note"
+
 [minimal-note."0.10.0"]
 url = "https://packages.typst.org/preview/minimal-note-0.10.0.tar.gz"
 hash = "sha256-bipnk5hl+qg3ejVq2Qxfo8iuRRApjZxIVTK/28rBmkY="
@@ -22129,6 +22781,16 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/mitex"
 
+[mmdr."0.2.2"]
+url = "https://packages.typst.org/preview/mmdr-0.2.2.tar.gz"
+hash = "sha256-XhUOJ+rCjIjTD+lMWHUtfVm+1AHnfSjpMy2A/mXdb90="
+typstDeps = []
+description = "A Typst plugin to render Mermaid diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HSGamer/typst-mmdr"
+
 [mmdr."0.2.1"]
 url = "https://packages.typst.org/preview/mmdr-0.2.1.tar.gz"
 hash = "sha256-QjxGCTj4mIDwXAg6tiDL88Lnp/quQ1tOcspzqF7SywI="
@@ -23960,6 +24622,36 @@ license = [
 ]
 homepage = "https://github.com/Duolei-Wang/sustech-thesis-typst"
 
+[modern-swjtu-thesis."0.1.3"]
+url = "https://packages.typst.org/preview/modern-swjtu-thesis-0.1.3.tar.gz"
+hash = "sha256-QDBoy3Qf/JrKV3MpIZ7fuU/122tOOFiY2oMBpQTVKPE="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+    "pinit_0_2_2",
+    "tablex_0_0_9",
+]
+description = " A modern Typst template for the thesis of Southwest Jiaotong University (SWJTU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/somnus0917/modern-swjtu-thesis"
+
+[modern-swjtu-thesis."0.1.2"]
+url = "https://packages.typst.org/preview/modern-swjtu-thesis-0.1.2.tar.gz"
+hash = "sha256-7Moos7witAMlMl/FAqlLaZYhBEkpmmsQYGgt/RHnCjQ="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+    "pinit_0_2_2",
+    "tablex_0_0_9",
+]
+description = " A modern Typst template for the thesis of Southwest Jiaotong University (SWJTU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/somnus0917/modern-swjtu-thesis"
+
 [modern-sysu-thesis."0.4.1"]
 url = "https://packages.typst.org/preview/modern-sysu-thesis-0.4.1.tar.gz"
 hash = "sha256-QTEXNJQ0fY3loIBewro0QWpYqyYwJ8bxXsasr80pV8E="
@@ -24418,6 +25110,16 @@ license = [
 ]
 homepage = "https://github.com/eduardz1/unito-typst-template"
 
+[modern-upc-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-upc-thesis-0.1.0.tar.gz"
+hash = "sha256-KurwgQb1IyhSt8kasgysDUUoPkuoL+WbJCmiCQnfP3M="
+typstDeps = []
+description = "中国石油大学（华东）本科毕设论文 Typst 模板。A Typst template for bachelor's thesis of China University of Petroleum (East China"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ttOwwA/ts-upc-thesis-typst"
+
 [modern-ustc-proposal."0.0.1"]
 url = "https://packages.typst.org/preview/modern-ustc-proposal-0.0.1.tar.gz"
 hash = "sha256-T8Ww9uol1majaqFX1maCoEyakAse5lOX74dagYyihWU="
@@ -24604,6 +25306,22 @@ license = [
 ]
 homepage = "https://github.com/Timmycheng/wku-thesis"
 
+[modern-xmu-thesis."0.2.2"]
+url = "https://packages.typst.org/preview/modern-xmu-thesis-0.2.2.tar.gz"
+hash = "sha256-N1nubaBafT8DJObv8XBOpv5dAqI5Chco9EebruAnbIk="
+typstDeps = [
+    "hydra_0_6_2",
+    "i-figured_0_2_4",
+    "metalogo_1_2_0",
+    "numbly_0_1_0",
+    "zebraw_0_6_3",
+]
+description = "厦门大学学位论文模板。Modern Xiamen University Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HPCesia/modern-xmu-thesis"
+
 [modern-xmu-thesis."0.2.1"]
 url = "https://packages.typst.org/preview/modern-xmu-thesis-0.2.1.tar.gz"
 hash = "sha256-Vb4HmFiK9iAsCKydWL286nxT0KVkr/YJnAyRXWbI+ok="
@@ -24669,6 +25387,24 @@ license = [
 ]
 homepage = "https://github.com/Woodman3/modern-ysu-thesis"
 
+[modern-zhaw-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.4.0.tar.gz"
+hash = "sha256-fLxRlgVQy1Z58VRV6DOm30TdlE4VIoQ5aKGZn/A4vbc="
+typstDeps = [
+    "biceps_0_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_1",
+    "glossy_0_9_1",
+    "tieflang_0_1_0",
+]
+description = "Comprehensive template for ZHAW academic works (theses, exercises, reports...), adapted from the official branding and guidelines"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
+
 [modern-zhaw-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.3.0.tar.gz"
 hash = "sha256-/o1pv0ckiFgzB6MDW6ZI57lAV9BmXWEs+BChKyIDwUg="
@@ -24961,6 +25697,19 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/Typst-CV-Resume"
 
+[modiagram."0.1.1"]
+url = "https://packages.typst.org/preview/modiagram-0.1.1.tar.gz"
+hash = "sha256-rzEU23aDkktD7FxpNrBlwGZLA1h2jsKucfyDMljaIXE="
+typstDeps = [
+    "cetz_0_4_2",
+    "zero_0_6_1",
+]
+description = "Draw molecular orbital and energy pathway diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Typsium/modiagram"
+
 [modiagram."0.1.0"]
 url = "https://packages.typst.org/preview/modiagram-0.1.0.tar.gz"
 hash = "sha256-MT7isp213FNeTFKHaUwrMB3IA5sbmTqUFscWl5dxDXE="
@@ -25122,6 +25871,16 @@ license = [
 ]
 homepage = "https://github.com/frozolotl/muchpdf"
 
+[muddy-mit-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/muddy-mit-thesis-0.2.0.tar.gz"
+hash = "sha256-mL4otkZyH4hVH9VLgvA+UKOQ+SbXgfXms0A3wdWN4Dw="
+typstDeps = []
+description = "Typst port of the MIT mitthesis LaTeX template (v1.22). Produces a thesis document conforming to MIT Libraries dissertation formatting requirements"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/joshpoll/muddy-mit-thesis"
+
 [muddy-mit-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/muddy-mit-thesis-0.1.0.tar.gz"
 hash = "sha256-DrNLpbj4gGaMH8/NqHQQIE78wMJbE5hMpqSjKwIHvms="
@@ -25318,6 +26077,40 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/natrix"
 
+[navigator."0.1.5"]
+url = "https://packages.typst.org/preview/navigator-0.1.5.tar.gz"
+hash = "sha256-7VgIBF/oAoFaI8xoHqFvQtxzzFX4shbR528S4pBZZMY="
+typstDeps = [
+    "diatypst_0_9_1",
+    "navigator_0_2_0",
+    "polylux_0_4_0",
+    "presentate_0_2_5",
+    "touying_0_7_3",
+    "typslides_1_3_3",
+]
+description = "Navigation tools for Typst presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-navigator"
+
+[navigator."0.1.4"]
+url = "https://packages.typst.org/preview/navigator-0.1.4.tar.gz"
+hash = "sha256-3L7iTJeoBZ9dyyCYfEcYRmx+hRCj9gF1t/7iwCsryXk="
+typstDeps = [
+    "diatypst_0_9_1",
+    "navigator_0_2_0",
+    "polylux_0_4_0",
+    "presentate_0_2_5",
+    "touying_0_7_3",
+    "typslides_1_3_3",
+]
+description = "Navigation tools for Typst presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-navigator"
+
 [navigator."0.1.3"]
 url = "https://packages.typst.org/preview/navigator-0.1.3.tar.gz"
 hash = "sha256-HzpFBeaaR/fRH5vaDsweLd/I0jsU6a1zRg86trh9gzI="
@@ -25386,6 +26179,19 @@ license = [
 ]
 homepage = "https://github.com/Haouo/NCKU-Thesis-Typst"
 
+[neat-cv."1.0.0"]
+url = "https://packages.typst.org/preview/neat-cv-1.0.0.tar.gz"
+hash = "sha256-dHwClZMBD5rCRfvgyGCOLF7vIrnT/70Wpaly4ZAXmWI="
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
 [neat-cv."0.7.0"]
 url = "https://packages.typst.org/preview/neat-cv-0.7.0.tar.gz"
 hash = "sha256-TwH9hf85+Sa03m2iD1pwPvleqv19zZClIJrdkViE6Lg="
@@ -25545,6 +26351,26 @@ license = [
 ]
 homepage = "https://codeberg.org/Andrew15-5/neat-timetable"
 
+[neat-tu-dublin."1.0.0"]
+url = "https://packages.typst.org/preview/neat-tu-dublin-1.0.0.tar.gz"
+hash = "sha256-1E69VCo7HCF5jniwTnXSbzWH5dHmcbNM6QLmsIWT7nU="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "decasify_0_11_3",
+    "fontawesome_0_6_0",
+    "subpar_0_2_2",
+    "wrap-it_0_1_1",
+]
+description = "Reports and theses for TU Dublin, derived from Angelo Nazzaro's amazing 'TypXidian' template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rjmurg/Neat-TU-Dublin"
+
 [neoplot."0.0.4"]
 url = "https://packages.typst.org/preview/neoplot-0.0.4.tar.gz"
 hash = "sha256-4uxGaRTa+chGnXjwqTF/LKB/Zw5lD06KXSueAvQzV0M="
@@ -25770,6 +26596,15 @@ license = [
 ]
 homepage = "https://github.com/nandac/niram-css"
 
+[non-unlabeled."0.1.0"]
+url = "https://packages.typst.org/preview/non-unlabeled-0.1.0.tar.gz"
+hash = "sha256-89+EAQrpMTjo7RHhr1HbkBQFq005up/A8OuFNiAymaI="
+typstDeps = []
+description = "Don't number unlabeled objects"
+license = [
+    "MIT",
+]
+
 [nonsense."0.1.0"]
 url = "https://packages.typst.org/preview/nonsense-0.1.0.tar.gz"
 hash = "sha256-MhY+xzfZ3HcdEd7NFVOIeGoip9+xZBTP4qt+Jo12lI4="
@@ -26055,6 +26890,32 @@ license = [
     "MIT",
 ]
 
+[ntust-thesis-unofficial."1.0.1"]
+url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.0.1.tar.gz"
+hash = "sha256-AKOT/+vE7C2QE2D//8faYmSba7Jme1nU6O0kaH3qPxQ="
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
+[ntust-thesis-unofficial."1.0.0"]
+url = "https://packages.typst.org/preview/ntust-thesis-unofficial-1.0.0.tar.gz"
+hash = "sha256-JI0y28SiUfErpIclLJwLkHwX7A915/MMVIodNQ+BAM4="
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
 [nulite."0.1.0"]
 url = "https://packages.typst.org/preview/nulite-0.1.0.tar.gz"
 hash = "sha256-K67G/vo5Fbm43MDi0TxNIhhktSTzjayEeyrbcejND84="
@@ -26067,6 +26928,16 @@ license = [
 ]
 homepage = "https://github.com/j-mueller/typst-vegalite"
 
+[num2words."0.1.0"]
+url = "https://packages.typst.org/preview/num2words-0.1.0.tar.gz"
+hash = "sha256-rImaIunyGukjRVf1Due8aff0C+SklvGmHRa+FP+76m8="
+typstDeps = []
+description = "Convert numbers to their written word form"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/mariovagomarzal/typst-num2words"
+
 [numberingx."0.0.1"]
 url = "https://packages.typst.org/preview/numberingx-0.0.1.tar.gz"
 hash = "sha256-js60ARCG8xaVtbF0iVm9Dx+nzISfNni78UUHyhi51Hw="
@@ -27301,6 +28172,16 @@ license = [
 ]
 homepage = "https://github.com/sebmestrallet/typst-paris-saclay-thesis-flat"
 
+[parize."0.1.0"]
+url = "https://packages.typst.org/preview/parize-0.1.0.tar.gz"
+hash = "sha256-7l2i0StYNFmESU8p2VQdj/mOXXGisoARLIv3HtXb5qM="
+typstDeps = []
+description = "Make block-level elements to be part of paragraphs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tianyi-smile/parize"
+
 [parsely."0.1.0"]
 url = "https://packages.typst.org/preview/parsely-0.1.0.tar.gz"
 hash = "sha256-7KqZ9d+ZcAOXCg8/Hww3WGBYoNot014M3Qc8f+ejioI="
@@ -29146,6 +30027,16 @@ license = [
 ]
 homepage = "https://github.com/miawinter98/hdm-thesis"
 
+[primaviz."0.6.0"]
+url = "https://packages.typst.org/preview/primaviz-0.6.0.tar.gz"
+hash = "sha256-05PMc9jmuR0JwRswMqgW36171w269Xmq8kTQpnrsmaY="
+typstDeps = []
+description = "A pure-Typst charting library with 50+ chart types, 6 themes, and zero dependencies — built entirely with native primitives"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/phiat/primaviz"
+
 [primaviz."0.5.3"]
 url = "https://packages.typst.org/preview/primaviz-0.5.3.tar.gz"
 hash = "sha256-O0xJbwwBpCGXEraQQ9kg5/+4OmM/346PwNZxitvRXEU="
@@ -29554,6 +30445,18 @@ license = [
 ]
 homepage = "https://github.com/ludwig-austermann/qcm"
 
+[qec-thrust."0.2.0"]
+url = "https://packages.typst.org/preview/qec-thrust-0.2.0.tar.gz"
+hash = "sha256-Dc9k1IJcENOSBtQnQfJ+M0LEIQaOaBAk80FTKlFS+O8="
+typstDeps = [
+    "cetz_0_4_0",
+]
+description = "A package for drawing quantum error correction codes with Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nzy1997/qec-thrust"
+
 [qec-thrust."0.1.2"]
 url = "https://packages.typst.org/preview/qec-thrust-0.1.2.tar.gz"
 hash = "sha256-5gSn0sAhF+OBBBx4C11vCiu/Lp/88YyTSDJIgN7G9QU="
@@ -29789,6 +30692,28 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/qooklet.git"
 
+[quan."0.1.0"]
+url = "https://packages.typst.org/preview/quan-0.1.0.tar.gz"
+hash = "sha256-fjw0vFO0gmqFPXuIUjyYH1BbSSNfHrUx8IPmocV82mI="
+typstDeps = []
+description = "Circled numbers / 带圈数字"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-quan"
+
+[quati-abnt."0.0.4"]
+url = "https://packages.typst.org/preview/quati-abnt-0.0.4.tar.gz"
+hash = "sha256-Ein4k3taWzZ6D1E3UTGyM5YCfjrpDzF3mEyXc3cFajM="
+typstDeps = [
+    "glossarium_0_5_10",
+]
+description = "Documents according to the Associação Brasileira de Normas Técnicas (ABNT"
+license = [
+    "AGPL-3.0-only",
+]
+homepage = "https://github.com/gabdumal/quati_abnt"
+
 [quati-abnt."0.0.2"]
 url = "https://packages.typst.org/preview/quati-abnt-0.0.2.tar.gz"
 hash = "sha256-1yccweNN/A+WEOnS9Il0pd5IlNahfrFwphuLHkWYEjU="
@@ -30466,6 +31391,16 @@ license = [
 ]
 homepage = "https://github.com/Ri-Nai/typst-rednote"
 
+[rexllent."0.4.1"]
+url = "https://packages.typst.org/preview/rexllent-0.4.1.tar.gz"
+hash = "sha256-HOp6HDjLSH9kLERCxsvZnxob+lCn+dzmT6eB5ejEY9c="
+typstDeps = []
+description = "Parsing xlsx file into a typst table, powered by wasm"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-rexllent"
+
 [rexllent."0.4.0"]
 url = "https://packages.typst.org/preview/rexllent-0.4.0.tar.gz"
 hash = "sha256-p8Q+sCQD/gAi77mPNuEUdONPQW7OqfrRmwyrIYGY6Xw="
@@ -30566,6 +31501,16 @@ license = [
 ]
 homepage = "https://github.com/hongjr03/typst-rexllent"
 
+[rezvan-chalmers-cse-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/rezvan-chalmers-cse-thesis-0.1.0.tar.gz"
+hash = "sha256-XiWpDWIBS/ISUADgmRQnKUSJMvGQG4LyTjzN6sJzgKg="
+typstDeps = []
+description = "Master's thesis at Chalmers/GU CSE"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rezaarezvan/rezvan-chalmers-cse-thesis"
+
 [rfc-vibe."0.1.0"]
 url = "https://packages.typst.org/preview/rfc-vibe-0.1.0.tar.gz"
 hash = "sha256-VsSxsq4j5+l4euhA7k977HSZOtuApGwp+Jwny9zpWm8="
@@ -31511,6 +32456,16 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scorify."0.3.0"]
+url = "https://packages.typst.org/preview/scorify-0.3.0.tar.gz"
+hash = "sha256-0H+YsKi6W91LSBRTMaFUZSkfyKcIeLuqi4hhE/1kSjU="
+typstDeps = []
+description = "Render professional sheet music directly in Typst documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/justinbornais/typst-sheet-music"
+
 [scorify."0.2.0"]
 url = "https://packages.typst.org/preview/scorify-0.2.0.tar.gz"
 hash = "sha256-FwdPe6a4s4ujOveN+j8B+LfG7z4t8q4XIAf28zF5C5g="
@@ -33049,6 +34004,16 @@ license = [
 ]
 homepage = "https://github.com/zhao-leo/BUPT-Report-Typst"
 
+[simple-cheatsheet."0.1.0"]
+url = "https://packages.typst.org/preview/simple-cheatsheet-0.1.0.tar.gz"
+hash = "sha256-0CMLRj+MOGwe7T1n8gLl6la/wPx6owTNyAc9PnJwYXM="
+typstDeps = []
+description = "Simple, customisable cheatsheet for exams and study notes"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-simple-cheatsheet"
+
 [simple-cvut-report."0.2.0"]
 url = "https://packages.typst.org/preview/simple-cvut-report-0.2.0.tar.gz"
 hash = "sha256-kmtCoNO2j8pEXAk1wNaCwZzyNlh/aQbqZLVaugw5zDo="
@@ -33086,6 +34051,18 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/simple-handout-template"
 
+[simple-hust-report."0.1.1"]
+url = "https://packages.typst.org/preview/simple-hust-report-0.1.1.tar.gz"
+hash = "sha256-3Q7/2obzZABG3jWDrk0XuqhDmKnSGGZqf1OXaJ1tgNQ="
+typstDeps = [
+    "lovelace_0_3_1",
+]
+description = "A experiment/project report template for HUST students(and also suitable for other schools"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kkkkkkeng/hust-report-template-typst"
+
 [simple-hust-report."0.1.0"]
 url = "https://packages.typst.org/preview/simple-hust-report-0.1.0.tar.gz"
 hash = "sha256-fxR79qbbGhXHqU3rgQacq/EY8Sc5X+HEcFND5qjUqmQ="
@@ -33261,6 +34238,18 @@ license = [
 ]
 homepage = "https://github.com/allgoewer/typst-packages"
 
+[simple-research-poster."0.2.0"]
+url = "https://packages.typst.org/preview/simple-research-poster-0.2.0.tar.gz"
+hash = "sha256-i3zPf23nDrqGK+zU+/VaPnpmlTZbV9jneIRN7pM6qb8="
+typstDeps = [
+    "valkyrie_0_2_2",
+]
+description = "Simple research poster"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/aneziac/simple-research-poster"
+
 [simple-research-poster."0.1.0"]
 url = "https://packages.typst.org/preview/simple-research-poster-0.1.0.tar.gz"
 hash = "sha256-qunQ04+3cEIqMUCrxKyhraJOORUet6zilfoqdCA1J8c="
@@ -33275,6 +34264,16 @@ license = [
 ]
 homepage = "https://github.com/aneziac/simple-research-poster"
 
+[simple-soc-report."0.1.0"]
+url = "https://packages.typst.org/preview/simple-soc-report-0.1.0.tar.gz"
+hash = "sha256-FDnHIE6KfWjbDMVUe9LnJtHGewu0N3211ajVr3I8/b0="
+typstDeps = []
+description = "Final Year Project report for NUS Computing (unofficial"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/tzyian/simple-soc-report"
+
 [simple-technical-resume."0.1.1"]
 url = "https://packages.typst.org/preview/simple-technical-resume-0.1.1.tar.gz"
 hash = "sha256-/P72crwL3pqiHqKCCuZy/lzvv86CYams967bTppcCrE="
@@ -33712,6 +34711,16 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[solo-lu-df."2.0.0"]
+url = "https://packages.typst.org/preview/solo-lu-df-2.0.0.tar.gz"
+hash = "sha256-bOugsyzWgNZwE0bsuxWH049MkXou59E8ysV0r7a3gUI="
+typstDeps = []
+description = "Write qualification papers, bachelor’s theses, and master’s theses for University of Latvia, Computer Science programme"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/kristoferssolo/LU-DF-Typst-Template"
+
 [solo-lu-df."1.1.2"]
 url = "https://packages.typst.org/preview/solo-lu-df-1.1.2.tar.gz"
 hash = "sha256-wOj28KaUxwRExEr2utFWsBTpcd/keTZVnzzvWl/VR6w="
@@ -34193,6 +35202,29 @@ license = [
 ]
 homepage = "https://github.com/aarquelle/stagehand"
 
+[starchy-junia."0.2.0"]
+url = "https://packages.typst.org/preview/starchy-junia-0.2.0.tar.gz"
+hash = "sha256-oZnMx0NzEMRmNCogZZHS1AWEWnKjkgmwQ7mvqVAa9ng="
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
+    "tidy_0_4_3",
+    "timeliney_0_4_0",
+    "zap_0_5_0",
+]
+description = "Report template based on JUNIA engineering school's writing charter — three models (base, light, expert), bilingual FR/EN, auto-numbered figures and equations"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
 [starchy-junia."0.1.8"]
 url = "https://packages.typst.org/preview/starchy-junia-0.1.8.tar.gz"
 hash = "sha256-0ZJLmkdzn1KR63jChZmESVWHm+ldevEvW34731jkiKs="
@@ -34448,6 +35480,18 @@ license = [
 ]
 homepage = "https://github.com/zh1-z/SJTU-Master-Midterm-Typst-Template"
 
+[steady-rvl-slides."0.1.0"]
+url = "https://packages.typst.org/preview/steady-rvl-slides-0.1.0.tar.gz"
+hash = "sha256-tcy8oFFJv6KPzLkPu5zQdmcwKB1FOvdQAqxD3x7yh9Y="
+typstDeps = [
+    "touying_0_7_0",
+]
+description = "RVL group meeting slides built on Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chiwei085/RVL-Typst-Template"
+
 [stellar-iac."0.5.0"]
 url = "https://packages.typst.org/preview/stellar-iac-0.5.0.tar.gz"
 hash = "sha256-lZqPmrK+Mdip7bI8h5UwgoMjC91AEWkuhAKKcHjU/Cg="
@@ -34512,6 +35556,16 @@ license = [
 ]
 homepage = "https://github.com/xbttkunhao/storytiles"
 
+[strangelion."0.1.0"]
+url = "https://packages.typst.org/preview/strangelion-0.1.0.tar.gz"
+hash = "sha256-OFbj2aj6ROVhVUcqNfMWDULBSrOB/RiwiFliL6ZyNbg="
+typstDeps = []
+description = "一个为本科生毕业论文设计的 Typst 排版模板。"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/strangelion/university-typst-template"
+
 [strath-maestrum."0.0.1"]
 url = "https://packages.typst.org/preview/strath-maestrum-0.0.1.tar.gz"
 hash = "sha256-XtcFheFuDXkNgwjXh9Rx7jVuKlfa3MjBWuYsKhf/H/g="
@@ -37697,6 +38751,21 @@ license = [
 ]
 homepage = "https://codeberg.org/a5s/toot"
 
+[touying."0.7.3"]
+url = "https://packages.typst.org/preview/touying-0.7.3.tar.gz"
+hash = "sha256-fZpwl/9+UnmVRcNR+0VBb/kydTmbYZ8t5KCOFzPR5Yg="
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
 [touying."0.7.2"]
 url = "https://packages.typst.org/preview/touying-0.7.2.tar.gz"
 hash = "sha256-Msyfdep3OLVhM1IeTtIdLDRTDrY+KiM1zxFGuH9cbv0="
@@ -38019,6 +39088,18 @@ license = [
 ]
 homepage = "https://github.com/touying-typ/touying"
 
+[touying-aqua."0.7.3"]
+url = "https://packages.typst.org/preview/touying-aqua-0.7.3.tar.gz"
+hash = "sha256-kG10nMJh96xDGQ/ukb04wscUB+nekbPo42miNOtfE1U="
+typstDeps = [
+    "touying_0_7_3",
+]
+description = "Aqua theme in Touying - a powerful package for creating presentation slides in Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/touying-typ/touying"
+
 [touying-aqua."0.7.2"]
 url = "https://packages.typst.org/preview/touying-aqua-0.7.2.tar.gz"
 hash = "sha256-up7pTwMd3Dslp2vYAp9ks8orHG/v8i+xwl9QmIW6OWU="
@@ -39882,6 +40963,16 @@ license = [
 ]
 homepage = "https://github.com/freundTech/typst-typearea"
 
+[typewind."0.2.0"]
+url = "https://packages.typst.org/preview/typewind-0.2.0.tar.gz"
+hash = "sha256-VCfjVlgz5sJZOKOGCpea27KeqAB+xkKo7dHl3B0KeAY="
+typstDeps = []
+description = "tailwindcss colors"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/C4illin/typewind"
+
 [typewind."0.1.0"]
 url = "https://packages.typst.org/preview/typewind-0.1.0.tar.gz"
 hash = "sha256-5metuBpxNEFLS0vx4SaL2hhNEJGDXWYlSq7OLmhyp34="
@@ -40032,6 +41123,16 @@ license = [
 ]
 homepage = "https://github.com/TeddyHuang-00/typpuccino"
 
+[typshade."0.1.0"]
+url = "https://packages.typst.org/preview/typshade-0.1.0.tar.gz"
+hash = "sha256-Q5l5zb/lNn27bMXmTqs6Uy3BRYnGkk5MXClWJmGz2LQ="
+typstDeps = []
+description = "Visualize multiple-sequence alignments for bioinformatics"
+license = [
+    "GPL-2.0-only",
+]
+homepage = "https://github.com/rice8y/typshade"
+
 [typsidian."0.0.3"]
 url = "https://packages.typst.org/preview/typsidian-0.0.3.tar.gz"
 hash = "sha256-E7c7NMfFMZ20lxD1eR2G5I2BJnxCmeQdi+zm6iKcX3c="
@@ -40619,6 +41720,16 @@ license = [
 ]
 homepage = "https://github.com/MarkV43/ufscholar"
 
+[ugm-presentation-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/ugm-presentation-unofficial-0.1.0.tar.gz"
+hash = "sha256-eh4BubETJRgYBdgN40n2wYb7z9vUg4UzVoXkEjuEw6k="
+typstDeps = []
+description = "Unofficial UGM presentation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fepfitra/ugm-presentation-unofficial"
+
 [umbra."0.1.1"]
 url = "https://packages.typst.org/preview/umbra-0.1.1.tar.gz"
 hash = "sha256-jWwsmOcVIPdlYkTHHCkViz4NqPM8KjqfHnQUQZxgiPQ="
@@ -40673,6 +41784,19 @@ license = [
 ]
 homepage = "https://github.com/typst/templates"
 
+[uni-ms-pres-schloss."0.1.0"]
+url = "https://packages.typst.org/preview/uni-ms-pres-schloss-0.1.0.tar.gz"
+hash = "sha256-hkEmnY4Jit5MbHWJaS2PgAwG55gVHDRBExCGsfJI50A="
+typstDeps = [
+    "ez-today_2_1_0",
+    "polylux_0_4_0",
+]
+description = "Unofficial Typst + Polylux presentation template in the style of the University of Muenster Schloss-Blue"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Woelkchen/uni-ms-pres-schloss/"
+
 [unichar."0.4.0"]
 url = "https://packages.typst.org/preview/unichar-0.4.0.tar.gz"
 hash = "sha256-lxUhgjs+n64yqG15Ao2NXnTaBZ1IFeuJKLaBP4eSCIw="
@@ -40739,6 +41863,18 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/unichar"
 
+[unidep."0.1.4"]
+url = "https://packages.typst.org/preview/unidep-0.1.4.tar.gz"
+hash = "sha256-+nJr2n+eSr7PBJE9IqHTe6lapWsXAJaQpP1iewZgG9s="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "Render beautiful, customizable Universal Dependencies (CoNLL-U) dependency trees"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/unidep"
+
 [unidep."0.1.3"]
 url = "https://packages.typst.org/preview/unidep-0.1.3.tar.gz"
 hash = "sha256-5bKKv7Z+t+5GyzA/ZlT9jBKOQO/Z6H6VOpgENS7eNpo="
@@ -40797,6 +41933,16 @@ license = [
 ]
 homepage = "https://github.com/sebastos1/unified-uia-thesis"
 
+[unify."0.8.0"]
+url = "https://packages.typst.org/preview/unify-0.8.0.tar.gz"
+hash = "sha256-BeHRD+ZAF+K+C5Pl36/KrVKrVZ50kYncS5VOhlSsWy8="
+typstDeps = []
+description = "Format numbers, units, and ranges correctly"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ChHecker/unify"
+
 [unify."0.7.1"]
 url = "https://packages.typst.org/preview/unify-0.7.1.tar.gz"
 hash = "sha256-1GvuZQ2u9Ty7hqFxdsVg3yJ/S6rFa/c0/HYjoR2PESA="
@@ -41328,6 +42474,18 @@ license = [
 ]
 homepage = "https://github.com/bkmashiro/ic-individual-project-typst"
 
+[unofficial-iitkgp-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-iitkgp-thesis-0.1.0.tar.gz"
+hash = "sha256-B+G7pdso/TD7m93x0y/GGNWWMVMGB9vJlMWJS6gVMH0="
+typstDeps = [
+    "hydra_0_6_2",
+]
+description = "Unofficial thesis and project reports for the Indian Institute of Technology Kharagpur"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rajeevvermaa/iitkgp-thesis"
+
 [unofficial-kth-thesis-proposal."0.2.0"]
 url = "https://packages.typst.org/preview/unofficial-kth-thesis-proposal-0.2.0.tar.gz"
 hash = "sha256-vLgD9GuMEqlbXicFiXnognYOwEkOGq/iNJb+P35gSTk="
@@ -41348,6 +42506,88 @@ license = [
 ]
 homepage = "https://github.com/cseas002/kth-thesis-proposal"
 
+[unofficial-monash-touying."0.1.1"]
+url = "https://packages.typst.org/preview/unofficial-monash-touying-0.1.1.tar.gz"
+hash = "sha256-wromtAxv9nlk3jlWvN7Q1SQn9B6KxKUiFtXqr7KXuCk="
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
+[unofficial-monash-touying."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-monash-touying-0.1.0.tar.gz"
+hash = "sha256-ufiWnTgiIkS3wz0ggtSzbwYTGaz9bCjkQQXaaVqXKgY="
+typstDeps = [
+    "frame-it_2_0_0",
+    "tidy_0_4_3",
+    "touying_0_7_3",
+    "zebraw_0_6_1",
+]
+description = "Monash-inspired academic slides for Touying"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Eryc123Y/unofficial-monash-slides-typst"
+
+[unofficial-ouc-bachelor-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.2.1.tar.gz"
+hash = "sha256-z2T4NzFDIgfdqBwK2DsPaZIkHAwQahO3+nvQpc5E/+g="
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
+[unofficial-ouc-bachelor-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.2.0.tar.gz"
+hash = "sha256-DfyXehog+L1VGQG5s1npGXBjKijVdSCvL3MUhHrP8gg="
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
+[unofficial-ouc-bachelor-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unofficial-ouc-bachelor-thesis-0.1.0.tar.gz"
+hash = "sha256-FLFPBTc+SbmcYTJlJ7i38sVOzeqMhkvdVnEG8OcJeZg="
+typstDeps = [
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+    "pointless-size_0_1_2",
+    "valkyrie_0_2_2",
+    "zebraw_0_6_1",
+]
+description = "Unofficial Bachelor thesis for Ocean University of China (OUC"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/ouc-bachelor-thesis"
+
 [unofficial-sdu-lab-report."0.1.1"]
 url = "https://packages.typst.org/preview/unofficial-sdu-lab-report-0.1.1.tar.gz"
 hash = "sha256-LOrmkPtvnH7dX3cozigXxdMc4KRRaaJ4lpp+Ad5n6Hw="
@@ -41449,6 +42689,19 @@ license = [
 ]
 homepage = "https://github.com/GrooveWJH/unofficial-sdu-thesis"
 
+[unofficial-sorbonne-presentation."0.4.0"]
+url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.4.0.tar.gz"
+hash = "sha256-I+JjtKnUnEzKN87KgNP+AHErDCgEap4ifMRIDXasmpg="
+typstDeps = [
+    "cetz_0_5_0",
+    "navigator_0_1_5",
+    "presentate_0_2_5",
+]
+description = "A unofficial structured presentation theme for Sorbonne University and IPLESP, based on presentate and navigator"
+license = [
+    "MIT",
+]
+
 [unofficial-sorbonne-presentation."0.3.1"]
 url = "https://packages.typst.org/preview/unofficial-sorbonne-presentation-0.3.1.tar.gz"
 hash = "sha256-S/bw84D3/Kv9WKSsiC9tZdYmwQRSA8U/JYoF5IU1C7k="
@@ -42544,6 +43797,18 @@ license = [
 ]
 homepage = "https://github.com/ShinoYumi/typst-vlna/"
 
+[vmesh."0.1.0"]
+url = "https://packages.typst.org/preview/vmesh-0.1.0.tar.gz"
+hash = "sha256-Sv604uTisP3r8RuwmvInka44T2eSri4PXdzeQteh/0Y="
+typstDeps = [
+    "cetz_0_5_0",
+]
+description = "Visualize 2D and 3D Gmsh files"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chaozg/vmesh"
+
 [vocabulo."0.2.0"]
 url = "https://packages.typst.org/preview/vocabulo-0.2.0.tar.gz"
 hash = "sha256-jMadO/jlPFQ3DnnVq1huA6NRqpO8Ohf/1ByNZ3NHEc8="
@@ -42666,6 +43931,16 @@ license = [
 ]
 homepage = "https://github.com/Lieunoir/typst-voronay"
 
+[vtzone."0.1.0"]
+url = "https://packages.typst.org/preview/vtzone-0.1.0.tar.gz"
+hash = "sha256-PCHWZg/F7ccsnNVy6bqnTYfG0K1dy9yCm7C3fohPdOM="
+typstDeps = []
+description = "Basic vertical layout environment for CJK text"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/typstpkg-vtzone"
+
 [wavy."0.1.3"]
 url = "https://packages.typst.org/preview/wavy-0.1.3.tar.gz"
 hash = "sha256-iLh9y+2tL8G2RKQ7thYYfa9wyKWZR543JoIMbzqo2tA="
@@ -43348,6 +44623,16 @@ license = [
 ]
 homepage = "https://github.com/lartpang/zebra-notes"
 
+[zebraw."0.6.3"]
+url = "https://packages.typst.org/preview/zebraw-0.6.3.tar.gz"
+hash = "sha256-exUbn9usSGkrqq+iW/X9kwX5ujIQI6KqdlOEpUNhRqw="
+typstDeps = []
+description = "A lightweight and fast package for displaying code blocks with line numbers or highlighting"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hongjr03/typst-zebraw"
+
 [zebraw."0.6.1"]
 url = "https://packages.typst.org/preview/zebraw-0.6.1.tar.gz"
 hash = "sha256-zixd/XpbcsmSQQjc0dIsivNAOWUWCh+KqB4usGvAeLg="
@@ -43584,6 +44869,16 @@ license = [
 ]
 homepage = "https://github.com/langonne/zen-utbm-report"
 
+[zen-zine."0.4.0"]
+url = "https://packages.typst.org/preview/zen-zine-0.4.0.tar.gz"
+hash = "sha256-3XnLH6U/OHDEwOzoiaVozefcVwMUJKG3Jlr68EwCcVs="
+typstDeps = []
+description = "Excellently type-set a fun little zine"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tomeichlersmith/zen-zine"
+
 [zen-zine."0.3.1"]
 url = "https://packages.typst.org/preview/zen-zine-0.3.1.tar.gz"
 hash = "sha256-7z+JjOuwq80dsFub3XY9NiEL+WUZ1jKudoAEVPyFsp4="
