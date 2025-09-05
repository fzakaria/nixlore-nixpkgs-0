From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] typstPackages: sync with Typst Universe as of 2025-12-12
Date: Fri, 05 Sep 2025 01:58:34 +0000
Message-ID: <440298.patch.f735bfd655e8@nixpkgs.nixlore.dev>
In-Reply-To: <440298@nixpkgs.nixlore.dev>
References: <440298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440298/commits/f735bfd655e871c264e560a4bc5d38d6a5123d76
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typst/typst-packages-from-universe.toml   | 835 ++++++++++++++++++
 1 file changed, 835 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 14b1b51ecd42..f9daabe8b788 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -454,6 +454,16 @@ license = [
 ]
 homepage = "https://github.com/stuxf/adaptable-pset"
 
+[adaptive-dots."0.1.0"]
+url = "https://packages.typst.org/preview/adaptive-dots-0.1.0.tar.gz"
+hash = "sha256-Bc1hqDXG8HduhXZ3cdEIShfu4nZ6TKL3s7rOwBKsUVM="
+typstDeps = []
+description = "Adapt ellipsis dots to centered or baseline based on context, like LaTeX amsmath"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/AJB-ajb/adaptive-dots"
+
 [aero-check."0.1.1"]
 url = "https://packages.typst.org/preview/aero-check-0.1.1.tar.gz"
 hash = "sha256-rf9pPBnsXdxLW9r7iePL7VU61JP05g1m9L1Q6rsdmZQ="
@@ -509,6 +519,16 @@ license = [
 ]
 homepage = "https://github.com/a-mhamdi/ailab-isetbz"
 
+[aio-studi-and-thesis."0.1.4"]
+url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.1.4.tar.gz"
+hash = "sha256-IqyWMbHqHMycbNHU0xZNF7jbOEKjL526h7pT6u0oI7E="
+typstDeps = []
+description = "All-in-one template for students and theses"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fuchs-fabian/typst-template-aio-studi-and-thesis"
+
 [aio-studi-and-thesis."0.1.3"]
 url = "https://packages.typst.org/preview/aio-studi-and-thesis-0.1.3.tar.gz"
 hash = "sha256-VsyMwnkTI1BnBczhxyRWc93tamvJ9sp4gAP0bOpsRIs="
@@ -1566,6 +1586,16 @@ license = [
 ]
 homepage = "https://github.com/aargar1/atomic"
 
+[atostate."1.0.0"]
+url = "https://packages.typst.org/preview/atostate-1.0.0.tar.gz"
+hash = "sha256-3stlcaDVBjB3lTu+KWIh5wQH4WPqPZWHIGeRDfllPAs="
+typstDeps = []
+description = "Conveniently typeset atomic states"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/seamsay-xyz/AtoState/Typst.git"
+
 [ats-friendly-resume."0.1.1"]
 url = "https://packages.typst.org/preview/ats-friendly-resume-0.1.1.tar.gz"
 hash = "sha256-8lsTVodasic/r6cZGcXdkk5uVpX8/oRQqDT3vVkFHgM="
@@ -1598,6 +1628,42 @@ license = [
 ]
 homepage = "https://github.com/euwbah/typst-packages/tree/auto-div"
 
+[auto-jrubby."0.3.0"]
+url = "https://packages.typst.org/preview/auto-jrubby-0.3.0.tar.gz"
+hash = "sha256-x4IWisLNoooIrSiBXj2OkPATwrgsY3GQIRybvpa4L1w="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic Ruby Generation"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/rice8y/auto-jrubby"
+
+[auto-jrubby."0.2.0"]
+url = "https://packages.typst.org/preview/auto-jrubby-0.2.0.tar.gz"
+hash = "sha256-0ZD7M7uDQUF+I5RLIFo/mOJmYpsGioIFdbSQCpnO9EU="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic Ruby Generation"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/rice8y/auto-jrubby"
+
+[auto-jrubby."0.1.0"]
+url = "https://packages.typst.org/preview/auto-jrubby-0.1.0.tar.gz"
+hash = "sha256-aYmP9+y22Zf7WWk8AYoKarpOqwolJ9f75exVHY63iTc="
+typstDeps = [
+    "rubby_0_10_2",
+]
+description = "Automatic Ruby Generation"
+license = [
+    "AGPL-3.0-or-later",
+]
+homepage = "https://github.com/rice8y/auto-jrubby"
+
 [autofletcher."0.1.1"]
 url = "https://packages.typst.org/preview/autofletcher-0.1.1.tar.gz"
 hash = "sha256-ELyFlfYqV8unjzWmNs9FfDOifSAUYBOgt4R7ZzCQRdg="
@@ -2620,6 +2686,23 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."1.1.1"]
+url = "https://packages.typst.org/preview/bookly-1.1.1.tar.gz"
+hash = "sha256-aNpYcc7iO+FEA6NKhDWpYqhSZFQ50dZy5ukbEZHpgFM="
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
 [bookly."1.1.0"]
 url = "https://packages.typst.org/preview/bookly-1.1.0.tar.gz"
 hash = "sha256-pDRNwpALRhhoDWN2JtZbXehLLJ0rJulDetUy50k5ZPY="
@@ -2760,6 +2843,18 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
+[brilliant-cv."3.1.1"]
+url = "https://packages.typst.org/preview/brilliant-cv-3.1.1.tar.gz"
+hash = "sha256-g+TrJAUxdMV6zola36MNWBweZRqzPlvc+BlwZ8bsEmg="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "💼 another CV template for your job application, yet powered by Typst and more"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/yunanwg/brilliant-CV"
+
 [brilliant-cv."2.0.8"]
 url = "https://packages.typst.org/preview/brilliant-cv-2.0.8.tar.gz"
 hash = "sha256-1p0dBxmEtnQzPF+Xky1URiCjDRP+eIXdujQN1ka6O4M="
@@ -3117,6 +3212,18 @@ license = [
 ]
 homepage = "https://github.com/cu1ch3n/caidan"
 
+[caletz."0.1.0"]
+url = "https://packages.typst.org/preview/caletz-0.1.0.tar.gz"
+hash = "sha256-rrUpyTzDJl9ut6klrD1JIpujzG2WOzusY2uCT869ICw="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Visualizes Calabi–Yau manifolds"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/caletz"
+
 [callisto."0.2.4"]
 url = "https://packages.typst.org/preview/callisto-0.2.4.tar.gz"
 hash = "sha256-tXrlQemxWFQlIdr6Hv4wn74gZz+kkohFhafosxGfi0c="
@@ -3835,6 +3942,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/typst-chem-par"
 
+[chemformula."0.1.1"]
+url = "https://packages.typst.org/preview/chemformula-0.1.1.tar.gz"
+hash = "sha256-ARcBJtZEkawmU0DsIN/qjmZXYkH3C6N9NvUKTkExTo4="
+typstDeps = []
+description = "Extensible chemical formula formatter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/chemformula"
+
 [chemformula."0.1.0"]
 url = "https://packages.typst.org/preview/chemformula-0.1.0.tar.gz"
 hash = "sha256-yjcPTBo+z2ZXMW2tXoxyhKH5IyKtZDDm9VHY1+C79G8="
@@ -4669,6 +4786,16 @@ license = [
 ]
 homepage = "https://github.com/roland-KA/clean-dhbw-typst-template"
 
+[clean-ensam."0.1.0"]
+url = "https://packages.typst.org/preview/clean-ensam-0.1.0.tar.gz"
+hash = "sha256-nAHY5BYhk+MOaQ6h7/2G01SZ1qVDBUxq2BA1cGtxGw0="
+typstDeps = []
+description = "Write academic reports for ENSAM Rabat"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ahmed-bahlaoui/clean-ensam"
+
 [clean-hda."0.2.0"]
 url = "https://packages.typst.org/preview/clean-hda-0.2.0.tar.gz"
 hash = "sha256-6B+DQmhUw6m8gGH5QEqJKSt1c4vPgaJZeiIkoxEZMfc="
@@ -4698,6 +4825,20 @@ license = [
 ]
 homepage = "https://github.com/stefan-ctrl/clean-hda-typst-template"
 
+[clean-hwr."0.1.5"]
+url = "https://packages.typst.org/preview/clean-hwr-0.1.5.tar.gz"
+hash = "sha256-6EG/DYsncerdOaXcrpmaQLFBh4rN5AxVEk8lz/BFZLU="
+typstDeps = [
+    "acrostiche_0_7_0",
+    "glossarium_0_5_9",
+    "wordometer_0_1_5",
+]
+description = "A simple and good looking template for the Berlin School for Economics and Law"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/testspieler09/clean-hwr"
+
 [clean-hwr."0.1.4"]
 url = "https://packages.typst.org/preview/clean-hwr-0.1.4.tar.gz"
 hash = "sha256-1/Bi1Vkr4fO+2f/U8RyX8UMukFmV6pdFcOVIvhbqnao="
@@ -4972,6 +5113,20 @@ license = [
 ]
 homepage = "https://github.com/sebaseb98/clean-math-thesis"
 
+[clean-othaw."0.3.2"]
+url = "https://packages.typst.org/preview/clean-othaw-0.3.2.tar.gz"
+hash = "sha256-I1RlEI7D64UmbbhSXo0vvGksdprT/BTuOwJ77Pz43c0="
+typstDeps = [
+    "codelst_2_0_2",
+    "glossarium_0_5_6",
+    "hydra_0_6_1",
+]
+description = "A typst template for OTH Amberg-Weiden"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/ruebe5w/clean-othaw"
+
 [clean-uoft-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/clean-uoft-thesis-0.1.0.tar.gz"
 hash = "sha256-r+ojrTHkXSjQJD0nyQXbu8YgybLcP8Zr4LZPU/Zcwsg="
@@ -5080,6 +5235,16 @@ license = [
 ]
 homepage = "https://gitlab.com/hartang/typst/cloudy"
 
+[cmarker."0.1.8"]
+url = "https://packages.typst.org/preview/cmarker-0.1.8.tar.gz"
+hash = "sha256-gM9Rz5rBuz+AbN9nxAKcDhhaMmxMd09oQ8hMa4lK6Ow="
+typstDeps = []
+description = "Transpile CommonMark Markdown to Typst, from within Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SabrinaJewson/cmarker.typ"
+
 [cmarker."0.1.7"]
 url = "https://packages.typst.org/preview/cmarker-0.1.7.tar.gz"
 hash = "sha256-ws+3x8u6nUOYZlXJzKJbFIHNUM9gdPYgSvOs+NfgclY="
@@ -5370,6 +5535,16 @@ license = [
 ]
 homepage = "https://github.com/Dherse/codly"
 
+[codly."0.2.0"]
+url = "https://packages.typst.org/preview/codly-0.2.0.tar.gz"
+hash = "sha256-AGEE/CuUnHnG0Jqr0YpkpI9cXKbGjn5FBH9Me4xyDSA="
+typstDeps = []
+description = "Codly is a beautiful code presentation template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dherse/codly"
+
 [codly."0.1.0"]
 url = "https://packages.typst.org/preview/codly-0.1.0.tar.gz"
 hash = "sha256-qbJTEQu2fF/aUR/uNLb7H2vnfdoucPGteNY+i1OTddE="
@@ -5504,6 +5679,16 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[cogsci-conference."0.1.1"]
+url = "https://packages.typst.org/preview/cogsci-conference-0.1.1.tar.gz"
+hash = "sha256-8CplOeNbzzPsFsFIvGlnu8fZp8UTvjpuCHpbx4L0EAY="
+typstDeps = []
+description = "CogSci template for submissions to the Annual Conference of the Cognitive Science Society"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daeh/cogsci-typst-template"
+
 [cogsci-conference."0.1.0"]
 url = "https://packages.typst.org/preview/cogsci-conference-0.1.0.tar.gz"
 hash = "sha256-91r9O76QqutjEkng9zNRdc/2ZS686x8rPRRbhn15di0="
@@ -6625,6 +6810,20 @@ license = [
 ]
 homepage = "https://github.com/Jeomhps/datify-core"
 
+[deal-us-tfc-template."1.1.0"]
+url = "https://packages.typst.org/preview/deal-us-tfc-template-1.1.0.tar.gz"
+hash = "sha256-7km2ERzTY0oPKTZp+IxTr2DIaMr4VayB0kUZq6xvJ6w="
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
 [deal-us-tfc-template."1.0.0"]
 url = "https://packages.typst.org/preview/deal-us-tfc-template-1.0.0.tar.gz"
 hash = "sha256-pX7LRdIKJqhMgdPYOg/s0LGGfAe8NSNXa71NsLdbiMY="
@@ -7605,6 +7804,26 @@ license = [
 ]
 homepage = "https://github.com/syqwq-OMG/ecnu-math-hwk"
 
+[edgeframe."0.3.0"]
+url = "https://packages.typst.org/preview/edgeframe-0.3.0.tar.gz"
+hash = "sha256-QjjnDg4mllJ8YDbp994MqAdjkwT4cg4tujexaTX+iKI="
+typstDeps = []
+description = "For quick paper setups"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neuralpain/edgeframe"
+
+[edgeframe."0.2.0"]
+url = "https://packages.typst.org/preview/edgeframe-0.2.0.tar.gz"
+hash = "sha256-uWKdReorYO/T9hq0l2F24HkUFC3JO2CxkvpbYtvRC3I="
+typstDeps = []
+description = "For quick paper setups"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neuralpain/edgeframe"
+
 [edgeframe."0.1.0"]
 url = "https://packages.typst.org/preview/edgeframe-0.1.0.tar.gz"
 hash = "sha256-AVXSce2K+PcxHjtkm3PEChbsDIISnOqZmbA4Yl6i/J4="
@@ -8490,6 +8709,26 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezchem.git"
 
+[ezexam."0.2.7"]
+url = "https://packages.typst.org/preview/ezexam-0.2.7.tar.gz"
+hash = "sha256-H9BqMu4NNAkQ+s/1vKYjINpTcL8r3mHs9yVSuuzG74g="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh and also can make handouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
+[ezexam."0.2.6"]
+url = "https://packages.typst.org/preview/ezexam-0.2.6.tar.gz"
+hash = "sha256-dbpQfUvdgt5EWi6tBgowg7wa3OfJy1oNu+T1sAmgpVY="
+typstDeps = []
+description = "An exam template inspired by the LaTeX package exam-zh and also can make handouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [ezexam."0.2.5"]
 url = "https://packages.typst.org/preview/ezexam-0.2.5.tar.gz"
 hash = "sha256-QGsSrj9OdZ7Ld5GCjlwnyQ0IVKxYJuNxY147TAigrcw="
@@ -8640,6 +8879,16 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
+[ezexam."0.1.0"]
+url = "https://packages.typst.org/preview/ezexam-0.1.0.tar.gz"
+hash = "sha256-uIcH1+dMpkwa+zO+a1Q8v8FDEJ21pj5fAAWWmryFqEc="
+typstDeps = []
+description = "A test paper and lecture notes template inspired by the LaTeX package exam-zh"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/gbchu/ezexam.git"
+
 [fancy-affil."0.1.0"]
 url = "https://packages.typst.org/preview/fancy-affil-0.1.0.tar.gz"
 hash = "sha256-3w4k0AfmEp+wvXIkC1koKjIQxkQm3zLBrNgNh7IfNw0="
@@ -9596,6 +9845,19 @@ license = [
 ]
 homepage = "https://github.com/Brndan/lettre"
 
+[forum-acusticum-2026."0.1.0"]
+url = "https://packages.typst.org/preview/forum-acusticum-2026-0.1.0.tar.gz"
+hash = "sha256-41a7WuO6FdbApZP3n7mhv7+m4pkwDjtw1wAFdzCBNqo="
+typstDeps = [
+    "pubmatter_0_2_2",
+    "unify_0_7_1",
+]
+description = "Proceedings of the EAA Forum Acusticum 2026 conference in Graz, Austria"
+license = [
+    "MIT",
+]
+homepage = "https://git.iem.at/fa26-templates/fa26-typst-template"
+
 [frackable."0.2.0"]
 url = "https://packages.typst.org/preview/frackable-0.2.0.tar.gz"
 hash = "sha256-IbKUPIcWNBgzLCSyiw4hF2CEL6bVj6ygs2fyy3ZZB30="
@@ -9704,6 +9966,16 @@ license = [
 ]
 homepage = "https://github.com/liuguangxi/fractusist"
 
+[frame-it."2.0.0"]
+url = "https://packages.typst.org/preview/frame-it-2.0.0.tar.gz"
+hash = "sha256-YXkMw1kWlcKVnPlMiI5jRwhP2ezhT2qVSCvzYqHocsw="
+typstDeps = []
+description = "Beautiful, flexible, and integrated. Display custom frames for theorems, environments, and more. Attractive visuals with syntax that blends seamlessly into the source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/marc-thieme/frame-it"
+
 [frame-it."1.2.0"]
 url = "https://packages.typst.org/preview/frame-it-1.2.0.tar.gz"
 hash = "sha256-DWn68Fo+tw//7J9SGE0BmhoXB/Rtv9Y4tsvxWssAhqI="
@@ -9943,6 +10215,19 @@ license = [
 ]
 homepage = "https://github.com/MatheSchool/typst-g-exam"
 
+[g-exam."0.4.0"]
+url = "https://packages.typst.org/preview/g-exam-0.4.0.tar.gz"
+hash = "sha256-9og+m/vp1pFckEnQvug6C3Si8MU2iP5Mo109df4K4h4="
+typstDeps = [
+    "oxifmt_0_2_0",
+    "oxifmt_0_2_1",
+]
+description = "Create exams with student information, grade chart, score control, questions, and sub-questions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MatheSchool/typst-g-exam"
+
 [g-exam."0.3.2"]
 url = "https://packages.typst.org/preview/g-exam-0.3.2.tar.gz"
 hash = "sha256-lStEam+Du2Zfb8NzVciMfsm1hruB3Y7OOV17956+cyk="
@@ -10921,6 +11206,16 @@ license = [
 ]
 homepage = "https://github.com/piepert/grape-suite"
 
+[grayness."0.5.0"]
+url = "https://packages.typst.org/preview/grayness-0.5.0.tar.gz"
+hash = "sha256-svgS7Ze3G56KVa9M7Qcmsgg2CLM+w6Gy4OPFafAwiNE="
+typstDeps = []
+description = "Simple image editing capabilities like converting to grayscale and cropping via a WASM plugin"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/nineff/grayness"
+
 [grayness."0.4.1"]
 url = "https://packages.typst.org/preview/grayness-0.4.1.tar.gz"
 hash = "sha256-Qb0zbsAe+VUjVqoH7MjMp0ZSswCoRaqW3Sa/1uk9KfQ="
@@ -11001,6 +11296,16 @@ license = [
 ]
 homepage = "https://github.com/jbirnick/typst-great-theorems"
 
+[griddle."0.2.1"]
+url = "https://packages.typst.org/preview/griddle-0.2.1.tar.gz"
+hash = "sha256-PRRuRiCeohdspe8m2m9MV1t4M7f3h13O4eLhhLUr3pY="
+typstDeps = []
+description = "Design and visualize crossword puzzles"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/micheledusi/Griddle"
+
 [griddle."0.2.0"]
 url = "https://packages.typst.org/preview/griddle-0.2.0.tar.gz"
 hash = "sha256-FK20bs4kRQfBjOMZUfyqxEDtecTNWPgDd+fqTP42foE="
@@ -11405,6 +11710,16 @@ license = [
 ]
 homepage = "https://codeberg.org/hannesknoll/hannes-thesis"
 
+[hanzi-calligraphy."0.1.1"]
+url = "https://packages.typst.org/preview/hanzi-calligraphy-0.1.1.tar.gz"
+hash = "sha256-2JRNos18DrGwoe6dkEyUggjFFbbV4Jfw6/5JX4FKNl4="
+typstDeps = []
+description = "用于书法练习的田字格模板。A calligraphy practice template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yuegeao/hanzi-calligraphy"
+
 [hanzi-calligraphy."0.1.0"]
 url = "https://packages.typst.org/preview/hanzi-calligraphy-0.1.0.tar.gz"
 hash = "sha256-fWpqyCuAZkmK/YY0qVGL4ohbjo2d6gn/Ot60tQj49aE="
@@ -12574,6 +12889,16 @@ license = [
 ]
 homepage = "https://github.com/tshort/hyperscript"
 
+[hypraw."0.1.0"]
+url = "https://packages.typst.org/preview/hypraw-0.1.0.tar.gz"
+hash = "sha256-yVYf6KlBs7qMmOoQQmMsxTZD8RgH6+jMPr9gJPbIHww="
+typstDeps = []
+description = "A lightweight package for creating headless code blocks optimized for HTML export"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/QuadnucYard/typst-hypraw"
+
 [i-am-acro."0.1.3"]
 url = "https://packages.typst.org/preview/i-am-acro-0.1.3.tar.gz"
 hash = "sha256-S/PHqBJIpNdCOnNs5mZliCd21r8DFzF2yOM2DeSfe68="
@@ -13093,6 +13418,16 @@ license = [
 ]
 homepage = "https://github.com/talal/ilm"
 
+[ilm."1.1.0"]
+url = "https://packages.typst.org/preview/ilm-1.1.0.tar.gz"
+hash = "sha256-xBIOaQhabgiCERKlDIcDU5NoYr7bdOuPiD6keVdrObY="
+typstDeps = []
+description = "Versatile and minimal template for non-fiction writing. Ideal for class notes, report, and books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/talal/ilm"
+
 [ilm."1.0.0"]
 url = "https://packages.typst.org/preview/ilm-1.0.0.tar.gz"
 hash = "sha256-tJh5S4ZTPJDdkkgBs2nrpevEgEppEFPZlKtsPiz3BUM="
@@ -13384,6 +13719,18 @@ license = [
     "MIT",
 ]
 
+[inknertia."0.1.0"]
+url = "https://packages.typst.org/preview/inknertia-0.1.0.tar.gz"
+hash = "sha256-Ymrk5MQYliGCO42eMCOgeLVCyeQlsYLxIqMUFGXEs+0="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Draw physics diagrams (Feynman, spacetime, etc.) in a simpler way"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ploliver/inknertia"
+
 [intextual."0.1.1"]
 url = "https://packages.typst.org/preview/intextual-0.1.1.tar.gz"
 hash = "sha256-9CP/VUh41EhH7pBOsAupE94qSV6gi6lOPJuF5iv684k="
@@ -13950,6 +14297,16 @@ license = [
 ]
 homepage = "https://github.com/raygo0312/jastylest.git"
 
+[jastylest."0.1.0"]
+url = "https://packages.typst.org/preview/jastylest-0.1.0.tar.gz"
+hash = "sha256-PCCVfomVgNn6R4R77vwK99tOV+0Dn618SJkPxnHTa4o="
+typstDeps = []
+description = "You can set up style templates for writing reports, papers, and slides in Japanese. It works similarly to LaTeX"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/raygo0312/jastylest.git"
+
 [jastylest-zh."0.1.1"]
 url = "https://packages.typst.org/preview/jastylest-zh-0.1.1.tar.gz"
 hash = "sha256-3uAg9oFE0K3dmNJqJHvVnreHTPmXPgsnmCPc1f8SfOQ="
@@ -14836,6 +15193,16 @@ license = [
 ]
 homepage = "https://code.everydayimshuflin.com/greg/typst-lepizig-glossing"
 
+[lemmify."0.1.8"]
+url = "https://packages.typst.org/preview/lemmify-0.1.8.tar.gz"
+hash = "sha256-OUgZ657tLaEY0bGlN4RomRI7uh0WGXKDcAvgnxaDpNo="
+typstDeps = []
+description = "Theorem typesetting library"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/Marmare314/lemmify"
+
 [lemmify."0.1.7"]
 url = "https://packages.typst.org/preview/lemmify-0.1.7.tar.gz"
 hash = "sha256-wOOv1/zMELqct7xR9E8NhEkZrAUZjxrNpAmHC7GWpYk="
@@ -15045,6 +15412,18 @@ license = [
 ]
 homepage = "https://github.com/AnsgarLichter/cv-typst-template"
 
+[light-report-uia."0.1.1"]
+url = "https://packages.typst.org/preview/light-report-uia-0.1.1.tar.gz"
+hash = "sha256-jABLoOGkA9/PxFL/fJ6oDiMLzQf+0VJGW1QF3kTQOjg="
+typstDeps = [
+    "codly_1_3_0",
+]
+description = "Template for reports at the University of Agder"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sebastos1/light-report-uia"
+
 [light-report-uia."0.1.0"]
 url = "https://packages.typst.org/preview/light-report-uia-0.1.0.tar.gz"
 hash = "sha256-7cu9FpnqoZZjtAkQlt0IGSdndnifRGTaPCSzf/60v7k="
@@ -15761,6 +16140,16 @@ license = [
 ]
 homepage = "https://github.com/EpicEricEE/typst-marge"
 
+[marginalia."0.3.1"]
+url = "https://packages.typst.org/preview/marginalia-0.3.1.tar.gz"
+hash = "sha256-ChnB60lkk7UJSt/kVlzMnfGDP3t1VYx0xRUp/8m/xJk="
+typstDeps = []
+description = "Configurable margin-notes with smart positioning and matching wide-blocks"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nleanba/typst-marginalia"
+
 [marginalia."0.3.0"]
 url = "https://packages.typst.org/preview/marginalia-0.3.0.tar.gz"
 hash = "sha256-GkXbKa+z+8AULWM6SujWvuOBhPvvwNvWN7c5oSY2evw="
@@ -16719,6 +17108,19 @@ license = [
 ]
 homepage = "https://github.com/flavio20002/typst-presentation-minimal-template"
 
+[minimal-thesis-luebeck."0.9.0"]
+url = "https://packages.typst.org/preview/minimal-thesis-luebeck-0.9.0.tar.gz"
+hash = "sha256-d5EcDiUl7mnzcFCjsi13jtlgMrEfq58EHr0RhL0JoBg="
+typstDeps = [
+    "abbr_0_3_0",
+    "hydra_0_6_2",
+]
+description = "A minimalistic template for writing a thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fhemstra/minimal-thesis-luebeck"
+
 [minimal-thesis-luebeck."0.8.0"]
 url = "https://packages.typst.org/preview/minimal-thesis-luebeck-0.8.0.tar.gz"
 hash = "sha256-OcV2RAzGpR2UNFeU3W7HM3n6M+t+viubK4r44NszJpk="
@@ -17016,6 +17418,20 @@ license = [
 ]
 homepage = "https://github.com/OrangeX4/mitex"
 
+[modern-acad-cv."0.1.5"]
+url = "https://packages.typst.org/preview/modern-acad-cv-0.1.5.tar.gz"
+hash = "sha256-DXEVA2NnyNOD/mQKSVDudK7dYY9KWygDMoNK1I6hGVA="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+    "use-academicons_0_1_0",
+]
+description = "A CV template for academics based on moderncv LaTeX package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/philkleer/typst-modern-acad-cv"
+
 [modern-acad-cv."0.1.4"]
 url = "https://packages.typst.org/preview/modern-acad-cv-0.1.4.tar.gz"
 hash = "sha256-FPgeJ02NPf8LJkluLdlus2oQCjQHtuqaKJB3ufjiOlo="
@@ -18027,6 +18443,32 @@ license = [
 ]
 homepage = "https://github.com/peterpf/modern-typst-resume"
 
+[modern-ruc-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-ruc-thesis-0.1.1.tar.gz"
+hash = "sha256-n2gTVXXKdPQ4KX3ViGrELze+7/VvoFmgTFW2Olnu+bU="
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
+[modern-ruc-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-ruc-thesis-0.1.0.tar.gz"
+hash = "sha256-BWPvloeOi/ZPMyC6rccLcFuAnZ2fuhzj0DcuPAnpz5A="
+typstDeps = [
+    "cuti_0_4_0",
+    "pointless-size_0_1_2",
+]
+description = "中国人民大学本科生毕业论文模板。Modern Renmin University of China Thesis"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ruc-thesis/modern-ruc-thesis"
+
 [modern-russian-dissertation."0.0.1"]
 url = "https://packages.typst.org/preview/modern-russian-dissertation-0.0.1.tar.gz"
 hash = "sha256-dFgLnAx1rwcVmwu6vogKMmR8i+7wBntylDsZZcgXQ+U="
@@ -18294,6 +18736,21 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
 
+[modern-sjtu-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.2.0.tar.gz"
+hash = "sha256-dfcBB5kKYE/5GyX/QA+f+rwMVBHooOOcyEvzFAdC7RY="
+typstDeps = [
+    "a2c-nums_0_0_1",
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+]
+description = "上海交通大学学位论文 Typst 模板。Shanghai Jiao Tong University Thesis Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tzhTaylor/modern-sjtu-thesis"
+
 [modern-sjtu-thesis."0.1.2"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.1.2.tar.gz"
 hash = "sha256-ftyfROArD2TG5cZI0dcJ3ebfqdWnMNpWNDPRlbXlspc="
@@ -18454,6 +18911,23 @@ license = [
 ]
 homepage = "https://github.com/sysu/modern-sysu-touying"
 
+[modern-szu-thesis."0.4.0"]
+url = "https://packages.typst.org/preview/modern-szu-thesis-0.4.0.tar.gz"
+hash = "sha256-Tz3zDaCYNfLGuzSSdTnrkV+pX/uo/MPGSGwfFiPlKEg="
+typstDeps = [
+    "cuti_0_3_0",
+    "hydra_0_6_0",
+    "i-figured_0_2_4",
+    "numbly_0_1_0",
+    "pinit_0_2_2",
+    "tablex_0_0_9",
+]
+description = "深圳大学学位论文模板由南京大学学位论文模板修改而成。Modern Shenzhen University Thesis is modified from modern-nju-thesis"
+license = [
+    "MIT",
+]
+homepage = "https://gitee.com/yjdyamv/modern-szu-thesis"
+
 [modern-szu-thesis."0.3.0"]
 url = "https://packages.typst.org/preview/modern-szu-thesis-0.3.0.tar.gz"
 hash = "sha256-PAnKU0ccuZITAL+anqSACkYMzNqXKHmGS0kg5skjSgA="
@@ -19013,6 +19487,18 @@ license = [
 ]
 homepage = "https://github.com/pavelzw/moderner-cv"
 
+[modernpro-coverletter."0.0.8"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-0.0.8.tar.gz"
+hash = "sha256-8TsyXOSsDAIvcJZNxouoIAux/MQPmVtRZsdngt77dQg="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "A cover letter template with modern Sans font for job applications and other formal letters"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jxpeng98/typst-coverletter"
+
 [modernpro-coverletter."0.0.7"]
 url = "https://packages.typst.org/preview/modernpro-coverletter-0.0.7.tar.gz"
 hash = "sha256-vnwdrdqqHvOsRuowpSRRz9ISLTb0g2LIhpwikwWmr5E="
@@ -19185,6 +19671,20 @@ license = [
 ]
 homepage = "https://github.com/SillyFreak/typst-moodular"
 
+[mtret."0.1.0"]
+url = "https://packages.typst.org/preview/mtret-0.1.0.tar.gz"
+hash = "sha256-ENlVrYOxeSGOwSLAyOxuafbkX4X5mxOh88ZNM74pJgs="
+typstDeps = [
+    "cjk-unbreak_0_2_1",
+    "enja-bib_0_1_0",
+    "zebraw_0_6_1",
+]
+description = "Modular Typst REport sTyle for ja students"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hinshiba/MTReT"
+
 [muchpdf."0.1.2"]
 url = "https://packages.typst.org/preview/muchpdf-0.1.2.tar.gz"
 hash = "sha256-5cOmp2fjbC21WgIlLhzI+ruldourhMHoDXjQ8pNgCoc="
@@ -19542,6 +20042,30 @@ license = [
 ]
 homepage = "https://gitlab.com/TuTiuTe/typst-nerdfont"
 
+[neural-netz."0.3.0"]
+url = "https://packages.typst.org/preview/neural-netz-0.3.0.tar.gz"
+hash = "sha256-9+SrpR2kYThQbPgRa97p9mF6w5ONKXhZGT4QjsxcqmQ="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Visualize Neural Network Architectures with high-quality diagrams"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/edgaremy/neural-netz"
+
+[neural-netz."0.2.0"]
+url = "https://packages.typst.org/preview/neural-netz-0.2.0.tar.gz"
+hash = "sha256-GPXpFAuDauQ+jNSJrlDZ5nrBFFh5kiEV6Ph5q3Bdbvs="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Visualize Neural Network Architectures with high-quality diagrams"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/edgaremy/neural-netz"
+
 [neural-netz."0.1.0"]
 url = "https://packages.typst.org/preview/neural-netz-0.1.0.tar.gz"
 hash = "sha256-P+UCVkBAunctC0leECJ6sTP6wxCcSJTuGdVOePVnJ3s="
@@ -19735,6 +20259,16 @@ license = [
 ]
 homepage = "https://github.com/mohe2015/not-tudabeamer-2023"
 
+[note-me."0.6.0"]
+url = "https://packages.typst.org/preview/note-me-0.6.0.tar.gz"
+hash = "sha256-jnkpzcEDLPfNDyxVC0yl1W/Wz+o03hO2jzTCumA/Gp4="
+typstDeps = []
+description = "Adds GitHub-style Admonitions (Alerts) to Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/FlandiaYingman/note-me"
+
 [note-me."0.5.0"]
 url = "https://packages.typst.org/preview/note-me-0.5.0.tar.gz"
 hash = "sha256-ayFptayKIUIMeSxBI/LJtrzCTTd0uhbGek9VM0CFnMY="
@@ -20274,6 +20808,16 @@ license = [
 ]
 homepage = "https://github.com/v411e/optimal-ovgu-thesis"
 
+[orange-book."0.6.2"]
+url = "https://packages.typst.org/preview/orange-book-0.6.2.tar.gz"
+hash = "sha256-IXvHETU/bDZWu4SC63gFs0Fy3R5nyAWVLiSEJY6zytk="
+typstDeps = []
+description = "A book template inspired by The Legrand Orange Book of Mathias Legrand and Vel"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/flavio20002/typst-orange-template"
+
 [orange-book."0.6.1"]
 url = "https://packages.typst.org/preview/orange-book-0.6.1.tar.gz"
 hash = "sha256-D2WQwAS6ftls8vN2YGDvbqbXh7NC+SUqfGHzvACt4To="
@@ -20458,6 +21002,16 @@ license = [
 ]
 homepage = "https://github.com/TobiBeh/HS-Emden-Leer-Typst-Template"
 
+[ourchat."0.2.1"]
+url = "https://packages.typst.org/preview/ourchat-0.2.1.tar.gz"
+hash = "sha256-SutkP9LuOhH/wev3eQex8UvqeAsdYF7OwvZJG2p+JjY="
+typstDeps = []
+description = "Forge wonderful chat messages"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/QuadnucYard/ourchat-typ"
+
 [ourchat."0.2.0"]
 url = "https://packages.typst.org/preview/ourchat-0.2.0.tar.gz"
 hash = "sha256-yajMT4z06lyWNGn4DCWFy8SIAyRwYWg3nXb4cnRvvLQ="
@@ -21098,6 +21652,20 @@ license = [
 ]
 homepage = "https://github.com/Servostar/typst-percencode"
 
+[pergamon."0.6.0"]
+url = "https://packages.typst.org/preview/pergamon-0.6.0.tar.gz"
+hash = "sha256-WFPh+lSq44DsjVj62Jhjj/eNeE/+ClSlXzYmPvDJcIc="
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
 [pergamon."0.5.0"]
 url = "https://packages.typst.org/preview/pergamon-0.5.0.tar.gz"
 hash = "sha256-E/HeIUVUOZq2tqX1vCQzKq6CnDo1TUizPBXk75JHmfU="
@@ -22539,6 +23107,26 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/qooklet.git"
 
+[quest."0.2.0"]
+url = "https://packages.typst.org/preview/quest-0.2.0.tar.gz"
+hash = "sha256-TMJqLaCC6mwmRtySX2ca0otiD38K5QGAMyz+XQTa2TU="
+typstDeps = []
+description = "Write compact quizzes and tests"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kevinlin1/quest"
+
+[quest."0.1.0"]
+url = "https://packages.typst.org/preview/quest-0.1.0.tar.gz"
+hash = "sha256-KCm9jlV1t++N+Br0a+x+Y5NaJNu8UIVy/zzDiMuVRpg="
+typstDeps = []
+description = "Write compact quizzes and tests"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/kevinlin1/quest"
+
 [quetta."0.2.0"]
 url = "https://packages.typst.org/preview/quetta-0.2.0.tar.gz"
 hash = "sha256-VOTfREPGxLOnzmZV21+A+D59u1aAahyB2iJm0dNlhF8="
@@ -22955,6 +23543,18 @@ license = [
 ]
 homepage = "https://github.com/sjfhsjfh/typst-relescope"
 
+[rendercv."0.1.0"]
+url = "https://packages.typst.org/preview/rendercv-0.1.0.tar.gz"
+hash = "sha256-zcCqsWbjPjeJuiu4iOI4QRXmQmcKoo2DeITlpRv/hpA="
+typstDeps = [
+    "fontawesome_0_6_0",
+]
+description = "Create professional resumes and CVs"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rendercv/rendercv-typst"
+
 [report-flow-ustc."1.1.0"]
 url = "https://packages.typst.org/preview/report-flow-ustc-1.1.0.tar.gz"
 hash = "sha256-EB3bszDs16NK6vPY+LuNnPbZUa1OhnBMQIsFOE6GVuk="
@@ -23996,6 +24596,19 @@ license = [
 ]
 homepage = "https://github.com/curvenote/scienceicons"
 
+[scribbling-hm."0.1.5"]
+url = "https://packages.typst.org/preview/scribbling-hm-0.1.5.tar.gz"
+hash = "sha256-h+CBEhfkmKrfAXvbUSg1qdpqbVMtFf5Odw6nY0uQJAw="
+typstDeps = [
+    "datify_1_0_0",
+    "glossarium_0_5_9",
+]
+description = "Unofficial Bachelor's thesis template for Munich University of Applied Sciences (Hochschule München"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fine-seat/hm-typst-template"
+
 [scribbling-hm."0.1.4"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.4.tar.gz"
 hash = "sha256-VqQaytUS4GVmPBmsZDblqz45sY2EZpZXyLkdvxBSad0="
@@ -24756,6 +25369,22 @@ license = [
     "MIT",
 ]
 
+[shuosc-shu-bachelor-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-1.0.0.tar.gz"
+hash = "sha256-Vnbv/eJJrANE6A6phhaCqsn1uNN5hfrfJ/6mKvKWlB0="
+typstDeps = [
+    "cuti_0_3_0",
+    "i-figured_0_2_4",
+    "lovelace_0_2_0",
+    "mitex_0_2_6",
+    "numbly_0_1_0",
+]
+description = "上海大学本科生毕业论文 Typst 模板 - 上海大学开源社区版 (SHUOSC) Shanghai University Undergraduate Thesis Typst Template - Shanghai University Open Source Community Edition (SHUOSC"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/shuosc/SHU-Bachelor-Thesis-Typst"
+
 [shuosc-shu-bachelor-thesis."0.3.1"]
 url = "https://packages.typst.org/preview/shuosc-shu-bachelor-thesis-0.3.1.tar.gz"
 hash = "sha256-THXfwL3ex2JfwPvwsOmDq268empnlVvce10+NzAcMT8="
@@ -25693,6 +26322,21 @@ license = [
 ]
 homepage = "https://github.com/zhinenggongziliaoku/songting-book"
 
+[songting-book."0.0.1"]
+url = "https://packages.typst.org/preview/songting-book-0.0.1.tar.gz"
+hash = "sha256-UwxV6cO5lmhCRSxwe5/+DBeriTX+1qINFdggVswO0Bo="
+typstDeps = [
+    "hydra_0_6_1",
+    "modern-nju-thesis_0_4_0",
+    "numbly_0_1_0",
+    "outrageous_0_4_0",
+]
+description = "Create Chinese-style books effortlessly using markup with built-in styling"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zhinenggongziliaoku/songting-book"
+
 [sos-ugent-style."0.2.0"]
 url = "https://packages.typst.org/preview/sos-ugent-style-0.2.0.tar.gz"
 hash = "sha256-NgcPW5AsXOFMaALkcrMATJeXK3JZQK4HrwPb/0NbsPg="
@@ -27330,6 +27974,19 @@ license = [
 ]
 homepage = "https://github.com/maxcrees/tbl.typ"
 
+[tblr."0.4.2"]
+url = "https://packages.typst.org/preview/tblr-0.4.2.tar.gz"
+hash = "sha256-izComxcQ7DMpDse6Zc1weGasGzrCp0SLeDBrv9IH3ck="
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
 [tblr."0.4.1"]
 url = "https://packages.typst.org/preview/tblr-0.4.1.tar.gz"
 hash = "sha256-W+ATn3TwrhVQIk/sEEijBwFiDHuM4qFo6qHUovYwu/Q="
@@ -27416,6 +28073,30 @@ license = [
 ]
 homepage = "https://github.com/tshort/tblr"
 
+[tdtr."0.4.3"]
+url = "https://packages.typst.org/preview/tdtr-0.4.3.tar.gz"
+hash = "sha256-oKinakXOXKrgwiHetw9vk2qwyXK1n9uVFjW0G9HJ3gU="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
+[tdtr."0.4.2"]
+url = "https://packages.typst.org/preview/tdtr-0.4.2.tar.gz"
+hash = "sha256-Riukd4dNr7eAMwPLI4ERRlUazCw/AkvR1bJMXoZg3XQ="
+typstDeps = [
+    "fletcher_0_5_8",
+]
+description = "A package for drawing beautiful tidy tree easily"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vertsineu/typst-tdtr"
+
 [tdtr."0.4.1"]
 url = "https://packages.typst.org/preview/tdtr-0.4.1.tar.gz"
 hash = "sha256-G9rnYvcDedmqMl3NF555mtVDSr6vaCaS+qoymQrx/fQ="
@@ -27616,6 +28297,25 @@ license = [
 ]
 homepage = "https://github.com/TGM-HIT/typst-protocol"
 
+[tgm-hit-sew-lecture."0.1.0"]
+url = "https://packages.typst.org/preview/tgm-hit-sew-lecture-0.1.0.tar.gz"
+hash = "sha256-HucuuqsYf1FwwjiLsyZqrrlB1JjXIz/J8ChZOTMqDf8="
+typstDeps = [
+    "ccicons_1_0_1",
+    "fletcher_0_5_8",
+    "meander_0_3_0",
+    "pinit_0_2_2",
+    "pull-eh_0_1_1",
+    "showybox_2_0_4",
+    "tiptoe_0_4_0",
+    "zebraw_0_6_0",
+]
+description = "Typst template for lecture documents (\"Skripten\"), focused on software engineering"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TGM-HIT/typst-sew-lecture"
+
 [tgm-hit-thesis."0.4.0"]
 url = "https://packages.typst.org/preview/tgm-hit-thesis-0.4.0.tar.gz"
 hash = "sha256-1oDjbsmMnO2UI2H9XdHeeuIB0nYFDYdSG+ZkWNUoFRw="
@@ -28370,6 +29070,20 @@ license = [
     "MIT",
 ]
 
+[tntt."0.4.1"]
+url = "https://packages.typst.org/preview/tntt-0.4.1.tar.gz"
+hash = "sha256-c1sheek5n7fHrPhqWi0HGoOVuftOKr210+fRTs1tjXo="
+typstDeps = [
+    "cuti_0_4_0",
+    "i-figured_0_2_4",
+    "lovelace_0_3_0",
+]
+description = "Tntt is Not a Tex Thesis Template for Tsinghua university"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/chillcicada/tntt"
+
 [tntt."0.4.0"]
 url = "https://packages.typst.org/preview/tntt-0.4.0.tar.gz"
 hash = "sha256-xddFs47asAogO4qMDMxW77I817cGo0LBqUGxkefX5pY="
@@ -28480,6 +29194,16 @@ license = [
 ]
 homepage = "https://github.com/chillcicada/tntt"
 
+[to-stuff."0.4.0"]
+url = "https://packages.typst.org/preview/to-stuff-0.4.0.tar.gz"
+hash = "sha256-yrkGyOyoxR+Ii5WcIXsnclp3v39vtIxd6n0JPFo4C6I="
+typstDeps = []
+description = "Parse strings into typed lengths, alignments, colors, and more"
+license = [
+    "BSD-3-Clause",
+]
+homepage = "https://codeberg.org/boondoc/typst-to-stuff"
+
 [to-stuff."0.3.1"]
 url = "https://packages.typst.org/preview/to-stuff-0.3.1.tar.gz"
 hash = "sha256-KojNXZxdZAXepx1qQE/4FUN2dP9BdSgYvbhugWlHrD8="
@@ -29373,6 +30097,20 @@ license = [
 ]
 homepage = "https://github.com/tzhTaylor/touying-sjtu"
 
+[touying-simpl-swufe."0.1.0"]
+url = "https://packages.typst.org/preview/touying-simpl-swufe-0.1.0.tar.gz"
+hash = "sha256-wu901p+f0WaIK+7X2Xh+m3EUDCWKfbwahnlxGnpl0vE="
+typstDeps = [
+    "cetz_0_4_2",
+    "fletcher_0_5_8",
+    "touying_0_6_1",
+]
+description = "Touying slide theme for SWUFE (Southwestern University of Finance and Economics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/leichaol/touying-simpl-swufe"
+
 [touying-simpres."0.1.0"]
 url = "https://packages.typst.org/preview/touying-simpres-0.1.0.tar.gz"
 hash = "sha256-7qM/g5d1/4i3gJ8oU8A5PMyu4+e5Nsk+DgyaA5y6xOM="
@@ -29516,6 +30254,19 @@ license = [
 ]
 homepage = "https://github.com/ToyHugs/toy-cv"
 
+[tracl."0.7.1"]
+url = "https://packages.typst.org/preview/tracl-0.7.1.tar.gz"
+hash = "sha256-yX2gBm6Sbv9wEqmEOcJEcy09TPC2yPqkcm6EK9vxlkM="
+typstDeps = [
+    "oxifmt_1_0_0",
+    "pergamon_0_6_0",
+]
+description = "Template for papers at *ACL conferences"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/coli-saar/tracl"
+
 [tracl."0.7.0"]
 url = "https://packages.typst.org/preview/tracl-0.7.0.tar.gz"
 hash = "sha256-UjlX2yW5x7YPv/dSR6+S9Ne0MBP45ZeLJ2sskBtaElg="
@@ -30114,6 +30865,18 @@ license = [
 ]
 homepage = "https://github.com/QuantumRange/twig"
 
+[twilight-book."0.1.4"]
+url = "https://packages.typst.org/preview/twilight-book-0.1.4.tar.gz"
+hash = "sha256-aoRPg5Rw3qT5LCQ6+YS9jr0mZRKXAkx8tVfk3vigavc="
+typstDeps = [
+    "one-liner_0_2_0",
+]
+description = "Provide a numerous light and dark themes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/CrossDark/TwilightBook/"
+
 [tyipa."0.1.0"]
 url = "https://packages.typst.org/preview/tyipa-0.1.0.tar.gz"
 hash = "sha256-DYIL0JnmjvxNTFj5XFHYuWPrbcbp+R8vSSE6cx4gVtw="
@@ -30275,6 +31038,21 @@ license = [
 ]
 homepage = "https://github.com/TeddyHuang-00/typpuccino"
 
+[typsidian."0.0.2"]
+url = "https://packages.typst.org/preview/typsidian-0.0.2.tar.gz"
+hash = "sha256-SmCqqDSgSMlcQogIFiQvKG2pnGVetQ8Ov8mN3HhsOQ0="
+typstDeps = [
+    "fontawesome_0_6_0",
+    "glossarium_0_5_9",
+    "showybox_2_0_4",
+    "zebraw_0_5_5",
+]
+description = "Modern note-taking, outlining, and knowledge management"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/k0src/Typsidian"
+
 [typsidian."0.0.1"]
 url = "https://packages.typst.org/preview/typsidian-0.0.1.tar.gz"
 hash = "sha256-TyRIPmy09EkL0PByHcQqX5/kDKDHhfh96Vl0xolxq04="
@@ -30756,6 +31534,16 @@ license = [
 ]
 homepage = "https://github.com/MDLC01/unichar"
 
+[unified-uia-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/unified-uia-thesis-0.1.0.tar.gz"
+hash = "sha256-C9B4/mYW35RRWqMf/yxLgPLRW2Z+Ro6ZtMfCXd8vew8="
+typstDeps = []
+description = "Port of the UiA bachelor/master thesis template to Typst"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sebastos1/unified-uia-thesis"
+
 [unify."0.7.1"]
 url = "https://packages.typst.org/preview/unify-0.7.1.tar.gz"
 hash = "sha256-1GvuZQ2u9Ty7hqFxdsVg3yJ/S6rFa/c0/HYjoR2PESA="
@@ -31946,6 +32734,18 @@ license = [
 ]
 homepage = "https://github.com/elegaanz/vercanard"
 
+[vercanard."1.0.1"]
+url = "https://packages.typst.org/preview/vercanard-1.0.1.tar.gz"
+hash = "sha256-Y4PCYzyy11zXWPDDDdkJsYxCRrIPvp4RlGCe7K0krkk="
+typstDeps = [
+    "vercanard_1_0_0",
+]
+description = "A colorful CV template"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/elegaanz/vercanard"
+
 [vercanard."1.0.0"]
 url = "https://packages.typst.org/preview/vercanard-1.0.0.tar.gz"
 hash = "sha256-DIS6Sf/GNcznHph+LV9Cy5pzOvK7S34Ua+3Cz8twqnI="
@@ -32171,6 +32971,19 @@ license = [
 ]
 homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
 
+[volt-internship-ensea."0.1.2"]
+url = "https://packages.typst.org/preview/volt-internship-ensea-0.1.2.tar.gz"
+hash = "sha256-+i0DVS/3DG4ds6sutcMcO6IPiHgwfh2kMKaVns+irfE="
+typstDeps = [
+    "glossy_0_8_0",
+    "hydra_0_6_2",
+]
+description = "Unofficial template for internship reports at ENSEA, a French engineering school"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dawod-G/ENSEA_Typst-Template"
+
 [volt-internship-ensea."0.1.1"]
 url = "https://packages.typst.org/preview/volt-internship-ensea-0.1.1.tar.gz"
 hash = "sha256-hGd+Ta6yhLBkVtLvqefBGrj58uHvL0fKkxRah0WoO8s="
@@ -32573,6 +33386,16 @@ license = [
 ]
 homepage = "https://github.com/fuine/wut-thesis-typst"
 
+[xarrow."0.4.0"]
+url = "https://packages.typst.org/preview/xarrow-0.4.0.tar.gz"
+hash = "sha256-Chk9k1Cxahw8zf6y/W0IXjtbbrZIFwUJW4q2UiozsL4="
+typstDeps = []
+description = "Variable-length arrows in Typst"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://codeberg.org/loutr/typst-xarrow/"
+
 [xarrow."0.3.1"]
 url = "https://packages.typst.org/preview/xarrow-0.3.1.tar.gz"
 hash = "sha256-5DdscbcplvUldzNiGpVCbutM23uVmm+zniXHM3ayN+E="
@@ -32747,6 +33570,18 @@ license = [
 ]
 homepage = "https://github.com/visika/yuan-resume"
 
+[zap."0.5.0"]
+url = "https://packages.typst.org/preview/zap-0.5.0.tar.gz"
+hash = "sha256-bbs5DMPey9+Pxqq1ezSiJ5iDFSCzZxe/GXdU2C6PFeM="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package to draw amazing electronic circuits using CeTZ superpowers"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/l0uisgrange/zap"
+
 [zap."0.4.0"]
 url = "https://packages.typst.org/preview/zap-0.4.0.tar.gz"
 hash = "sha256-UX6zBUjNEGrH+fDwRfYV8ROTpoQz06TJpPILelCD/eU="
