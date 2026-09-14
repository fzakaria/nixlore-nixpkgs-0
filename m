From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: sync with Typst Universe as of 2026-09-14
Date: Mon, 14 Sep 2026 22:12:00 +0000
Message-ID: <563355.patch.b272fed6911d@nixpkgs.nixlore.dev>
In-Reply-To: <563355@nixpkgs.nixlore.dev>
References: <563355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563355/commits/b272fed6911d2579aadbd4d2ba7dde8d9874aa13
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-09-14, at commit 24193b5ac2932093c7cb53b051030a15b51619ff.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@24193b5
- Nixpkgs upstream reference: NixOS/nixpkgs@3364443
---
 .../typst/typst-packages-from-universe.toml   | 1164 +++++++++++++++++
 1 file changed, 1164 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index a4bce7473dd7..ffcdf507ae0b 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -1122,6 +1122,16 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/alchemist"
 
+[alcyone."0.1.0"]
+url = "https://packages.typst.org/preview/alcyone-0.1.0.tar.gz"
+hash = "sha256-tgWfrYI+gkVEob8b3k3/WfaCQPPQQux9uKfKyiNw404="
+typstDeps = []
+description = "Bold, typography-driven slides with procedural backgrounds"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://codeberg.org/haydn/alcyone"
+
 [alertoni."1.0.0"]
 url = "https://packages.typst.org/preview/alertoni-1.0.0.tar.gz"
 hash = "sha256-H9xhztGkLW7ux+u6cwqJrLmV5LUza0Vvw4snhq49BA4="
@@ -1276,6 +1286,16 @@ license = [
 ]
 homepage = "https://github.com/platformer/typst-algorithms"
 
+[algol-code."0.1.0"]
+url = "https://packages.typst.org/preview/algol-code-0.1.0.tar.gz"
+hash = "sha256-rR7/s0ket5RA9UAmidVnn2jABBEnAAKMuDfv1/MLqmY="
+typstDeps = []
+description = "Unopinionated and customizable algorithmic typesetting package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/TimotheAlbouy/algol-code"
+
 [algorithmic."1.0.7"]
 url = "https://packages.typst.org/preview/algorithmic-1.0.7.tar.gz"
 hash = "sha256-9EunGGI8vxZS9vFrnLv642JsFzrRoa2wy8jlMj2TS0E="
@@ -1992,6 +2012,30 @@ license = [
 ]
 homepage = "https://github.com/evaevangelisti/appunti"
 
+[arabic-exam-kit."0.1.0"]
+url = "https://packages.typst.org/preview/arabic-exam-kit-0.1.0.tar.gz"
+hash = "sha256-P0S/N5ISWiwcpGFQ3PMCMUILxuLrwtnYtHRtESky7dY="
+typstDeps = [
+    "cetz_0_5_2",
+    "ctz-euclide_0_3_0",
+    "scrawl_0_1_0",
+]
+description = "Reusable Arabic mathematics exam layouts, diagrams, effects and rough variants"
+license = [
+    "MIT",
+]
+
+[araby-book."0.1.0"]
+url = "https://packages.typst.org/preview/araby-book-0.1.0.tar.gz"
+hash = "sha256-QRwGgsXy/OLEKa0z5TrqLdtsGu8oAWnbdkjIkGoH05c="
+typstDeps = []
+description = "A minimalist template for typesetting Arabic books"
+license = [
+    "BSD-3-Clause",
+    "0BSD",
+]
+homepage = "https://github.com/Abdelaziz-Islam-Galal/araby-book"
+
 [arborly."0.3.3"]
 url = "https://packages.typst.org/preview/arborly-0.3.3.tar.gz"
 hash = "sha256-/zBYHcjZ9l9UbwY+kkqSY5jD6FiLiTC19d1cVQX0eAM="
@@ -4027,6 +4071,24 @@ license = [
     "MIT",
 ]
 
+[bme-vik-azslab-thesis."1.0.0"]
+url = "https://packages.typst.org/preview/bme-vik-azslab-thesis-1.0.0.tar.gz"
+hash = "sha256-h0CG48ktkME+86cdQHBYpthLBZUbxAZ6k0v/z7IgBh4="
+typstDeps = [
+    "alexandria_0_2_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_3_0",
+    "physica_0_9_8",
+    "theorion_0_6_0",
+]
+description = "Template for theses at the Faculty of Electrical Engineering and Informatics (VIK), Budapest University of Technology and Economics (BME"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/afranko/bme-vik-thesis-template"
+
 [board-n-pieces."0.9.0"]
 url = "https://packages.typst.org/preview/board-n-pieces-0.9.0.tar.gz"
 hash = "sha256-al0YD3QVzCTSLoDpNPKeRNhNIMzkKigDtenEuMKZVwQ="
@@ -4236,6 +4298,23 @@ license = [
     "Apache-2.0",
 ]
 
+[bookly."5.1.0"]
+url = "https://packages.typst.org/preview/bookly-5.1.0.tar.gz"
+hash = "sha256-OPUCyC3QfWuwEG08zcuThhxRl1SFJ5freW88wqgZVr0="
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
 [bookly."5.0.0"]
 url = "https://packages.typst.org/preview/bookly-5.0.0.tar.gz"
 hash = "sha256-WmGR5m8EVqPdj399fNFdvFm/OZYWu8rO3yvNLSpo5kA="
@@ -5125,6 +5204,19 @@ license = [
 ]
 homepage = "https://github.com/DJDuque/bye-ubc"
 
+[bypst."0.5.0"]
+url = "https://packages.typst.org/preview/bypst-0.5.0.tar.gz"
+hash = "sha256-3UsiT7N+fhAu1ZPFfaCBH/IPluMaOfoo0D/iOuitSt4="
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
 [bypst."0.4.0"]
 url = "https://packages.typst.org/preview/bypst-0.4.0.tar.gz"
 hash = "sha256-LO9dL4QnGJC0XCKMf46D48DJPa/b1PGxkxsvLl4ahOo="
@@ -6161,6 +6253,36 @@ license = [
 ]
 homepage = "https://github.com/johannes-wolf/cetz-venn"
 
+[cgreet."0.2.1"]
+url = "https://packages.typst.org/preview/cgreet-0.2.1.tar.gz"
+hash = "sha256-MQICWq2z2zL7lgP+6Hg6DY6nwcpngoV3ehCaAVPxD6w="
+typstDeps = []
+description = "Compose formal German salutations with titles"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+
+[chalkdeck."0.1.0"]
+url = "https://packages.typst.org/preview/chalkdeck-0.1.0.tar.gz"
+hash = "sha256-5jgD1JrIlsJEB+VSceTFgJvH5LNB7YHzJX+BjoxUm2U="
+typstDeps = []
+description = "Chalkboard, notebook and graph-paper slides, right-to-left ready"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/chalkdeck"
+
+[chalks."0.1.1"]
+url = "https://packages.typst.org/preview/chalks-0.1.1.tar.gz"
+hash = "sha256-0zBHjRPX8xaXTbLk5kDSPvCMkiOKYsk7vEaBZDxP7TE="
+typstDeps = []
+description = "Draw hand-sketched figures and annotations in pencil or chalk"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/chalks"
+
 [chalks."0.1.0"]
 url = "https://packages.typst.org/preview/chalks-0.1.0.tar.gz"
 hash = "sha256-mvSdqNvUDuFUBz3SH3KGlRfZsP9F1GNAYbYK56V2bRs="
@@ -6252,6 +6374,16 @@ license = [
 ]
 homepage = "https://github.com/sylvanfranklin/chatter"
 
+[check-six."0.1.0"]
+url = "https://packages.typst.org/preview/check-six-0.1.0.tar.gz"
+hash = "sha256-cnc+u6B+KpqQbBmA5Jx6YBEy+nS9v9slmIl5o7c8ezA="
+typstDeps = []
+description = "A simple, dotted-leader checklist layout for procedure checklists (e.g. for aviation"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Dottellini/check-six"
+
 [cheda-seu-thesis."0.3.4"]
 url = "https://packages.typst.org/preview/cheda-seu-thesis-0.3.4.tar.gz"
 hash = "sha256-PguusfcdtPd1RZ0cLORjsLaPGDFpD7z/GqEaPqbShNw="
@@ -6465,6 +6597,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/chemicoms-paper"
 
+[chengsi."0.1.0"]
+url = "https://packages.typst.org/preview/chengsi-0.1.0.tar.gz"
+hash = "sha256-MWeYtLk+VtE3Nj+5R9mXvmMiAGsvfOdHIHGFqWR29YE="
+typstDeps = []
+description = "Chinese and English mathematics notes in three palettes"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/zhaozigu/typst-chengsi-template"
+
 [cheq."0.4.0"]
 url = "https://packages.typst.org/preview/cheq-0.4.0.tar.gz"
 hash = "sha256-fHTSMP4WSXOISc4TS09LFYDUp40+WAhoXiF4tn3qfhY="
@@ -8372,6 +8514,18 @@ license = [
 ]
 homepage = "https://github.com/pvelayudhan/clean-uoft-thesis"
 
+[cleanified-hpi-research-proposal."0.3.0"]
+url = "https://packages.typst.org/preview/cleanified-hpi-research-proposal-0.3.0.tar.gz"
+hash = "sha256-AMRIIUa7lzgYdtjQqHPtoFM9RSq9oCdfKIU24XuE4bs="
+typstDeps = [
+    "biceps_0_0_1",
+]
+description = "Clean-Asthetic HPI Research Proposal"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.hpi.de/robert.richter/typst-research-proposal-template/"
+
 [cleanified-hpi-research-proposal."0.2.0"]
 url = "https://packages.typst.org/preview/cleanified-hpi-research-proposal-0.2.0.tar.gz"
 hash = "sha256-F/DrtCtiQS756pZOTT3BeiywO3vkrapgMk8Q4bA2ywc="
@@ -9407,6 +9561,22 @@ license = [
 ]
 homepage = "https://github.com/azzamjhd/community-pens-report"
 
+[community-urban-housing-lease-contract."0.1.0"]
+url = "https://packages.typst.org/preview/community-urban-housing-lease-contract-0.1.0.tar.gz"
+hash = "sha256-x//87FvESMLuNE+DGy/rsOQWxCjVDjQDRbgfAxWmkm8="
+typstDeps = [
+    "cuti_0_4_0",
+    "itemize_0_2_0",
+    "numbly_0_1_0",
+    "pointless-size_0_1_3",
+    "zh-kit_0_1_0",
+]
+description = "城镇房屋租赁合同。Urban Housing Lease Contract"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/xialugui/community-urban-housing-lease-contract"
+
 [commute."0.3.0"]
 url = "https://packages.typst.org/preview/commute-0.3.0.tar.gz"
 hash = "sha256-HmdNs0aGWjv76Fa6HvSc6xijfKIyQx/75TT9Ui5Uo04="
@@ -9606,6 +9776,26 @@ license = [
 ]
 homepage = "https://github.com/ODAncona/confusion-matrix"
 
+[conic-toan."0.3.8"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.8.tar.gz"
+hash = "sha256-JCZ0rql/RPxUkj82XRyUQlyDwCTgDKlMVhudL48IHEA="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
+[conic-toan."0.3.7"]
+url = "https://packages.typst.org/preview/conic-toan-0.3.7.tar.gz"
+hash = "sha256-gNFEH5jeOeUkg/DfVmB7qUdp/dmtPU8TRgRXgL6RScU="
+typstDeps = []
+description = "Draw math figures, graphs and variation tables"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Thutran1891/conic-toan"
+
 [conic-toan."0.3.6"]
 url = "https://packages.typst.org/preview/conic-toan-0.3.6.tar.gz"
 hash = "sha256-vZ/Ok/0+YDJqb72nu/MNYKRyu7WZ0yLNPvukW6ovmtQ="
@@ -10026,6 +10216,23 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-ctxjs-package"
 
+[ctyp."0.3.2"]
+url = "https://packages.typst.org/preview/ctyp-0.3.2.tar.gz"
+hash = "sha256-U+SrDU4RxkI83IR8EkA+NfaWm3khwJErMIrdZ1h8nHQ="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "elembic_1_1_1",
+    "marge_0_1_0",
+    "theorion_0_6_0",
+    "tidy_0_4_3",
+]
+description = "A helper package for Chinese typography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hpdell/ctyp"
+
 [ctyp."0.3.1"]
 url = "https://packages.typst.org/preview/ctyp-0.3.1.tar.gz"
 hash = "sha256-8p3YLwQUxChyDDkZvW34hgt8OJjn3Jd7Yv4hSzSBNbw="
@@ -11307,6 +11514,16 @@ license = [
     "MIT-0",
 ]
 
+[dgs."0.0.1"]
+url = "https://packages.typst.org/preview/dgs-0.0.1.tar.gz"
+hash = "sha256-EZ2SQBjPfYU9BslphtzqW4KdhD2voWI6QmSQXlBhIvQ="
+typstDeps = []
+description = "Dynamic Geometry Software — plot shapes, equations, and geometric constructions with a GeoGebra-like coordinate system"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Xyndra/typst_dgs"
+
 [dhbw-oderso."2.4.0"]
 url = "https://packages.typst.org/preview/dhbw-oderso-2.4.0.tar.gz"
 hash = "sha256-qlKEZ7vVY2nQujhkJlKe0aaTpR78tIhqVRtV11QxREw="
@@ -11926,6 +12143,17 @@ license = [
     "MIT",
 ]
 
+[dorodango."0.3.0"]
+url = "https://packages.typst.org/preview/dorodango-0.3.0.tar.gz"
+hash = "sha256-twq4frs5pYo7eVzb5akc2nXlIR+RqjPNxSofoYWtvTU="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "A package for drawing squircles with tunable corner smoothing"
+license = [
+    "MIT",
+]
+
 [dorodango."0.2.0"]
 url = "https://packages.typst.org/preview/dorodango-0.2.0.tar.gz"
 hash = "sha256-AcnuSXHRThxuWjpyuGRKxHfJtq2lISkxlmGk4libeOQ="
@@ -12069,6 +12297,18 @@ license = [
 ]
 homepage = "https://github.com/jonas-schulze/drawmatrix-typst"
 
+[drawstring."0.1.0"]
+url = "https://packages.typst.org/preview/drawstring-0.1.0.tar.gz"
+hash = "sha256-KXV5ZtcBfMdaY77OqrnGM8rM4L6rhRj9gGxwk0RE6ws="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw string diagrams for Markov and copy-discard categories"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fzaiser/drawstring"
+
 [droplet."0.3.1"]
 url = "https://packages.typst.org/preview/droplet-0.3.1.tar.gz"
 hash = "sha256-ngKk23tUePES0KJ8ywikO1xSDmYkJyr1VANLxV3ILVY="
@@ -12165,6 +12405,16 @@ license = [
 ]
 homepage = "https://github.com/DVDTSB/dvdtyp"
 
+[ea-nasir."0.1.0"]
+url = "https://packages.typst.org/preview/ea-nasir-0.1.0.tar.gz"
+hash = "sha256-en3SQAZoXD+ADdm4WUWYqb2n58mvEWNKtjEr5tQs3zg="
+typstDeps = []
+description = "Plaintext accounting: manage accounts and transactions for multiple currencies and create reports from that. Parse and process beancount files"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/runjak/ea-nasir"
+
 [easy-abi-ausarbeitung."0.1.0"]
 url = "https://packages.typst.org/preview/easy-abi-ausarbeitung-0.1.0.tar.gz"
 hash = "sha256-UyrNdnu35NxweUyly1fkIPsvtTdQzrTzs/yumkJ/YxA="
@@ -13543,6 +13793,26 @@ license = [
 ]
 homepage = "https://github.com/EsotericSquishyy/ergo"
 
+[erna."0.2.0"]
+url = "https://packages.typst.org/preview/erna-0.2.0.tar.gz"
+hash = "sha256-oVKN/Kno7gUG4AZ3HRwJwnwerTincnOjTzgZLZMW9js="
+typstDeps = []
+description = "Arrange images in neat rows, aka magazine layout"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://codeberg.org/tad-lispy/erna"
+
+[erna."0.1.0"]
+url = "https://packages.typst.org/preview/erna-0.1.0.tar.gz"
+hash = "sha256-RQvIntmzcF3MtLbl5kria+3aruRmV5jw0rV7Fllanhk="
+typstDeps = []
+description = "Arrange images in neat rows, aka magazine layout"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://codeberg.org/tad-lispy/erna"
+
 [eskd-drafting."0.1.0"]
 url = "https://packages.typst.org/preview/eskd-drafting-0.1.0.tar.gz"
 hash = "sha256-wR3qHKTd3LeGfLxDLzAhBDhVe4cbEAICAG9X7mOR/vw="
@@ -13810,6 +14080,19 @@ license = [
 ]
 homepage = "https://github.com/wensimehrp/exemel"
 
+[exercise-bank."0.6.4"]
+url = "https://packages.typst.org/preview/exercise-bank-0.6.4.tar.gz"
+hash = "sha256-WqXMWHa+EcFMWvBcTRna2DwUofp5oJFzbkmYn1J0p5Y="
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
 [exercise-bank."0.6.3"]
 url = "https://packages.typst.org/preview/exercise-bank-0.6.3.tar.gz"
 hash = "sha256-IUXanpSZDisePhtgRbTfSimxtg/mZ3RG7mKPZnHv/sk="
@@ -14359,6 +14642,17 @@ license = [
 ]
 homepage = "https://github.com/gbchu/ezexam.git"
 
+[faboxyst."0.1.0"]
+url = "https://packages.typst.org/preview/faboxyst-0.1.0.tar.gz"
+hash = "sha256-BYRznkgzngoaYoQC4INhuTEt09Uu6EoGVrlAyaMxDAk="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Coloured, titled boxes — a tcolorbox-style toolkit"
+license = [
+    "MIT",
+]
+
 [facade."0.1.0"]
 url = "https://packages.typst.org/preview/facade-0.1.0.tar.gz"
 hash = "sha256-AG+uCJhtsQv59bGnpLIvIokARcKSShdT2O0c4//E12U="
@@ -14510,6 +14804,22 @@ license = [
 ]
 homepage = "https://github.com/yangyuchenhahaha/-typst-"
 
+[fei-thesis."0.0.7"]
+url = "https://packages.typst.org/preview/fei-thesis-0.0.7.tar.gz"
+hash = "sha256-wZxs1Q9Qa8WexiGWTxcUk5/VuaaEbGK8R9CSaDbQEeM="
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
+
 [fei-thesis."0.0.2"]
 url = "https://packages.typst.org/preview/fei-thesis-0.0.2.tar.gz"
 hash = "sha256-1yVlrzSMbLGEzVZHq+U1WEI4fdqw3yfw5qjyVeM4mZM="
@@ -14742,6 +15052,19 @@ license = [
 ]
 homepage = "https://github.com/itpyi/typst-plot"
 
+[figchild."0.1.0"]
+url = "https://packages.typst.org/preview/figchild-0.1.0.tar.gz"
+hash = "sha256-eLy+HhvNNtb59YCW0XTyw9wQD+bv0IUAIDfi8gpqiZ4="
+typstDeps = [
+    "cetz_0_5_2",
+    "scrawl_0_1_0",
+]
+description = "A faithful port of the LaTeX figchild package: 561 colourful figures for children's activities, rendered with CeTZ (exact) or Scrawl (hand-drawn"
+license = [
+    "LPPL-1.3c",
+]
+homepage = "https://github.com/fergousA/figchild"
+
 [fine-lncs."0.6.5"]
 url = "https://packages.typst.org/preview/fine-lncs-0.6.5.tar.gz"
 hash = "sha256-ln2y5DD9+hbOXXKMBFiz9sxeA5NozyCBwUaMhNWwGOE="
@@ -16022,6 +16345,16 @@ license = [
 ]
 homepage = "https://github.com/Freezy727/freeCV"
 
+[fretwork."0.4.0"]
+url = "https://packages.typst.org/preview/fretwork-0.4.0.tar.gz"
+hash = "sha256-STTvV6TUONQTtXhAcWhB7z1HCTTozepj/fGtyW8P+iQ="
+typstDeps = []
+description = "Publication-quality guitar tablature: rhythm stems, technique symbols and ASCII tab import"
+license = [
+    "EUPL-1.2",
+]
+homepage = "https://github.com/snaggen/fretwork"
+
 [fretwork."0.3.0"]
 url = "https://packages.typst.org/preview/fretwork-0.3.0.tar.gz"
 hash = "sha256-ZMyRDg4SgFVYNUooVDJlx+V2cjhS8iQgEoR2hOiSFk8="
@@ -16105,6 +16438,30 @@ license = [
 ]
 homepage = "https://github.com/HSGamer/fsb-thesis-template"
 
+[ftn77-thesis."0.2.0"]
+url = "https://packages.typst.org/preview/ftn77-thesis-0.2.0.tar.gz"
+hash = "sha256-dlj/3Lnq4QmGGNl8fW0UX8QK5H9iA6uN4yw/VuUD76Y="
+typstDeps = [
+    "glossy_0_9_2",
+]
+description = "Unofficial Bachelor's/Master's thesis on Faculty of Technical Sciences (FTN), University of Novi Sad"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/cetkovicaleksa/ftn77-thesis"
+
+[ftn77-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/ftn77-thesis-0.1.0.tar.gz"
+hash = "sha256-yFy0n/YssiN8hnY0Ngg786dvjSJ670Y2vje8uWm2AkQ="
+typstDeps = [
+    "glossy_0_9_2",
+]
+description = "Unofficial Bachelor's/Master's thesis on Faculty of Technical Sciences (FTN), University of Novi Sad"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/cetkovicaleksa/ftn77-thesis"
+
 [fubell."0.1.0"]
 url = "https://packages.typst.org/preview/fubell-0.1.0.tar.gz"
 hash = "sha256-p0vrrFse8F/swSET+0pA3if2L18ndoX6M9lmfqOni9c="
@@ -16680,6 +17037,18 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.12.0"]
+url = "https://packages.typst.org/preview/genotypst-0.12.0.tar.gz"
+hash = "sha256-GhW+FS5VHTlh/3/KNTL1GPKLWoYyPGEDPpN9ks0XMag="
+typstDeps = [
+    "tiptoe_0_4_0",
+]
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.11.0"]
 url = "https://packages.typst.org/preview/genotypst-0.11.0.tar.gz"
 hash = "sha256-elu67JVgoMCl462d3tpcDFBM1wmu7dK1tW+sTiFa2vg="
@@ -16962,6 +17331,16 @@ license = [
     "MIT",
 ]
 
+[geomtools."0.1.0"]
+url = "https://packages.typst.org/preview/geomtools-0.1.0.tar.gz"
+hash = "sha256-2sbC7ObCXPqVVUwIJFvfsEIZ2sV3BOJVQiKla/0WYes="
+typstDeps = []
+description = "Draw rulers, set squares, protractors and compasses on a figure"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/geomtools"
+
 [georges-yetyp."0.2.0"]
 url = "https://packages.typst.org/preview/georges-yetyp-0.2.0.tar.gz"
 hash = "sha256-8D8yog9VhYEhXbOxV3aETd0MkfnM5dp3IxWXZbTa55Y="
@@ -18367,6 +18746,16 @@ license = [
 ]
 homepage = "https://github.com/34j/typst-hagakiii"
 
+[haita."0.4.0"]
+url = "https://packages.typst.org/preview/haita-0.4.0.tar.gz"
+hash = "sha256-VKzh85EiIC+hHBLh+SPOHWfj9POaYrWiv7skjt2XmPE="
+typstDeps = []
+description = "Make Web documentation w/o external tools"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/wensimehrp/haita"
+
 [haita."0.3.0"]
 url = "https://packages.typst.org/preview/haita-0.3.0.tar.gz"
 hash = "sha256-W58ymRG2ozfFVlr+h6sM7iFUGRvJRSKmIY7SEJzy/10="
@@ -18566,6 +18955,16 @@ license = [
 ]
 homepage = "https://github.com/yuegeao/hanzi-calligraphy"
 
+[harvard-gsas-thesis-oat."0.1.6"]
+url = "https://packages.typst.org/preview/harvard-gsas-thesis-oat-0.1.6.tar.gz"
+hash = "sha256-s0SfxFlFnFz1qije2ri9rtIJeL6HOM9jQZhzS8t1ICE="
+typstDeps = []
+description = "PhD Thesis template for Harvard GSAS (Graduate School of Arts and Sciences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Moelf/harvard-gsas-thesis-oat"
+
 [harvard-gsas-thesis-oat."0.1.5"]
 url = "https://packages.typst.org/preview/harvard-gsas-thesis-oat-0.1.5.tar.gz"
 hash = "sha256-hMBp9QOB4t0OC1Fpfem4bGMak9lQ1otHMTbPYhTbu1w="
@@ -18626,6 +19025,16 @@ license = [
 ]
 homepage = "https://github.com/Moelf/harvard-gsas-thesis-oat"
 
+[haw-hamburg."0.10.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-0.10.0.tar.gz"
+hash = "sha256-g5QM4+HhNa61z1NcPAu7iqnHI/aS5zdybLmEym3/eX4="
+typstDeps = []
+description = "Unofficial template for writing a report or thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg."0.9.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-0.9.0.tar.gz"
 hash = "sha256-BRLlNzcQ3KV8AiFACDHuidTii6itPhL1VZ9qLylhTAs="
@@ -18791,6 +19200,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-bachelor-thesis."0.10.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.10.0.tar.gz"
+hash = "sha256-xzkMaGDaskq5ZpD3n+HWogIPdtca4tLfJ89Ixu34CEE="
+typstDeps = [
+    "glossarium_0_5_10",
+    "haw-hamburg_0_10_0",
+]
+description = "Unofficial template for writing a bachelor-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-bachelor-thesis."0.9.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-bachelor-thesis-0.9.0.tar.gz"
 hash = "sha256-dvGXX6gkoL/jBBH5DDgD2/nEH0qC14etgyrfWSn5QSY="
@@ -18973,6 +19395,18 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-expose."0.10.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-expose-0.10.0.tar.gz"
+hash = "sha256-K8qSLELLfLo/jWJ0eIh8j5tFdevNeOjOTLZEUHESOCI="
+typstDeps = [
+    "haw-hamburg_0_10_0",
+]
+description = "Unofficial template for writing an exposé (thesis proposal) in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-expose."0.9.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-expose-0.9.0.tar.gz"
 hash = "sha256-Xqc+BjMgczOlZK8tVyP+d4WAmj3EkpisIMrpvS9iEgM="
@@ -18985,6 +19419,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-master-thesis."0.10.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.10.0.tar.gz"
+hash = "sha256-cPd9JIxSSC7T36zuswu10FNxXn1Hwa0gUlPciDnb5D4="
+typstDeps = [
+    "glossarium_0_5_10",
+    "haw-hamburg_0_10_0",
+]
+description = "Unofficial template for writing a master-thesis in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-master-thesis."0.9.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-master-thesis-0.9.0.tar.gz"
 hash = "sha256-eEqDvJdzLcNeu0uhOEf3nFzxiyuPU2peH3XqxiiVUdo="
@@ -19167,6 +19614,19 @@ license = [
 ]
 homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
 
+[haw-hamburg-report."0.10.0"]
+url = "https://packages.typst.org/preview/haw-hamburg-report-0.10.0.tar.gz"
+hash = "sha256-PgASnqgzXIiN5Do1CYxYmv8cq0bIkJRzGvHaR6FM9kI="
+typstDeps = [
+    "glossarium_0_5_10",
+    "haw-hamburg_0_10_0",
+]
+description = "Unofficial template for writing a report in the HAW Hamburg Faculty of Computer Science and Digital Society style"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template"
+
 [haw-hamburg-report."0.9.0"]
 url = "https://packages.typst.org/preview/haw-hamburg-report-0.9.0.tar.gz"
 hash = "sha256-z/ndGFPdwTAx0ABb/dzdscveHhdsW6ZgHZ7yjX5eFH0="
@@ -21354,6 +21814,21 @@ license = [
 ]
 homepage = "https://github.com/ad-si/invoice-maker"
 
+[invoice-pro."0.4.2"]
+url = "https://packages.typst.org/preview/invoice-pro-0.4.2.tar.gz"
+hash = "sha256-KmGM6mtyFSY3Gc5v51rbmg/gZWxfOSBp8FGE0ADcur8="
+typstDeps = [
+    "ibanator_0_1_0",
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
 [invoice-pro."0.4.1"]
 url = "https://packages.typst.org/preview/invoice-pro-0.4.1.tar.gz"
 hash = "sha256-NI4v5jlM/GN2flF4Ctc44ggNGsr9xQXvIwUQu1aBqWE="
@@ -22303,6 +22778,16 @@ license = [
 ]
 homepage = "https://github.com/tianyi-smile/itemize"
 
+[itemplate."0.1.0"]
+url = "https://packages.typst.org/preview/itemplate-0.1.0.tar.gz"
+hash = "sha256-Ff/8eqjO6JGvwGCxFeqCB38ZSUaxVhQ3iPJdnEWyvrQ="
+typstDeps = []
+description = "A html template developed by an amateur, use with caution"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/hexiongwu1995/iTemplate"
+
 [its-scripted."0.1.0"]
 url = "https://packages.typst.org/preview/its-scripted-0.1.0.tar.gz"
 hash = "sha256-Q7zPoW9hjAoirl2xb5sG2/tY3ornofX1hq6B6OIQBHo="
@@ -22987,6 +23472,26 @@ license = [
     "MIT",
 ]
 
+[jxl-loader."0.4.0"]
+url = "https://packages.typst.org/preview/jxl-loader-0.4.0.tar.gz"
+hash = "sha256-4qF3mIGLWfz4Ij/bcrLkH1DVUgvMpGkmNMIQ1sIwE7A="
+typstDeps = []
+description = "JPEG XL (JXL) decoder and loader"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/frabera/jxltypst"
+
+[jxl-loader."0.3.0"]
+url = "https://packages.typst.org/preview/jxl-loader-0.3.0.tar.gz"
+hash = "sha256-7mPzyMTSEsUoTU9XgaBa1W7qhQJMnA2QgE+nyWu2gwc="
+typstDeps = []
+description = "JPEG XL (JXL) decoder and loader"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/frabera/jxltypst"
+
 [k-mapper."1.4.0"]
 url = "https://packages.typst.org/preview/k-mapper-1.4.0.tar.gz"
 hash = "sha256-f3ee+jHt9zaSYJj3tUrPk6dgUsVNO/gCeW4EuAZdayQ="
@@ -23049,6 +23554,16 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/kalt"
 
+[kangaroo."0.1.0"]
+url = "https://packages.typst.org/preview/kangaroo-0.1.0.tar.gz"
+hash = "sha256-uC/dnk5mMf59ZvnUQmd8w5Q27NxTl8QnRJWHwGe9p3g="
+typstDeps = []
+description = "Cryptographic notation and game-hopping proofs in the style of The Joy of Cryptography"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/interrato/kangaroo"
+
 [kanjimo."0.1.0"]
 url = "https://packages.typst.org/preview/kanjimo-0.1.0.tar.gz"
 hash = "sha256-6caBsc8kZytwVe0XEPiX0qiw5xPe0lPWDwGJVZcRCzE="
@@ -23250,6 +23765,16 @@ license = [
     "MIT",
 ]
 
+[kinetic-kit."0.1.1"]
+url = "https://packages.typst.org/preview/kinetic-kit-0.1.1.tar.gz"
+hash = "sha256-GxJubl3zVF+Pm6i5zZPlYcQ4WRHc+0Ih/qwjhP9HbJU="
+typstDeps = []
+description = "Doctoral thesis published through KIT Scientific Publishing"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ll-nick/kinetic-kit"
+
 [kinetic-kit."0.1.0"]
 url = "https://packages.typst.org/preview/kinetic-kit-0.1.0.tar.gz"
 hash = "sha256-4CAenShsYyuRVEjrCwPdhqM3+H/Ebhxq3pw3IrwaZyI="
@@ -23631,6 +24156,21 @@ license = [
 ]
 homepage = "https://github.com/mbollmann/typst-kunskap"
 
+[kzn-ma."0.1.1"]
+url = "https://packages.typst.org/preview/kzn-ma-0.1.1.tar.gz"
+hash = "sha256-cnX0ot9Mi2rQuQndMvGXog38csGHmQyhb7e/laYA3XE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "typsium_0_3_2",
+    "unify_0_8_1",
+]
+description = "Template for Matura Work at KZN"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/itkzn/ma-template"
+
 [kzn-ma."0.1.0"]
 url = "https://packages.typst.org/preview/kzn-ma-0.1.0.tar.gz"
 hash = "sha256-9EyaDxm8BVd4CrN1Tn8eEZr0r+TjSzndRC/iiMYb/iA="
@@ -24294,6 +24834,16 @@ license = [
 ]
 homepage = "https://github.com/Sematre/typst-letter-pro"
 
+[letterloom."3.0.2"]
+url = "https://packages.typst.org/preview/letterloom-3.0.2.tar.gz"
+hash = "sha256-GaWffvXIO/sGUvEVZWwHhi4jmsHSB1znj2QTH9D4hDM="
+typstDeps = []
+description = "A highly customizable template for polished and professional letters"
+license = [
+    "Unlicense",
+]
+homepage = "https://github.com/nandac/letterloom"
+
 [letterloom."3.0.1"]
 url = "https://packages.typst.org/preview/letterloom-3.0.1.tar.gz"
 hash = "sha256-+rbqcwvUVQRVr3WizAUE921DueYkPInrvggfJlRJmqo="
@@ -25100,6 +25650,26 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[malos-book-style."1.0.0"]
+url = "https://packages.typst.org/preview/malos-book-style-1.0.0.tar.gz"
+hash = "sha256-zvDIJuhtHJOhQleTEyO01/AV/zdt+4oKz7nObjI2e44="
+typstDeps = []
+description = "A book template based on Malo's Presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-book-style"
+
+[malos-presets."1.5.0"]
+url = "https://packages.typst.org/preview/malos-presets-1.5.0.tar.gz"
+hash = "sha256-jWaCNiT3TIYfDD7Q6yy/GteR+zEbVxAFTvcg731Wiwc="
+typstDeps = []
+description = "A set of bare-bones presets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MDLC01/malos-presets"
+
 [malos-presets."1.4.0"]
 url = "https://packages.typst.org/preview/malos-presets-1.4.0.tar.gz"
 hash = "sha256-l3frbhFPkYgKFRMENfD1teDJzBa66wcRm9ZVAG2SB7I="
@@ -25665,6 +26235,16 @@ license = [
 ]
 homepage = "https://github.com/krisjdev/university-of-lincoln-thesis"
 
+[marius-dhbw-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/marius-dhbw-thesis-0.1.0.tar.gz"
+hash = "sha256-cwcV7kRhyqYupKUzLkz3hMDGGIyBz7J1ubAGcN+TSRg="
+typstDeps = []
+description = "A configurable template for academic theses at DHBW"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/mariusschermann/marius-dhbw-thesis"
+
 [markly."0.4.0"]
 url = "https://packages.typst.org/preview/markly-0.4.0.tar.gz"
 hash = "sha256-XuMKgEAYTC8qhgqrewFjC6G5xj702UUBrZAmyiCen1A="
@@ -25701,6 +26281,38 @@ license = [
 ]
 homepage = "https://github.com/cskeeters/typst-markly"
 
+[master-piece-ntnu."0.3.0"]
+url = "https://packages.typst.org/preview/master-piece-ntnu-0.3.0.tar.gz"
+hash = "sha256-9uJWPuYQM+d+EfuHShrFyapr6ZKIwt3o9uFx1NbkhnI="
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
+[mastermind."0.2.1"]
+url = "https://packages.typst.org/preview/mastermind-0.2.1.tar.gz"
+hash = "sha256-O/89T5un7WSCHkFZ+6It9I6yj70wx2YxCFmxmCjhIcI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw UML class diagrams"
+license = [
+    "GPL-3.0-or-later",
+]
+
 [mastermind."0.2.0"]
 url = "https://packages.typst.org/preview/mastermind-0.2.0.tar.gz"
 hash = "sha256-A8UvEh9ZCio/LI3ZUaZkLrUURLUpHq7cmLrF1w+fVSw="
@@ -26130,6 +26742,17 @@ license = [
 ]
 homepage = "https://github.com/Vanille-N/meander.typ"
 
+[measured-jair."0.1.0"]
+url = "https://packages.typst.org/preview/measured-jair-0.1.0.tar.gz"
+hash = "sha256-YneKbRoJWG/o+6ms2mJQZDewHQen072+qZZCR5cI1wc="
+typstDeps = []
+description = "Article for the Journal of Artificial Intelligence Research (JAIR"
+license = [
+    "MIT",
+    "MIT-0",
+]
+homepage = "https://github.com/veryviolet/jair-typst"
+
 [mechanical-system-cetz-34j."1.1.5"]
 url = "https://packages.typst.org/preview/mechanical-system-cetz-34j-1.1.5.tar.gz"
 hash = "sha256-H9jq/g2tCJP/D3ZpK1PxnF54KNev6RaobJzcMJlAtzA="
@@ -26316,6 +26939,17 @@ license = [
 ]
 homepage = "https://github.com/davidculemann/typst-templates"
 
+[merman."0.3.0"]
+url = "https://packages.typst.org/preview/merman-0.3.0.tar.gz"
+hash = "sha256-RQy8fyAPGgmtP+SCPv5w5j8no3dxKciUYqlyXTnw6h4="
+typstDeps = []
+description = "Render Mermaid diagrams as SVG"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/Latias94/merman"
+
 [merman."0.2.0"]
 url = "https://packages.typst.org/preview/merman-0.2.0.tar.gz"
 hash = "sha256-kNpv39VCyAm+9F/9Vcxcx4xSkwinpLQ4IkWqEig8GHk="
@@ -26338,6 +26972,30 @@ license = [
 ]
 homepage = "https://github.com/Latias94/merman"
 
+[mesa."0.5.1"]
+url = "https://packages.typst.org/preview/mesa-0.5.1.tar.gz"
+hash = "sha256-LFjBLra98PydHnThStnwUiON8TdpDpu0MYO4m80ATSI="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw semiconductor devices and fabrication process flows from GDS layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/digiefel/mesa"
+
+[mesa."0.5.0"]
+url = "https://packages.typst.org/preview/mesa-0.5.0.tar.gz"
+hash = "sha256-TqP1At3oB1YcsWCQ4CbeJK7JUCw/S03MYPWCdswsxSs="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Draw semiconductor devices and fabrication process flows from GDS layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/digiefel/mesa"
+
 [mesa."0.4.0"]
 url = "https://packages.typst.org/preview/mesa-0.4.0.tar.gz"
 hash = "sha256-k01KbZxO4yGYPIyb7lejxW95COSu131Mo/VIrWtuz6E="
@@ -26374,6 +27032,18 @@ license = [
 ]
 homepage = "https://github.com/digiefel/mesa"
 
+[meshpad."0.1.1"]
+url = "https://packages.typst.org/preview/meshpad-0.1.1.tar.gz"
+hash = "sha256-UJQGPYU8xSF0aSYDrpNrJPeUYxrWNh7NDHwBOCCTzCM="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Configurable grid backgrounds for printable worksheets: square, ruled and dot grids, with darker major lines every N steps, with CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/13Stokes31/meshpad"
+
 [meshpad."0.1.0"]
 url = "https://packages.typst.org/preview/meshpad-0.1.0.tar.gz"
 hash = "sha256-d2Vw4qAwbO3tQcNfYbwfCl5cFDYgA6we8a6ZsJKlTyE="
@@ -26835,6 +27505,20 @@ license = [
 ]
 homepage = "https://github.com/Dav1com/minerva-report-fcfm"
 
+[minerva-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/minerva-thesis-0.3.0.tar.gz"
+hash = "sha256-VOyl+fzezHVf32gsNMGKBjRyeEkOlYoZHTkWGXc2tS0="
+typstDeps = [
+    "abbr_0_3_1",
+    "hydra_0_6_3",
+    "subpar_0_2_2",
+]
+description = "Doctoral and master's theses using both generic and Ghent University specific functions and features"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/lvandevelde/typst-minerva-thesis"
+
 [minerva-thesis."0.2.4"]
 url = "https://packages.typst.org/preview/minerva-thesis-0.2.4.tar.gz"
 hash = "sha256-J1i9KnJh7g9SCRJMd4VGo+XA7BBySlIqd5UrF6Ws5o8="
@@ -27294,6 +27978,16 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/mino"
 
+[mise-en-place."0.1.0"]
+url = "https://packages.typst.org/preview/mise-en-place-0.1.0.tar.gz"
+hash = "sha256-hVMcu6uzQFCQoC42rh4FIoMm9gRBUJB7zXgOkXp8m3k="
+typstDeps = []
+description = "Cooking recipe diagram generator based on the recipe format from https://www.cookingforengineers.com"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jan-Kulpas/mise-en-place"
+
 [mitex."0.2.7"]
 url = "https://packages.typst.org/preview/mitex-0.2.7.tar.gz"
 hash = "sha256-BG4csWQ2NjjXFIg+mHpTcdXURkR29x8eNugpiTwZpJ0="
@@ -28913,6 +29607,25 @@ license = [
 ]
 homepage = "https://github.com/SergeyGorchakov/russian-phd-thesis-template-typst"
 
+[modern-scut-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-scut-thesis-0.1.0.tar.gz"
+hash = "sha256-I6dTl1WjGZuj06h3c1HcRnKBcViRnQHWbA7EIWeIMEM="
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
 [modern-se-kul-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-se-kul-thesis-0.1.0.tar.gz"
 hash = "sha256-5mVvT7tdhp1w46FZuvxLRK5G09eVfk1zbXTXlBTXLEY="
@@ -29661,6 +30374,18 @@ license = [
 ]
 homepage = "https://github.com/martin-cao/modern-tust-thesis"
 
+[modern-ucas-thesis."0.3.0"]
+url = "https://packages.typst.org/preview/modern-ucas-thesis-0.3.0.tar.gz"
+hash = "sha256-g5eGhkt5Y63/m/fDSmZeo4j/1aIfejx7XvlAPDlpan4="
+typstDeps = [
+    "cuti_0_4_0",
+]
+description = "Master or doctoral thesis at the University of Chinese Academy of Sciences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Vncntvx/modern-ucas-thesis"
+
 [modern-ucas-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/modern-ucas-thesis-0.2.0.tar.gz"
 hash = "sha256-y6d7V1C6X1mnW1raESk0/bU9bw4a5Gf5GVCK/T9Jaq0="
@@ -30344,6 +31069,24 @@ license = [
 ]
 homepage = "https://github.com/pavelzw/moderner-cv"
 
+[modernpro-coverletter."1.0.2"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.2.tar.gz"
+hash = "sha256-NqigM5hjtOacUexjGIakoaLS+30PcIXt0LjKaPtHQlA="
+typstDeps = []
+description = "A clean, modern cover letter and statement template for academic and professional applications"
+license = [
+    "MIT",
+]
+
+[modernpro-coverletter."1.0.1"]
+url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.1.tar.gz"
+hash = "sha256-nLHLkO4+qJGqTiE5GcfrD3M3ckjTlcpQexV9/ODrst4="
+typstDeps = []
+description = "A clean, modern cover letter and statement template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-coverletter."1.0.0"]
 url = "https://packages.typst.org/preview/modernpro-coverletter-1.0.0.tar.gz"
 hash = "sha256-rLnuS6Bu0a5Cn84kxauGdeEbKOMSvFJHUhDjlJxHe9w="
@@ -30445,6 +31188,15 @@ license = [
 ]
 homepage = "https://github.com/jxpeng98/typst-coverletter"
 
+[modernpro-cv."2.1.1"]
+url = "https://packages.typst.org/preview/modernpro-cv-2.1.1.tar.gz"
+hash = "sha256-ZMv64sV/3PDku9iXid0SYle/JOrKEcHkJCvd5Iyv8U8="
+typstDeps = []
+description = "A clean, modern CV template for academic and professional applications"
+license = [
+    "MIT",
+]
+
 [modernpro-cv."2.1.0"]
 url = "https://packages.typst.org/preview/modernpro-cv-2.1.0.tar.gz"
 hash = "sha256-zpaYIiWH86UyNz2WuV8aaYsf5+w0XNbmohPQ5/lM4OI="
@@ -30671,6 +31423,18 @@ license = [
 ]
 homepage = "https://github.com/rice8y/molchemist"
 
+[molfig."0.1.5"]
+url = "https://packages.typst.org/preview/molfig-0.1.5.tar.gz"
+hash = "sha256-kq09NgZqq+EsjEGtjxzCWv6bv2+UVwYnajCnDRwV7Ds="
+typstDeps = [
+    "maquette_0_1_3",
+]
+description = "Render molecular structures through maquette"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/molfig"
+
 [molfig."0.1.4"]
 url = "https://packages.typst.org/preview/molfig-0.1.4.tar.gz"
 hash = "sha256-15B0BSNBMmP1gUPQ9VzmTxopK9rOOK7Hgyxnh53uSYw="
@@ -30743,6 +31507,16 @@ license = [
 ]
 homepage = "https://github.com/TPPPP72/monet-touying-cdu"
 
+[monofolio."0.1.0"]
+url = "https://packages.typst.org/preview/monofolio-0.1.0.tar.gz"
+hash = "sha256-hDSYfiyZ8dwu5Sm06EFdhe151qon5Z4F/oLm9Lehl/E="
+typstDeps = []
+description = "A modular, data-driven, minimal resume framework designed to make customization simple"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/harshkaso/monofolio"
+
 [moodular."0.1.0"]
 url = "https://packages.typst.org/preview/moodular-0.1.0.tar.gz"
 hash = "sha256-DdYByRv7l7idU6PCXSjmfwr/yVlZYn/U8yvLIE1Q470="
@@ -30767,6 +31541,16 @@ license = [
 ]
 homepage = "https://github.com/vincentarelbundock/mosaic"
 
+[mousse-notes."2.0.0"]
+url = "https://packages.typst.org/preview/mousse-notes-2.0.0.tar.gz"
+hash = "sha256-6s44TA5i3jSAG178WRkGMunnNEF/1DXvazdBdWzTKLo="
+typstDeps = []
+description = "Elegant lecture notes inspired by old math books"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dogeystamp/mousse-notes"
+
 [mousse-notes."1.1.0"]
 url = "https://packages.typst.org/preview/mousse-notes-1.1.0.tar.gz"
 hash = "sha256-FAyLs78XRXsFYg7Zek1SZGUk66Y4Jrsd/+I7hRNnqcY="
@@ -30787,6 +31571,21 @@ license = [
 ]
 homepage = "https://github.com/dogeystamp/mousse-notes"
 
+[moustaches."0.1.1"]
+url = "https://packages.typst.org/preview/moustaches-0.1.1.tar.gz"
+hash = "sha256-fIv80ATqCLbmtaCPXqFeyoPiUqxgSHOO1D5DX//w0j4="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "fletcher_0_5_8",
+    "tiptoe_0_4_0",
+]
+description = "Statistiques françaises (tableaux et diagrammes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Akilon27/moustaches"
+
 [moustaches."0.1.0"]
 url = "https://packages.typst.org/preview/moustaches-0.1.0.tar.gz"
 hash = "sha256-I990FoJ5qQu2qqrOanmN8SibtTQXUMyAAdKOepSKeaY="
@@ -31743,6 +32542,16 @@ license = [
     "MIT",
 ]
 
+[nonodraw."1.0.1"]
+url = "https://packages.typst.org/preview/nonodraw-1.0.1.tar.gz"
+hash = "sha256-T9O4TlACc4TpYbb6kK9mJMGCiA1NIx/8kaPibP3npgI="
+typstDeps = []
+description = "Functions for rendering nonogram puzzles in a customizable manner"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/dayala1/nonodraw"
+
 [nonodraw."1.0.0"]
 url = "https://packages.typst.org/preview/nonodraw-1.0.0.tar.gz"
 hash = "sha256-nwhM3WP83llAe+1MvxaVLKGVv2uk/GipAkTGtBanOW0="
@@ -34373,6 +35182,32 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.5.15"]
+url = "https://packages.typst.org/preview/phonokit-0.5.15.tar.gz"
+hash = "sha256-/+hUed5Av1u42slwgQHkEqsvP1KyQzrywo7kssrPUUU="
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
+[phonokit."0.5.14"]
+url = "https://packages.typst.org/preview/phonokit-0.5.14.tar.gz"
+hash = "sha256-mXwsDpAxfqXQN+XSl69PkTjelQeCSgX2mfSHExb4mWA="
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
 [phonokit."0.5.13"]
 url = "https://packages.typst.org/preview/phonokit-0.5.13.tar.gz"
 hash = "sha256-13CArOdlQd4AsYryatVXAPicOzaO5dCVtDyLWcyJF8A="
@@ -35576,6 +36411,18 @@ license = [
 ]
 homepage = "https://github.com/dei-layborer/polytonoi"
 
+[porygon."0.1.1"]
+url = "https://packages.typst.org/preview/porygon-0.1.1.tar.gz"
+hash = "sha256-bkP4o5QH3bT8+sotgMtLVA622u87mlqAf4gqXJwuB7I="
+typstDeps = [
+    "fontawesome_0_6_2",
+]
+description = "Create a CV from a JSON file"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Its-Just-Nans/porygon"
+
 [porygon."0.1.0"]
 url = "https://packages.typst.org/preview/porygon-0.1.0.tar.gz"
 hash = "sha256-10XdfmEyu2Qh5CeA+ihO6oPo7yIPe3awTv8G6RnUog0="
@@ -35770,6 +36617,16 @@ license = [
 ]
 homepage = "https://github.com/pacaunt/typst-presentate"
 
+[presio."0.2.3"]
+url = "https://packages.typst.org/preview/presio-0.2.3.tar.gz"
+hash = "sha256-2x0lSH6ELcVhLgRRpEl9Z/et/QvGe4mOa9ZVPODRgXk="
+typstDeps = []
+description = "Attach speaker notes and embedded media to PDF slides for presio.xyz"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/benedict-armstrong/presio-typst-package"
+
 [presio."0.2.2"]
 url = "https://packages.typst.org/preview/presio-0.2.2.tar.gz"
 hash = "sha256-LE6SNXHXf1wtVPyeIu0N2o55716KdkQjH77aTNYndr4="
@@ -36405,6 +37262,15 @@ license = [
 ]
 homepage = "https://github.com/peng1999/typst-pyrunner"
 
+[pythagorean-spiral."0.1.0"]
+url = "https://packages.typst.org/preview/pythagorean-spiral-0.1.0.tar.gz"
+hash = "sha256-JHXWGKpSb55k3sUINy4PQTV+GDd3fmIysCQJ6ayXDyk="
+typstDeps = []
+description = "Draw the Spiral of Theodorus (the Pythagorean snail): N right triangles with an exact a·√n labelling system — starting-leg length a, every hypotenuse labelled with its exact value (values, formulas √n, or a custom function), labels rotated parallel to their rays, optional new-leg labels pushed outside, gradients, direction, modes, right-angle marks and more. No dependencies"
+license = [
+    "MIT",
+]
+
 [qcm."0.1.0"]
 url = "https://packages.typst.org/preview/qcm-0.1.0.tar.gz"
 hash = "sha256-shMmfVqt45WiVjiXyPmZTxuOrD2XyVODjV4VQcbYwWs="
@@ -37750,6 +38616,18 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[ribbony."0.1.1"]
+url = "https://packages.typst.org/preview/ribbony-0.1.1.tar.gz"
+hash = "sha256-hCR4/kukvvd9Cyfsd3Z7Oa23j3WxH8Ug1YiCbuNaZis="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "Create Sankey and Chord (ribbon-like) diagrams"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/solstice23/typst-ribbony"
+
 [ribbony."0.1.0"]
 url = "https://packages.typst.org/preview/ribbony-0.1.0.tar.gz"
 hash = "sha256-5igzc/BcfOTMeO7kHaGLgv3x6lyo4rGgufjNU+mOFzk="
@@ -38329,6 +39207,19 @@ license = [
 ]
 homepage = "https://gitlab.com/ashplasek/salsa-dip"
 
+[sang-math."1.0.5"]
+url = "https://packages.typst.org/preview/sang-math-1.0.5.tar.gz"
+hash = "sha256-qQi8vFaYxg8uGmXhY/m4KcRlcuL7ylpHU7tHGE7uZwQ="
+typstDeps = [
+    "cetz_0_5_2",
+    "touying_0_7_4",
+]
+description = "Bộ macro đề thi THPT chuẩn BGD 2025 (Toán, Lý, Hóa), sách chuyên đề, BBT và hình học CeTZ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sangnhc87/conictypst"
+
 [sang-math."1.0.4"]
 url = "https://packages.typst.org/preview/sang-math-1.0.4.tar.gz"
 hash = "sha256-uEVpZYwySkjLAfVFX9/KDD2yKwiwEnpEC7DUx5Bi0HY="
@@ -38390,6 +39281,16 @@ license = [
     "MIT",
 ]
 
+[sanity."0.2.0"]
+url = "https://packages.typst.org/preview/sanity-0.2.0.tar.gz"
+hash = "sha256-nrNGaUplHrPD7FuqwsAJWg26jJ3sCXgcgrYq4G2IPOg="
+typstDeps = []
+description = "Find unreferenced figures, uncited sources and lost labels"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/techgustavo/sanity"
+
 [sanity."0.1.0"]
 url = "https://packages.typst.org/preview/sanity-0.1.0.tar.gz"
 hash = "sha256-DZN7nuBbDkOV3CGuqN/7CVmMU/obTIroaEMcFGI+77Q="
@@ -38843,6 +39744,20 @@ license = [
 ]
 homepage = "https://github.com/Eryc123Y/scholia"
 
+[sci-brain-slides."0.1.0"]
+url = "https://packages.typst.org/preview/sci-brain-slides-0.1.0.tar.gz"
+hash = "sha256-Z8tjxomNcc8ZuZ99iuUkbgVnCxdvj1ZfBpyGLUW/Mpg="
+typstDeps = [
+    "cetz_0_5_2",
+    "pinit_0_2_2",
+    "touying_0_7_4",
+]
+description = "Scientific talks with coordinated themes and layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/sci-brain-slides"
+
 [scienceicons."0.1.0"]
 url = "https://packages.typst.org/preview/scienceicons-0.1.0.tar.gz"
 hash = "sha256-xbqURYis+fBX0Wozcv8Ld0CAZv0zH05pYqylJhSmYjQ="
@@ -38897,6 +39812,16 @@ license = [
 ]
 homepage = "https://github.com/justinbornais/typst-sheet-music"
 
+[scoryst."0.2.0"]
+url = "https://packages.typst.org/preview/scoryst-0.2.0.tar.gz"
+hash = "sha256-EJAY5mtBjHka5gVvQ44GrzOaBTzO76/2KeQswuhJl20="
+typstDeps = []
+description = "🎼 Music engraving: render ABC, MusicXML, MEI, Humdrum, Volpiano, EsAC, PAE, and CMME notations"
+license = [
+    "LGPL-3.0-only",
+]
+homepage = "https://github.com/bernsteining/scoryst"
+
 [scoryst."0.1.3"]
 url = "https://packages.typst.org/preview/scoryst-0.1.3.tar.gz"
 hash = "sha256-I0Yb/7mCYfRhGKPrSmIsELljuxvMHqeLw0gO8/dGpjw="
@@ -38947,6 +39872,16 @@ license = [
 ]
 homepage = "https://github.com/fergousA/scrawl"
 
+[screen-scripted."0.1.0"]
+url = "https://packages.typst.org/preview/screen-scripted-0.1.0.tar.gz"
+hash = "sha256-3JyphEVp4Lmgm/peLoY/wsB1RuYqSoTgTfbckg2Q2OY="
+typstDeps = []
+description = "Write screenplays with automatic dialogue continuation"
+license = [
+    "MIT-0",
+]
+homepage = "https://www.github.com/carlxw/screenplay-scripted"
+
 [scribbling-hm."0.1.10"]
 url = "https://packages.typst.org/preview/scribbling-hm-0.1.10.tar.gz"
 hash = "sha256-6LqRFWQfec0/WpxCAeYICi+aGB+6ljQT6lvxrYfoWZs="
@@ -39543,6 +40478,17 @@ license = [
 ]
 homepage = "https://github.com/Uhrendoktor/sertyp"
 
+[shadowed."0.4.0"]
+url = "https://packages.typst.org/preview/shadowed-0.4.0.tar.gz"
+hash = "sha256-p5BTT5g/lNerd3Kv8ahw4HI2GrLU09zB2T7RLHPB/44="
+typstDeps = []
+description = "Box shadows for Typst"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/T1mVo/shadowed"
+
 [shadowed."0.3.0"]
 url = "https://packages.typst.org/preview/shadowed-0.3.0.tar.gz"
 hash = "sha256-sVATimHBtGE5u6kHEgUsjjfgLMwcXVZOiaWbfHtCTAo="
@@ -40374,6 +41320,19 @@ license = [
 ]
 homepage = "https://github.com/mahgoh/typst-siddhi-syntax"
 
+[siefken-syllabus."1.0.0"]
+url = "https://packages.typst.org/preview/siefken-syllabus-1.0.0.tar.gz"
+hash = "sha256-SLxR0q5z8SGuwxL42oo0s1XBufBD1S2lu2KwXwX/5bg="
+typstDeps = [
+    "elembic_1_1_1",
+]
+description = "Template for a syllabus originally designed for the University of Toronto"
+license = [
+    "MIT",
+    "Apache-2.0",
+]
+homepage = "https://github.com/siefkenj/typst-siefken-syllabus"
+
 [siefken-syllabus."0.1.0"]
 url = "https://packages.typst.org/preview/siefken-syllabus-0.1.0.tar.gz"
 hash = "sha256-ryRf+u8wCUBfDdvEaGQIczBJgzAKlZFGvNEPbqYkFcg="
@@ -41319,6 +42278,35 @@ license = [
 ]
 homepage = "https://github.com/Lukinhasram/slr8"
 
+[slydekit."0.4.1"]
+url = "https://packages.typst.org/preview/slydekit-0.4.1.tar.gz"
+hash = "sha256-QczSyLrZqfk1/bfBzOU5vzdmc6FgnpntDj3MBiluX8s="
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
+[slydekit."0.4.0"]
+url = "https://packages.typst.org/preview/slydekit-0.4.0.tar.gz"
+hash = "sha256-KPqeOfgQLKDkqgIAiA8Fj0v0x06QMsUCaRx5fhiqB2E="
+typstDeps = [
+    "cetz_0_5_2",
+    "fletcher_0_5_8",
+    "showybox_2_0_4",
+]
+description = "A package to easily create presentation slides"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/maucejo/slydekit"
+
 [slydekit."0.3.0"]
 url = "https://packages.typst.org/preview/slydekit-0.3.0.tar.gz"
 hash = "sha256-jfr/wkT4G2AxYepBvx8s+kprIxs4jswhPhkVeR0v7ME="
@@ -41525,6 +42513,17 @@ license = [
 ]
 homepage = "https://github.com/Bi0T1N/typst-socialhub-fa"
 
+[socialyst."0.1.0"]
+url = "https://packages.typst.org/preview/socialyst-0.1.0.tar.gz"
+hash = "sha256-5TbJoPQynp4j2sgb/Q6uV93399OTxqpmiGjrVIm8Pxw="
+typstDeps = [
+    "fontawesome_0_6_2",
+]
+description = "Social-network post boxes (Twitter/X, Facebook, Instagram, Snapchat, Mastodon"
+license = [
+    "MIT",
+]
+
 [solo-lu-df."2.1.0"]
 url = "https://packages.typst.org/preview/solo-lu-df-2.1.0.tar.gz"
 hash = "sha256-SmeesvtvZNfskiJ4WYmH+A5Y5GiPuWKAhkJa+QRJydM="
@@ -41941,6 +42940,16 @@ license = [
 ]
 homepage = "https://github.com/lublak/typst-spreet-package"
 
+[sprig."0.1.0"]
+url = "https://packages.typst.org/preview/sprig-0.1.0.tar.gz"
+hash = "sha256-yZ4+je1yET26cvnGIhFekgOBXyUopgsG+Cb4gjiO0H8="
+typstDeps = []
+description = "Draw mind maps with a polygonal hub, one side per branch"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/sprig"
+
 [springer-spaniel."0.1.0"]
 url = "https://packages.typst.org/preview/springer-spaniel-0.1.0.tar.gz"
 hash = "sha256-/UDMhefJPvw6VZXh7igYSLNaWU+H7VIOF7CAVxwMYu4="
@@ -41990,6 +42999,21 @@ license = [
 ]
 homepage = "https://github.com/TimeTravelPenguin/spryst"
 
+[ssrn-scribe."0.10.1"]
+url = "https://packages.typst.org/preview/ssrn-scribe-0.10.1.tar.gz"
+hash = "sha256-kTvrnpj6mX0D+HYOOV9Fjg8uMj8rLdoLh+Q0VwXWG+s="
+typstDeps = [
+    "cetz_0_5_2",
+    "great-theorems_0_1_2",
+    "rich-counters_0_2_2",
+    "tablem_0_3_0",
+    "tablex_0_0_9",
+]
+description = "A clean, modern academic working-paper template for SSRN and general research drafts"
+license = [
+    "MIT",
+]
+
 [ssrn-scribe."0.10.0"]
 url = "https://packages.typst.org/preview/ssrn-scribe-0.10.0.tar.gz"
 hash = "sha256-8Sepz36R/amoAaztaKssaWmGziLQSE4JkG/BIyJNjxI="
@@ -42135,6 +43159,29 @@ license = [
 ]
 homepage = "https://github.com/13Stokes31/ruffini"
 
+[starchy-junia."0.2.1"]
+url = "https://packages.typst.org/preview/starchy-junia-0.2.1.tar.gz"
+hash = "sha256-sO5CLuoDnf4UzupiH+zm4ksTcaSfiSFlTMyxnCOKJ6o="
+typstDeps = [
+    "cetz_0_5_2",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "drafting_0_2_2",
+    "echarm_0_4_0",
+    "fletcher_0_5_8",
+    "glossarium_0_5_10",
+    "hydra_0_6_3",
+    "lilaq_0_6_0",
+    "tidy_0_4_3",
+    "timeliney_0_4_0",
+    "zap_0_6_0",
+]
+description = "Report template based on JUNIA engineering school's writing charter — three models (base, light, expert), bilingual FR/EN, auto-numbered figures and equations"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/MathYeiv/starchy-junia"
+
 [starchy-junia."0.2.0"]
 url = "https://packages.typst.org/preview/starchy-junia-0.2.0.tar.gz"
 hash = "sha256-oZnMx0NzEMRmNCogZZHS1AWEWnKjkgmwQ7mvqVAa9ng="
@@ -43459,6 +44506,18 @@ license = [
 ]
 homepage = "https://github.com/Robotechnic/synapse"
 
+[synkit."0.1.0"]
+url = "https://packages.typst.org/preview/synkit-0.1.0.tar.gz"
+hash = "sha256-8wOslIT+Y9KEQ7TbMYwdbIQ+HFkqcaiVt7e/F+xmSdQ="
+typstDeps = [
+    "cetz_0_5_2",
+]
+description = "A toolkit to create syntactic representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/synkit"
+
 [synkit."0.0.41"]
 url = "https://packages.typst.org/preview/synkit-0.0.41.tar.gz"
 hash = "sha256-BJTzQ5JSgD7bjtfTuoDPttvSLQNZ12+gqL8Jw9b/VCM="
@@ -43785,6 +44844,18 @@ license = [
 ]
 homepage = "https://github.com/joelvonrotz/tableau-icons"
 
+[tableframe."0.1.0"]
+url = "https://packages.typst.org/preview/tableframe-0.1.0.tar.gz"
+hash = "sha256-yle+bd/X/PRMyztyOUhqcPKf1gsZVJL70//85DhazRg="
+typstDeps = [
+    "typsy_0_2_5",
+]
+description = "A dataframe(/spreadsheet/Excel) library"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/patrick-kidger/tableframe"
+
 [tablem."0.3.0"]
 url = "https://packages.typst.org/preview/tablem-0.3.0.tar.gz"
 hash = "sha256-rAer99mHZDzgUqFI31j19JZglsLbAGWxCNG5UvVaiN8="
@@ -44016,6 +45087,16 @@ license = [
     "MIT-0",
 ]
 
+[taskize."0.2.10"]
+url = "https://packages.typst.org/preview/taskize-0.2.10.tar.gz"
+hash = "sha256-sorkQzFfDGiBWKte+jKZ01QXFESVZTK9XcZKGOO4tXs="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
 [taskize."0.2.9"]
 url = "https://packages.typst.org/preview/taskize-0.2.9.tar.gz"
 hash = "sha256-iBwYxBsiiOG8rPKUco6aJTbLI9yNvKgGaeyAAbTSnCA="
@@ -49382,6 +50463,16 @@ license = [
 ]
 homepage = "https://github.com/rice8y/typixel"
 
+[typograph."0.3.0"]
+url = "https://packages.typst.org/preview/typograph-0.3.0.tar.gz"
+hash = "sha256-iXbojzeqb77a2fWBXIIXK5vZk8aGKwk1Z7Z1NLvo8Js="
+typstDeps = []
+description = "Draw unopinionated diagrams: nodes, edges, curves, ports"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/BenCichos/typograph"
+
 [typograph."0.2.1"]
 url = "https://packages.typst.org/preview/typograph-0.2.1.tar.gz"
 hash = "sha256-uCFF36F8hOBciTs4Sns+RTLywBPibulHP7vmCEVDxeU="
@@ -49925,6 +51016,26 @@ license = [
 ]
 homepage = "https://github.com/jrossi/typst-wasm-sqlite"
 
+[typstage."0.1.1"]
+url = "https://packages.typst.org/preview/typstage-0.1.1.tar.gz"
+hash = "sha256-kItvd+SMvk7S77FqYE0hKlwmGWozdZ7+fxnHXjzMZ6s="
+typstDeps = []
+description = "Animated HTML talks and a PDF handout from one source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/typstage"
+
+[typstage."0.1.0"]
+url = "https://packages.typst.org/preview/typstage-0.1.0.tar.gz"
+hash = "sha256-+M2KzHE70B2OVE3srMZK9PZzk0FQrnrPDSa69x4TQSo="
+typstDeps = []
+description = "Animated HTML talks and a PDF handout from one source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Loewe1000/typstage"
+
 [typsy."0.2.5"]
 url = "https://packages.typst.org/preview/typsy-0.2.5.tar.gz"
 hash = "sha256-tFglzByBAmS1HmQ56Nfy/Pw7kU37XCpw8zcMQoAAICU="
@@ -52178,6 +53289,16 @@ license = [
 ]
 homepage = "https://github.com/juristack/typst-vanilla"
 
+[vanilla-aruco."0.1.0"]
+url = "https://packages.typst.org/preview/vanilla-aruco-0.1.0.tar.gz"
+hash = "sha256-1UWb+vZTqyKUq/ZcNNr0qgBjHFgFdpGI1Pd/RurnCUM="
+typstDeps = []
+description = "Generate compact vector ArUco markers"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Enter-tainer/vanilla-aruco"
+
 [vantage-cv."1.0.0"]
 url = "https://packages.typst.org/preview/vantage-cv-1.0.0.tar.gz"
 hash = "sha256-ggyQgxkGUuRJKibB5cIz+8cJGME/ELRwPL1AUnxSTbg="
@@ -52418,6 +53539,16 @@ license = [
 ]
 homepage = "https://github.com/jassielof/typst-templates"
 
+[verseatile."0.2.2"]
+url = "https://packages.typst.org/preview/verseatile-0.2.2.tar.gz"
+hash = "sha256-F+/ivIsY4Ox1zNCf3PLXJiAJfARcrJTHVe2ua3IgoJs="
+typstDeps = []
+description = "Easily set poetry"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/switchlex/verseatile"
+
 [verseatile."0.2.1"]
 url = "https://packages.typst.org/preview/verseatile-0.2.1.tar.gz"
 hash = "sha256-XOCfhjbCBla1CAqZNRg2YdsekjKeH1TsQssga/749zM="
@@ -52634,6 +53765,20 @@ license = [
     "MIT",
 ]
 
+[visual-cetz."0.1.0"]
+url = "https://packages.typst.org/preview/visual-cetz-0.1.0.tar.gz"
+hash = "sha256-dvOp4XomFkZzpOcDZK3gFd72OKUNbwmE/F0nm+gztug="
+typstDeps = [
+    "cetz_0_5_2",
+    "cetz-plot_0_1_4",
+    "cetz-venn_0_2_0",
+]
+description = "Show a CeTZ snippet and its output side by side, from one source"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/fergousA/visual-cetz"
+
 [vitis."0.1.0"]
 url = "https://packages.typst.org/preview/vitis-0.1.0.tar.gz"
 hash = "sha256-44WkcIdGcxy/EsrknhCxwN2Q0sX9vjAqbqCCw9WuB70="
@@ -52668,6 +53813,16 @@ license = [
 ]
 homepage = "https://github.com/loicfontaine/vivid-cv"
 
+[vlna."0.4.0"]
+url = "https://packages.typst.org/preview/vlna-0.4.0.tar.gz"
+hash = "sha256-B4OtrgZgqiLTkPyM1ebO0Ccfg7ix82nn0gprAMY3O4k="
+typstDeps = []
+description = "Czech non-breaking spaces (vlna): short words, titles before/after a name and common abbreviations — with jump-to-source preserved"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/iamanro/typst-vlna"
+
 [vlna."0.3.0"]
 url = "https://packages.typst.org/preview/vlna-0.3.0.tar.gz"
 hash = "sha256-462QhTTCIgkDTHPVPc536Q4mbN0FL13ayWMjsE/tedc="
@@ -52842,6 +53997,15 @@ license = [
 ]
 homepage = "https://github.com/Lieunoir/typst-voronay"
 
+[vote-card."0.1.0"]
+url = "https://packages.typst.org/preview/vote-card-0.1.0.tar.gz"
+hash = "sha256-m7mUYDvY9cA52/FolxPT6NfO/LwUMMWb+7ZnTOihcgw="
+typstDeps = []
+description = "Un composant pour afficher des résultats de vote avec des barres de progression"
+license = [
+    "MIT",
+]
+
 [vtzone."0.1.0"]
 url = "https://packages.typst.org/preview/vtzone-0.1.0.tar.gz"
 hash = "sha256-PCHWZg/F7ccsnNVy6bqnTYfG0K1dy9yCm7C3fohPdOM="
