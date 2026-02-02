From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: Update typst packages from typst universe 02/02/2026
Date: Mon, 02 Feb 2026 16:02:56 +0000
Message-ID: <486311.patch.6cde4cf56b97@nixpkgs.nixlore.dev>
In-Reply-To: <486311@nixpkgs.nixlore.dev>
References: <486311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486311/commits/6cde4cf56b971abfecda1713b68c04a537b84261
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typst/typst-packages-from-universe.toml   | 989 ++++++++++++++++++
 1 file changed, 989 insertions(+)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 579635e87f8f..25f357341f16 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -960,6 +960,15 @@ license = [
 ]
 homepage = "https://github.com/RodAlc24/typst-alterlang"
 
+[ambivalent-amcis."0.1.0"]
+url = "https://packages.typst.org/preview/ambivalent-amcis-0.1.0.tar.gz"
+hash = "sha256-jVxi7UlJLY87Pj/5z9Pj27zNytIsK3Jo84Svukky3j8="
+typstDeps = []
+description = "A template for the 2026 Americas Conference for Information Systems (AMCIS 2026"
+license = [
+    "MIT",
+]
+
 [amlos."0.2.1"]
 url = "https://packages.typst.org/preview/amlos-0.2.1.tar.gz"
 hash = "sha256-dKIik7BOkCBjAphoTnO+cz/+HBLaaLu8mPrs/41AoS0="
@@ -1957,6 +1966,18 @@ license = [
 ]
 homepage = "https://github.com/avonmoll/bamdone-rebuttal"
 
+[bananote."0.1.2"]
+url = "https://packages.typst.org/preview/bananote-0.1.2.tar.gz"
+hash = "sha256-YKVBs9m2GCEFaVg2wRCauspIlDQjf4h9ieptAS8BKCU="
+typstDeps = [
+    "pergamon_0_7_1",
+]
+description = "Nice template for research notes with splashes of yellow"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/coli-saar/bananote"
+
 [bananote."0.1.1"]
 url = "https://packages.typst.org/preview/bananote-0.1.1.tar.gz"
 hash = "sha256-CPSpHjKFiZQ2COV/AVrwpuFU7ZXGemgHDwYdX3ZI1PU="
@@ -2410,6 +2431,18 @@ license = [
 ]
 homepage = "https://github.com/stuxf/basic-typst-resume-template"
 
+[beam."0.1.1"]
+url = "https://packages.typst.org/preview/beam-0.1.1.tar.gz"
+hash = "sha256-JV6g1d684oTewhc0UfbQxHZvvPxUNLkBm0tB7PapoPM="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A package to draw optical experiment setups with CeTZ"
+license = [
+    "LGPL-3.0-or-later",
+]
+homepage = "https://github.com/bendix4620/beam"
+
 [beam."0.1.0"]
 url = "https://packages.typst.org/preview/beam-0.1.0.tar.gz"
 hash = "sha256-ny6DDQNq444lIxhiU2J0G2oC7aZ3BC18wUgRXSpjxo8="
@@ -2432,6 +2465,16 @@ license = [
 ]
 homepage = "https://github.com/Tikitikitikidesuka/typst-upm-report"
 
+[beautiframe."0.1.0"]
+url = "https://packages.typst.org/preview/beautiframe-0.1.0.tar.gz"
+hash = "sha256-iPDcvqgkb8SyAUjGqbgAzNVeT/WIVH2poMH2JbZhXMY="
+typstDeps = []
+description = "Beautiful theorem-like environments for Typst with 7 distinctive styles"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautiframe"
+
 [beautiful-abs."0.1.0"]
 url = "https://packages.typst.org/preview/beautiful-abs-0.1.0.tar.gz"
 hash = "sha256-UEOg8aoRaKZRIJxU+UO8dwnDJQ0jR9rmUwNB9M8t8ak="
@@ -2442,6 +2485,16 @@ license = [
 ]
 homepage = "https://github.com/judgeNotFound/beautiful-abs"
 
+[beautitled."0.1.0"]
+url = "https://packages.typst.org/preview/beautitled-0.1.0.tar.gz"
+hash = "sha256-IeCkQhS6t+9cu3gaUpuJaWnG1PjPp0vq/zvAt3qe+uA="
+typstDeps = []
+description = "Beautiful title styling for Typst documents with 19 distinctive print-friendly themes for chapters, sections, and table of contents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-beautitled"
+
 [bei-report."0.1.2"]
 url = "https://packages.typst.org/preview/bei-report-0.1.2.tar.gz"
 hash = "sha256-RSiylTKCCUKpDOlZu5qGuyO2ChADopYXNn7dU8FY1o8="
@@ -2580,6 +2633,16 @@ license = [
 ]
 homepage = "https://github.com/garethwebber/business-report"
 
+[blind-cvpr."0.7.0"]
+url = "https://packages.typst.org/preview/blind-cvpr-0.7.0.tar.gz"
+hash = "sha256-yfKFWeV6ptz2c8S9KxpfS9GRPwvxoYUfq6kORUDx3KE="
+typstDeps = []
+description = "CVPR-style paper template to publish at the Computer Vision and Pattern\nRecognition (CVPR) conferences"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daskol/typst-templates"
+
 [blind-cvpr."0.5.0"]
 url = "https://packages.typst.org/preview/blind-cvpr-0.5.0.tar.gz"
 hash = "sha256-TQT7Zj0n7OJVfI9btjb/IRzS/1kXzETm6QGM0B5ldwI="
@@ -2992,6 +3055,16 @@ license = [
 ]
 homepage = "https://github.com/bzindovic/typst-packages"
 
+[booticons."0.0.1"]
+url = "https://packages.typst.org/preview/booticons-0.0.1.tar.gz"
+hash = "sha256-xOEHk6dxVzFtTT+72LPfofYv/NhT+XSLvJscrvQuoLM="
+typstDeps = []
+description = "A Typst library for Bootstrap icons"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/DavZim/booticons"
+
 [boxed-sheet."0.1.2"]
 url = "https://packages.typst.org/preview/boxed-sheet-0.1.2.tar.gz"
 hash = "sha256-xeb2CQ+zupfQ/rKYwjDuyczBucBibGaoo6dypoRI7ek="
@@ -3072,6 +3145,18 @@ license = [
 ]
 homepage = "https://github.com/tndrle/briefs"
 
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
@@ -3200,6 +3285,19 @@ license = [
 ]
 homepage = "https://github.com/mintyfrankie/brilliant-CV"
 
+[buaa-unofficial-gradient."0.1.0"]
+url = "https://packages.typst.org/preview/buaa-unofficial-gradient-0.1.0.tar.gz"
+hash = "sha256-r1vqEn0wIA42BH6/BZ2Yc5YajTb8UjxHel3lChWBW8A="
+typstDeps = [
+    "numbly_0_1_0",
+    "touying_0_6_1",
+]
+description = "A Typst template for BUAA slides based on Touying"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Lyrics2196/BUAA-Slide"
+
 [bubble."0.2.2"]
 url = "https://packages.typst.org/preview/bubble-0.2.2.tar.gz"
 hash = "sha256-XbhNC2LTKnWwtV4wvlAMcVlqcnnwDWxTawI1Wr9vsTQ="
@@ -4203,6 +4301,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/typst-chem-par"
 
+[chemformula."0.1.2"]
+url = "https://packages.typst.org/preview/chemformula-0.1.2.tar.gz"
+hash = "sha256-ThOic6g0s6qEf0VGIvF6cG+9iMVTyMBFlKkq0qdZvCY="
+typstDeps = []
+description = "Extensible chemical formula formatter"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pacaunt/chemformula"
+
 [chemformula."0.1.1"]
 url = "https://packages.typst.org/preview/chemformula-0.1.1.tar.gz"
 hash = "sha256-ARcBJtZEkawmU0DsIN/qjmZXYkH3C6N9NvUKTkExTo4="
@@ -4695,6 +4803,16 @@ license = [
 ]
 homepage = "https://github.com/alexanderkoller/typst-citegeist"
 
+[citrus."0.1.0"]
+url = "https://packages.typst.org/preview/citrus-0.1.0.tar.gz"
+hash = "sha256-WiLc7QsfM+Y+aU6L1OZtZpyiB6wSgoAMhCETxr1Lu14="
+typstDeps = []
+description = "Fresh citations for Typst — format bibliographies with standard CSL styles, plus CSL-M support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/citeproc-typst"
+
 [cjk-spacer."0.2.0"]
 url = "https://packages.typst.org/preview/cjk-spacer-0.2.0.tar.gz"
 hash = "sha256-6vZi4AOIBDBg/MtB4zlD8RtqMLR4HjEk4iicXPRhFtU="
@@ -4870,6 +4988,16 @@ license = [
 ]
 homepage = "https://github.com/Tinggaard/classic-aau-report"
 
+[classic-jmlr."0.7.0"]
+url = "https://packages.typst.org/preview/classic-jmlr-0.7.0.tar.gz"
+hash = "sha256-V1LLHYWOcQ7yRuAmxeIGWoBJObJLAwk4qmUKRfStYj0="
+typstDeps = []
+description = "Paper template for submission to Journal of Machine Learning Research (JMLR"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daskol/typst-templates"
+
 [classic-jmlr."0.4.0"]
 url = "https://packages.typst.org/preview/classic-jmlr-0.4.0.tar.gz"
 hash = "sha256-ataZOhYJA0GGAzZkY4jtLt0y0X5LoziBLPMLz9UodMM="
@@ -5004,6 +5132,16 @@ license = [
 ]
 homepage = "https://github.com/matisiekpl/agh-typst"
 
+[clean-ats-cv."0.1.0"]
+url = "https://packages.typst.org/preview/clean-ats-cv-0.1.0.tar.gz"
+hash = "sha256-jVcH0Qr1sPNGzhmbnkfbmBzHXGQ9XTrshoyAGtalx6Q="
+typstDeps = []
+description = "Clean, ATS-friendly CV layout with customizable colors and social icons"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/NicolaiSchmid/clean-ats-cv"
+
 [clean-cnam-template."1.5.0"]
 url = "https://packages.typst.org/preview/clean-cnam-template-1.5.0.tar.gz"
 hash = "sha256-fpReR0Q6bgtLtbGec8Tq6YNeoJH83kkS49BLT6oKV2U="
@@ -5487,6 +5625,20 @@ license = [
 ]
 homepage = "https://github.com/sebaseb98/clean-math-thesis"
 
+[clean-othaw."0.3.4"]
+url = "https://packages.typst.org/preview/clean-othaw-0.3.4.tar.gz"
+hash = "sha256-NJU8fIQovZDPNajUPygO5WDA35/jD0xQs+QuIVQhX14="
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
 [clean-othaw."0.3.3"]
 url = "https://packages.typst.org/preview/clean-othaw-0.3.3.tar.gz"
 hash = "sha256-jMXlZ+EAURo5bKFzxQMRRjoNoWSpH6dTxZLaOKhj9jQ="
@@ -6359,6 +6511,15 @@ license = [
 ]
 homepage = "https://github.com/sitandr/conchord"
 
+[conforming-uio-master."0.1.0"]
+url = "https://packages.typst.org/preview/conforming-uio-master-0.1.0.tar.gz"
+hash = "sha256-7cE3JxQYCxEo30Z1XUzoTNTGhaIP+HP4jzfVhwsiphU="
+typstDeps = []
+description = "Unofficcial Master's thesis at the University of Oslo"
+license = [
+    "MIT-0",
+]
+
 [confy."0.1.0"]
 url = "https://packages.typst.org/preview/confy-0.1.0.tar.gz"
 hash = "sha256-YXaqkbSERTy8MXGWNSMFHloL5k1zdgz+5Kuss3vmJNY="
@@ -6675,6 +6836,30 @@ license = [
 ]
 homepage = "https://github.com/hpdell/ctyp"
 
+[ctz-euclide."0.1.5"]
+url = "https://packages.typst.org/preview/ctz-euclide-0.1.5.tar.gz"
+hash = "sha256-6u7S0x0Y+EU/1lrj5m0YyFb8VkaxEUw6Lp3jutpZBSc="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Euclidean geometry for Typst - A port of the LaTeX tkz-euclide package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-ctz-euclide"
+
+[ctz-euclide."0.1.0"]
+url = "https://packages.typst.org/preview/ctz-euclide-0.1.0.tar.gz"
+hash = "sha256-BvLslkzHYUwawLWOWhrwnc01A2+LFztzxiv3vjHqVus="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Euclidean geometry for Typst - A port of the LaTeX tkz-euclide package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-ctz-euclide"
+
 [cumcm-muban."0.4.0"]
 url = "https://packages.typst.org/preview/cumcm-muban-0.4.0.tar.gz"
 hash = "sha256-+fYW/GtAfmYMg7cO9I7qrTEVqWcOu+EFl5I4w2IOvSI="
@@ -8396,6 +8581,18 @@ license = [
     "MIT",
 ]
 
+[eggs."0.4.1"]
+url = "https://packages.typst.org/preview/eggs-0.4.1.tar.gz"
+hash = "sha256-Q1SJ6d3rotXkPSYeR2IIncY/xHDssxTlIU6Tw6S3GUc="
+typstDeps = [
+    "tidy_0_4_3",
+]
+description = "Linguistic examples with minimalist syntax"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/retroflexivity/typst-eggs"
+
 [eggs."0.4.0"]
 url = "https://packages.typst.org/preview/eggs-0.4.0.tar.gz"
 hash = "sha256-10xJndDSuGguXs45dvb4oqXBYwGi2E5ZKRnQZI7MDLA="
@@ -8466,6 +8663,21 @@ license = [
 ]
 homepage = "https://github.com/G0STG0D/typst-packages"
 
+[elegant-culsc-record."0.11.0"]
+url = "https://packages.typst.org/preview/elegant-culsc-record-0.11.0.tar.gz"
+hash = "sha256-UVpD5wIMeVLkHIOWLgVAiFSQ86en+Zd69UGmEcOz3XM="
+typstDeps = [
+    "cjk-spacer_0_2_0",
+    "cuti_0_4_0",
+    "pointless-size_0_1_2",
+    "tablem_0_3_0",
+]
+description = "全国大学生生命科学竞赛（科学探究类）实验记录 Typst 模板--A Template for Experiment Records of the China Undergraduate Life Sciences Contest (Scientific Exploration"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/SchrodingerBlume/typst-culsc-record"
+
 [elegant-paper."0.1.0"]
 url = "https://packages.typst.org/preview/elegant-paper-0.1.0.tar.gz"
 hash = "sha256-wZrzTcTsXAB4imihHMcViaUUT6KGa8PBJAe00Hg28l8="
@@ -9092,6 +9304,18 @@ license = [
     "Unlicense",
 ]
 
+[exercise-bank."0.3.0"]
+url = "https://packages.typst.org/preview/exercise-bank-0.3.0.tar.gz"
+hash = "sha256-OGVqtfbGPHHU/mmQV7Wd/3P8Ox5enOgpXfoy6Xj/k90="
+typstDeps = [
+    "g-exam_0_4_4",
+]
+description = "Exercise management with solutions, metadata, filtering, and exercise banks for educational documents"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/nathan-ed/typst-package-exercise-bank"
+
 [exercise-bank."0.2.0"]
 url = "https://packages.typst.org/preview/exercise-bank-0.2.0.tar.gz"
 hash = "sha256-zqy1AeIVMZAKjT8m858MRk+V4+63zE8ypMmbBeHsjxM="
@@ -9682,6 +9906,18 @@ license = [
 ]
 homepage = "https://github.com/itpyi/typst-plot"
 
+[fine-lncs."0.4.0"]
+url = "https://packages.typst.org/preview/fine-lncs-0.4.0.tar.gz"
+hash = "sha256-5MLCrwPQTIbHrqXURRf8VZyenO9kJIYvtjAvMmw7AHc="
+typstDeps = [
+    "lemmify_0_1_8",
+]
+description = "An Springer's Lecture Notes in Computer Science (LNCS) styled template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/Jozott00/typst-fine-lncs"
+
 [fine-lncs."0.3.0"]
 url = "https://packages.typst.org/preview/fine-lncs-0.3.0.tar.gz"
 hash = "sha256-NCbv7zaGp/2ECEG41d9x1WbyGTplRSX4OttVtpEksx8="
@@ -9835,6 +10071,19 @@ license = [
     "MIT",
 ]
 
+[fitchcraft."1.0.0"]
+url = "https://packages.typst.org/preview/fitchcraft-1.0.0.tar.gz"
+hash = "sha256-ZzMLGrRj4FVc6J7Vl/OXutFghurj73IwxoNBMAjpmzg="
+typstDeps = [
+    "fitch_1_0_0",
+    "swank-tex_0_1_0",
+]
+description = "Fitch-style proof diagrams"
+license = [
+    "GPL-3.0-only",
+]
+homepage = "https://github.com/ykrem/fitch"
+
 [flagada."1.0.1"]
 url = "https://packages.typst.org/preview/flagada-1.0.1.tar.gz"
 hash = "sha256-B9yP1QmuOLMYa8KM3bzNya4evE3XN7xIlWAJqUazyh4="
@@ -10730,6 +10979,16 @@ license = [
 ]
 homepage = "https://codeberg.org/T0mstone/typst-fruitify"
 
+[fsb-thesis-unofficial."0.1.0"]
+url = "https://packages.typst.org/preview/fsb-thesis-unofficial-0.1.0.tar.gz"
+hash = "sha256-+0CueONkYg9g8sdK50JympjX7B23NpgUDu4/KBlpPfg="
+typstDeps = []
+description = "An Unofficial thesis template for FSB (FPT School of Business and Technology) students"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/HSGamer/fsb-thesis-template"
+
 [funarray."0.4.0"]
 url = "https://packages.typst.org/preview/funarray-0.4.0.tar.gz"
 hash = "sha256-PSl/2p8rEH7KxYuzs/gnUcUfWTQUHj9wODNwv8xmwlk="
@@ -10976,6 +11235,16 @@ license = [
 ]
 homepage = "https://github.com/gakusyun/gakusyun-doc"
 
+[gallus-hsg."1.0.1"]
+url = "https://packages.typst.org/preview/gallus-hsg-1.0.1.tar.gz"
+hash = "sha256-9BtFdepNeJ8mQJSgKhb+vH5IK8Lde8LyHDUCR0uQR+U="
+typstDeps = []
+description = "Thesis at the University of St. Gallen (HSG"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/joshuabeny1999/unisg-thesis-template-typst"
+
 [gallus-hsg."1.0.0"]
 url = "https://packages.typst.org/preview/gallus-hsg-1.0.0.tar.gz"
 hash = "sha256-A747wV1XUbuIclmAC39vvZ2pBXlVR2R7evhuajKNV4I="
@@ -11070,6 +11339,18 @@ license = [
 ]
 homepage = "https://gitlab.com/john_t/typst-gantty"
 
+[gb7714-bilingual."0.2.1"]
+url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.1.tar.gz"
+hash = "sha256-D8MThGeRid4KaFnoQgNarGMeZYhDLKi/U2i+p32k8LE="
+typstDeps = [
+    "citegeist_0_2_1",
+]
+description = "GB/T 7714-2015/2025 bilingual bibliography for Typst with automatic Chinese/English term switching"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/gb7714-bilingual"
+
 [gb7714-bilingual."0.2.0"]
 url = "https://packages.typst.org/preview/gb7714-bilingual-0.2.0.tar.gz"
 hash = "sha256-J/DvQzbIWSgw/6om0n3/VS1qGreGRynFUfCMDj5mOfA="
@@ -11135,6 +11416,16 @@ license = [
 ]
 homepage = "https://codeberg.org/drloiseau/genealogy"
 
+[genotypst."0.2.0"]
+url = "https://packages.typst.org/preview/genotypst-0.2.0.tar.gz"
+hash = "sha256-zUjV+blvFr/ve0LRQy2ANFGaHkwSHwh2sbk+vkJD16c="
+typstDeps = []
+description = "genotypst: A package for bioinformatics data analysis and visualization"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/apcamargo/genotypst"
+
 [genotypst."0.1.0"]
 url = "https://packages.typst.org/preview/genotypst-0.1.0.tar.gz"
 hash = "sha256-O5f4jepkN7aPRjAxjC//EEbnQ+354iwzw79L9OC8mgk="
@@ -11145,6 +11436,18 @@ license = [
 ]
 homepage = "https://github.com/apcamargo/genotypst"
 
+[gentle-clues."1.3.0"]
+url = "https://packages.typst.org/preview/gentle-clues-1.3.0.tar.gz"
+hash = "sha256-h4eD9d/DSPWeOa1z8tPY3jSma9x9crVtjBGhfZ36N/E="
+typstDeps = [
+    "linguify_0_5_0",
+]
+description = "A package to simply create and add some admonitions to your documents"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/jomaway/typst-gentle-clues"
+
 [gentle-clues."1.2.0"]
 url = "https://packages.typst.org/preview/gentle-clues-1.2.0.tar.gz"
 hash = "sha256-oQ/HcKJRijQPM450fNF7vF5WAQCu3bWLmy6bkmrnHfg="
@@ -13452,6 +13755,19 @@ license = [
 ]
 homepage = "https://github.com/pklaschka/typst-hidden-bib"
 
+[hitec."0.1.0"]
+url = "https://packages.typst.org/preview/hitec-0.1.0.tar.gz"
+hash = "sha256-xWOBAJcM7x7L0EqzErF/kY0Z59qPPrqe9aHx4mFFNEw="
+typstDeps = [
+    "itemize_0_2_0",
+    "marginalia_0_3_1",
+]
+description = "A template designed for documentation in high-technology companies. Also a Typst adaptation of the LaTeX `hitec` package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ShabbyGayBar/hitec"
+
 [htl3r-da."2.0.0"]
 url = "https://packages.typst.org/preview/htl3r-da-2.0.0.tar.gz"
 hash = "sha256-QyKMVig4bHpd7zwFvofOKZWutQcuO4dKuKxcBcVLdBc="
@@ -14040,6 +14356,16 @@ license = [
 ]
 homepage = "https://github.com/Fricsion/typst-template_ieee-style-single-column"
 
+[ieee-vgtc."0.0.2"]
+url = "https://packages.typst.org/preview/ieee-vgtc-0.0.2.tar.gz"
+hash = "sha256-WkRs/RIF+sRuSQ5ou1UL4b6Fm4hqHtXeKmvVAHaObPQ="
+typstDeps = []
+description = "Templates for IEEE VGTC conferences and TVCG journal papers"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/ieeevgtc/ieee-vgtc-typst"
+
 [ieee-vgtc."0.0.1"]
 url = "https://packages.typst.org/preview/ieee-vgtc-0.0.1.tar.gz"
 hash = "sha256-6zu1LwN+O2c9RUaE6Dj/PRWonq0t5BNiOML8IsqiXc0="
@@ -15829,6 +16155,22 @@ license = [
 ]
 homepage = "https://github.com/Harry-Chen/kouhu"
 
+[kthesis."0.1.4"]
+url = "https://packages.typst.org/preview/kthesis-0.1.4.tar.gz"
+hash = "sha256-js7de2C4ulQBIM+1mmodDlkdRSsiTMwmGR7Q0YOyhL8="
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
 [kthesis."0.1.3"]
 url = "https://packages.typst.org/preview/kthesis-0.1.3.tar.gz"
 hash = "sha256-ypLafTRIDV54rjrK2JxKLD7TgZpXryfsNQv38FP33lI="
@@ -17042,6 +17384,16 @@ license = [
 ]
 homepage = "https://github.com/NanamiNakano/typst-mahou-cv"
 
+[mandolin."1.0.0"]
+url = "https://packages.typst.org/preview/mandolin-1.0.0.tar.gz"
+hash = "sha256-75GzcH9q9X4HhYuyZPheaFVEPhHMgKKVU3kHkCLT5v4="
+typstDeps = []
+description = "Render manpages to PDF using mandoc"
+license = [
+    "ISC",
+]
+homepage = "https://github.com/lluchs/mandolin"
+
 [mannot."0.3.1"]
 url = "https://packages.typst.org/preview/mannot-0.3.1.tar.gz"
 hash = "sha256-s1lGFHMpauJBO9OsHTHg5XtFqLZLTZOJjs6X6ANN/Nw="
@@ -17458,6 +17810,18 @@ license = [
 ]
 homepage = "https://github.com/AcqRel/matador"
 
+[materialize."0.1.0"]
+url = "https://packages.typst.org/preview/materialize-0.1.0.tar.gz"
+hash = "sha256-ClLTXUw8tuMwagbd61cYTFq5qdVJLGdW91cHsxgReC4="
+typstDeps = [
+    "tiaoma_0_3_0",
+]
+description = "Generate Matter setup codes for smart home devices with ease"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rojul/typst-materialize"
+
 [matofletcher."0.1.1"]
 url = "https://packages.typst.org/preview/matofletcher-0.1.1.tar.gz"
 hash = "sha256-UUeM/e0eqinqVUiE5zgq+8RdzJSFW++POAAiun6yIXE="
@@ -19420,6 +19784,34 @@ license = [
 ]
 homepage = "https://github.com/sh3b0/innopolis-thesis"
 
+[modern-ipsy-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-ipsy-thesis-0.1.1.tar.gz"
+hash = "sha256-sZUSyq/bYfgJ5bs1vIrxjpmypnSLXEqVYSYRbvY6n4I="
+typstDeps = [
+    "hydra_0_6_2",
+    "linguify_0_5_0",
+    "tidy_0_4_3",
+]
+description = "A modern and unofficial thesis template based on the IPSY institute at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/ipsy-thesis/"
+
+[modern-ipsy-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-ipsy-thesis-0.1.0.tar.gz"
+hash = "sha256-EvCFTGfXDY3yfQ0mKE93sX/IzyvgC1Idvg4LVpGFQuU="
+typstDeps = [
+    "hydra_0_6_2",
+    "linguify_0_5_0",
+    "tidy_0_4_3",
+]
+description = "A modern and unofficial thesis template based on the IPSY institute at OvGU Magdeburg"
+license = [
+    "0BSD",
+]
+homepage = "https://github.com/xkevio/ipsy-thesis/"
+
 [modern-iu-thesis."0.1.4"]
 url = "https://packages.typst.org/preview/modern-iu-thesis-0.1.4.tar.gz"
 hash = "sha256-/zONmk7558Gi4HzZAtVlQ0fzWVe5sDEqnHwq1TEnOgE="
@@ -19680,6 +20072,22 @@ license = [
     "MIT",
 ]
 
+[modern-pku-thesis."0.2.1"]
+url = "https://packages.typst.org/preview/modern-pku-thesis-0.2.1.tar.gz"
+hash = "sha256-5l1rxIjDO7rE/zoRkUVgAKJONKeFqTITSjPmBxTP0Rg="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "gb7714-bilingual_0_2_1",
+    "itemize_0_2_0",
+]
+description = "Dissertation template for Peking University (PKU"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/pku-typst/pkuthss-typst"
+
 [modern-pku-thesis."0.2.0"]
 url = "https://packages.typst.org/preview/modern-pku-thesis-0.2.0.tar.gz"
 hash = "sha256-HKGYjBsZqHxFqXLYLmglj0tuAgkNLd2Ngzembx4A/50="
@@ -19944,6 +20352,31 @@ license = [
 ]
 homepage = "https://github.com/StellarLane/modern-sjtu-report"
 
+[modern-sjtu-thesis."0.5.2"]
+url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.5.2.tar.gz"
+hash = "sha256-dBu3xnmXTwq30/VhdSIeMpfsskRv8aSSrbcGIbfsZnE="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "cuti_0_4_0",
+    "equate_0_3_2",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "itemize_0_2_0",
+    "lilaq_0_5_0",
+    "lovelace_0_3_0",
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
 [modern-sjtu-thesis."0.5.1"]
 url = "https://packages.typst.org/preview/modern-sjtu-thesis-0.5.1.tar.gz"
 hash = "sha256-smLLOXtmnMx8eiG/6dv/eoPF4KLK1vYv4DgFJYquXaQ="
@@ -20359,6 +20792,29 @@ license = [
     "MIT",
 ]
 
+[modern-tust-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-tust-thesis-0.1.0.tar.gz"
+hash = "sha256-KatLOewjQMGOgyEhXWi7KkJBFHk6vXA+YcnXxBc6fvY="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "equate_0_3_2",
+    "fletcher_0_5_8",
+    "i-figured_0_2_4",
+    "lilaq_0_5_0",
+    "lovelace_0_3_0",
+    "numbly_0_1_0",
+    "suiji_0_5_1",
+    "theorion_0_4_1",
+    "unify_0_7_1",
+    "wordometer_0_1_5",
+]
+description = "天津科技大学本科毕业设计（论文）Typst 模板。Tianjin University of Science and Technology Undergraduate Design (Thesis) Typst Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/martin-cao/modern-tust-thesis"
+
 [modern-ucas-thesis."0.1.0"]
 url = "https://packages.typst.org/preview/modern-ucas-thesis-0.1.0.tar.gz"
 hash = "sha256-poI/Jg1TBlmKqGxGeXYqF63OjOuMsZxmh6cVkw6kQSc="
@@ -20593,6 +21049,20 @@ license = [
 ]
 homepage = "https://github.com/ustctug/modern-ustc-proposal"
 
+[modern-whs-assignment."0.4.0"]
+url = "https://packages.typst.org/preview/modern-whs-assignment-0.4.0.tar.gz"
+hash = "sha256-MOQNjrl9Fo3vU2szWT5TfniKciDqBiQXh3S8fsrGY90="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "glossarium_0_5_10",
+]
+description = "Assignment template for Westfälische Hochschule"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/alex289/whs-typst-templates"
+
 [modern-whs-assignment."0.3.0"]
 url = "https://packages.typst.org/preview/modern-whs-assignment-0.3.0.tar.gz"
 hash = "sha256-pZu9LgD4xJuuQ6aDa1ssI8rMp56Sz4qEXa4IBNFj58Y="
@@ -20816,6 +21286,42 @@ license = [
 ]
 homepage = "https://github.com/Woodman3/modern-ysu-thesis"
 
+[modern-zhaw-thesis."0.1.1"]
+url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.1.1.tar.gz"
+hash = "sha256-daXByrs0DUSRmJNjtmyNUqeZZ7qJguoU9zeOSYA4g8Y="
+typstDeps = [
+    "biceps_0_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_0",
+    "tieflang_0_1_0",
+    "valkyrie_0_2_2",
+]
+description = "An unofficial template for ZHAW academic works, adapted from the official branding and guidelines"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
+
+[modern-zhaw-thesis."0.1.0"]
+url = "https://packages.typst.org/preview/modern-zhaw-thesis-0.1.0.tar.gz"
+hash = "sha256-qJMujvpAsnhKOLSekdesIK/sbiQXgJddnIfrCDC9vVM="
+typstDeps = [
+    "biceps_0_0_1",
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "colorful-boxes_1_4_3",
+    "datify_1_0_0",
+    "tieflang_0_1_0",
+    "valkyrie_0_2_2",
+]
+description = "An unofficial template for ZHAW academic works, adaped from the official branding"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/stanlrt/typst-zhaw-thesis"
+
 [moderner-cv."0.2.1"]
 url = "https://packages.typst.org/preview/moderner-cv-0.2.1.tar.gz"
 hash = "sha256-znF0GdFXh7MjSW0VQHhl7+rduQHTigKEAkdRe2NV/80="
@@ -21070,6 +21576,19 @@ license = [
 ]
 homepage = "https://github.com/dogeystamp/mousse-notes"
 
+[mrbogo-cv."1.0.5"]
+url = "https://packages.typst.org/preview/mrbogo-cv-1.0.5.tar.gz"
+hash = "sha256-i0D7aXG5KaoQYoPHFcCtN/au7P+Z7OqtdRgYE7FXoFg="
+typstDeps = [
+    "datify_1_0_0",
+    "fontawesome_0_6_0",
+]
+description = "Create modern CVs with content-template separation and multi-language support"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/MrBogomips/mrbogo-cv"
+
 [mtret."0.1.0"]
 url = "https://packages.typst.org/preview/mtret-0.1.0.tar.gz"
 hash = "sha256-ENlVrYOxeSGOwSLAyOxuafbkX4X5mxOh88ZNM74pJgs="
@@ -21163,6 +21682,19 @@ license = [
 ]
 homepage = "https://github.com/Emberwhirl/muw-touying-community"
 
+[mythographer-5e."0.0.1"]
+url = "https://packages.typst.org/preview/mythographer-5e-0.0.1.tar.gz"
+hash = "sha256-LjjQyKVgtiF+Uwd6SAvLSona8uV0jfmVKeWX0EadQGU="
+typstDeps = [
+    "droplet_0_3_1",
+    "transl_0_1_1",
+]
+description = "Unofficial template for typsetting documents in the style of the fifth edition of Dungeon&Dragons"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sa1g/dnd-typst-template"
+
 [naifs-islamic-research-toolkit."0.1.0"]
 url = "https://packages.typst.org/preview/naifs-islamic-research-toolkit-0.1.0.tar.gz"
 hash = "sha256-QfcmGnCsVUSZjDOhm8LbHuxtbLI5IaLB9Uf7ee9AHwk="
@@ -21261,6 +21793,20 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/natrix"
 
+[navigator."0.1.0"]
+url = "https://packages.typst.org/preview/navigator-0.1.0.tar.gz"
+hash = "sha256-m2dggi1y9vPVbdcvJENZAJ2Xy01ScwpjYmwBzHTjnvk="
+typstDeps = [
+    "polylux_0_4_0",
+    "presentate_0_2_3",
+    "typslides_1_3_2",
+]
+description = "Navigation tools for Typst presentations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/eusebe/typst-navigator"
+
 [ncku-later."0.1.0"]
 url = "https://packages.typst.org/preview/ncku-later-0.1.0.tar.gz"
 hash = "sha256-/YMnKpZsVNcuKgtxzKhbU4rtCiahuOBwBpK0CDYzmHQ="
@@ -21764,6 +22310,32 @@ license = [
 ]
 homepage = "https://github.com/FlandiaYingman/note-me"
 
+[noteworthy."0.3.0"]
+url = "https://packages.typst.org/preview/noteworthy-0.3.0.tar.gz"
+hash = "sha256-RneYtyLo7AiVYK33PswlnqwJCIe87Y6uCb1G42dD0fM="
+typstDeps = [
+    "showybox_2_0_4",
+    "theoretic_0_3_0",
+]
+description = "A Typst template for creating class notes especially for Mathematics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tarunjana/noteworthy"
+
+[noteworthy."0.2.1"]
+url = "https://packages.typst.org/preview/noteworthy-0.2.1.tar.gz"
+hash = "sha256-4Hrj+jKOIHqQEor/lHqlIitPQbJFz7VcSvzvJHsM0zw="
+typstDeps = [
+    "showybox_2_0_4",
+    "theoretic_0_1_1",
+]
+description = "A Typst template for creating class notes especially for Mathematics"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/tarunjana/noteworthy"
+
 [noteworthy."0.2.0"]
 url = "https://packages.typst.org/preview/noteworthy-0.2.0.tar.gz"
 hash = "sha256-PLIiXffG9EZ6fgP6HyUQv+wqNNZ0y6+TrKkjmT8zjzg="
@@ -21839,6 +22411,15 @@ license = [
     "MIT-0",
 ]
 
+[ntnu-physics-report-replica."0.1.0"]
+url = "https://packages.typst.org/preview/ntnu-physics-report-replica-0.1.0.tar.gz"
+hash = "sha256-9j+4+yALyY71noAai4gvNwA4CmShVtYNSfMEXkGUCo4="
+typstDeps = []
+description = "Physics lab report for NTNU based on the elsarticle LaTeX style"
+license = [
+    "MIT",
+]
+
 [nulite."0.1.0"]
 url = "https://packages.typst.org/preview/nulite-0.1.0.tar.gz"
 hash = "sha256-K67G/vo5Fbm43MDi0TxNIhhktSTzjayEeyrbcejND84="
@@ -22285,6 +22866,16 @@ license = [
 ]
 homepage = "https://github.com/v411e/optimal-ovgu-thesis"
 
+[orange-book."0.7.1"]
+url = "https://packages.typst.org/preview/orange-book-0.7.1.tar.gz"
+hash = "sha256-RFBmdebx0jgjRaKfRv5nH221YN7Xs46RE2yfoQ3ThKw="
+typstDeps = []
+description = "A book template inspired by The Legrand Orange Book of Mathias Legrand and Vel"
+license = [
+    "MIT-0",
+]
+homepage = "https://github.com/flavio20002/typst-orange-template"
+
 [orange-book."0.6.2"]
 url = "https://packages.typst.org/preview/orange-book-0.6.2.tar.gz"
 hash = "sha256-IXvHETU/bDZWu4SC63gFs0Fy3R5nyAWVLiSEJY6zytk="
@@ -22465,6 +23056,16 @@ license = [
 ]
 homepage = "https://github.com/andrea-orione/orionotes"
 
+[ose-pic."0.1.2"]
+url = "https://packages.typst.org/preview/ose-pic-0.1.2.tar.gz"
+hash = "sha256-fSpESjkmHggbvMRPF5h/Pe4+HpqXcZMDsEquD/2Hjfg="
+typstDeps = []
+description = "Per-page backgrounds and foregrounds"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/neruthes/ose-pic-typst"
+
 [ose-pic."0.1.1"]
 url = "https://packages.typst.org/preview/ose-pic-0.1.1.tar.gz"
 hash = "sha256-xzWShabPbmt/i5jrF2x1dxa4NlfO2Riv8vgXV/LWhC4="
@@ -23049,6 +23650,16 @@ license = [
 ]
 homepage = "https://github.com/philippdrebes/typst-payqr-swiss"
 
+[pc-letter."0.4.0"]
+url = "https://packages.typst.org/preview/pc-letter-0.4.0.tar.gz"
+hash = "sha256-Mywjm+YaiF9zEPvVn9jsXatuDG1FvdyNkma/JCGGmH0="
+typstDeps = []
+description = "A simple letter template for personal correspondence"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/thatfloflo/typst-pc-letter"
+
 [pc-letter."0.3.1"]
 url = "https://packages.typst.org/preview/pc-letter-0.3.1.tar.gz"
 hash = "sha256-brIgFySVGWIn0v20GR/ljw1J5BQGhfTddKtjSYlMd7E="
@@ -23277,6 +23888,21 @@ license = [
 ]
 homepage = "https://github.com/Servostar/typst-percencode"
 
+[pergamon."0.7.2"]
+url = "https://packages.typst.org/preview/pergamon-0.7.2.tar.gz"
+hash = "sha256-UwBF2uL6+9GOk2icAlDU7Brvz7hEqpWnCauFImJTTN4="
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
 [pergamon."0.7.1"]
 url = "https://packages.typst.org/preview/pergamon-0.7.1.tar.gz"
 hash = "sha256-S4jQOyDhU7W8fVWg3Z5TQZ2Ka+zgBS+6xbQOjYaUsyA="
@@ -23468,6 +24094,16 @@ license = [
 ]
 homepage = "https://github.com/talal/pesha"
 
+[pf2e-style."0.2.0"]
+url = "https://packages.typst.org/preview/pf2e-style-0.2.0.tar.gz"
+hash = "sha256-N/KFEKTDh0LzQ3qU3/K3GF7OazQhVDVoWlDt2j/CbUk="
+typstDeps = []
+description = "Pathfinder 2.1 Edition Toolkit"
+license = [
+    "MIT-0",
+]
+homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
+
 [pf2e-style."0.1.0"]
 url = "https://packages.typst.org/preview/pf2e-style-0.1.0.tar.gz"
 hash = "sha256-G7KDVIOGCpAq/of8NF1oVKXLluvKLg6knTLjatamaEE="
@@ -23478,6 +24114,42 @@ license = [
 ]
 homepage = "https://gitlab.com/Jed_Hed/pf2e-typst"
 
+[phonokit."0.3.7"]
+url = "https://packages.typst.org/preview/phonokit-0.3.7.tar.gz"
+hash = "sha256-W3rDoGV8OiXy4z79f7SCpucG3eVCZ2MOrgni5EbPfEk="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.3.6"]
+url = "https://packages.typst.org/preview/phonokit-0.3.6.tar.gz"
+hash = "sha256-Scu7QTDFip10i46vtA9GGHr420fCWaQ8vb+J3ZywS1o="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
+[phonokit."0.3.5"]
+url = "https://packages.typst.org/preview/phonokit-0.3.5.tar.gz"
+hash = "sha256-Reu7GfEKFF9/E82ObyNZjCs648MbeRavD2FE4D3ZV5w="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "A toolkit to create phonological representations"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/guilhermegarcia/phonokit"
+
 [phonokit."0.3.0"]
 url = "https://packages.typst.org/preview/phonokit-0.3.0.tar.gz"
 hash = "sha256-oi9yB7MHOP4pk3oiDxyHQvnRzK8m2VmuixtezH/nJ1c="
@@ -23911,6 +24583,16 @@ license = [
 ]
 homepage = "https://github.com/taylorh140/typst-pintora"
 
+[pioneering-rlj."0.7.0"]
+url = "https://packages.typst.org/preview/pioneering-rlj-0.7.0.tar.gz"
+hash = "sha256-KsjCjnLLtDXWDUHqLF06cunbXkw4ULgTQzrXi5bY2qo="
+typstDeps = []
+description = "Template for submission to Reinforcement Learning Conference/Journal\n(RLC/RLJ"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daskol/typst-templates"
+
 [pioneering-rlj."0.6.0"]
 url = "https://packages.typst.org/preview/pioneering-rlj-0.6.0.tar.gz"
 hash = "sha256-ip2sj+GGv6NKIEQ64ZIOEdY0v7TJWkDUbNwJVuFUjec="
@@ -23921,6 +24603,16 @@ license = [
 ]
 homepage = "https://github.com/daskol/typst-templates"
 
+[placard."0.1.0"]
+url = "https://packages.typst.org/preview/placard-0.1.0.tar.gz"
+hash = "sha256-AtQqZg/abpIZeA67OigVL3vXkoUr4eRbmS7udVJHryY="
+typstDeps = []
+description = "A versatile scientific poster package with modular grid layouts"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/ant1isbusy/typst-placard"
+
 [playwright."0.1.0"]
 url = "https://packages.typst.org/preview/playwright-0.1.0.tar.gz"
 hash = "sha256-mr5VZawbEz6L8TZK+pKCS+p15eg1AT+yT/7oDFUIWSo="
@@ -24011,6 +24703,16 @@ license = [
 ]
 homepage = "https://github.com/misskacie/plotsy-3d"
 
+[pmetrika."0.1.0"]
+url = "https://packages.typst.org/preview/pmetrika-0.1.0.tar.gz"
+hash = "sha256-Z1T/C0/EKvFiugJiNyQE5dUsYu8svAYIpYoxBTR1+No="
+typstDeps = []
+description = "A template for the Psychometrika journal"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/sghng/pmetrika"
+
 [pointless-size."0.1.2"]
 url = "https://packages.typst.org/preview/pointless-size-0.1.2.tar.gz"
 hash = "sha256-4ONS8ENcA0agL+32H+SlKOHdpXpbmy25TdugHaVNGCU="
@@ -24498,6 +25200,18 @@ license = [
 ]
 homepage = "https://github.com/sdiebolt/psl-thesis"
 
+[ptable-amat."0.1.0"]
+url = "https://packages.typst.org/preview/ptable-amat-0.1.0.tar.gz"
+hash = "sha256-FpLgWnktrxXoKGMmVFxkBdjU2OxGwGr+XSQpwQYxAN4="
+typstDeps = [
+    "cetz_0_4_2",
+]
+description = "Periodic table of elements with compact and detailed versions"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/GiggleLiu/ptable-amat"
+
 [pubmatter."0.2.2"]
 url = "https://packages.typst.org/preview/pubmatter-0.2.2.tar.gz"
 hash = "sha256-E3nkHXbtVmZE7dYl+NjhoJoDzXMGyQ36l2hMqDTupNQ="
@@ -25256,6 +25970,18 @@ license = [
     "MIT",
 ]
 
+[rectangles-polylux."0.1.0"]
+url = "https://packages.typst.org/preview/rectangles-polylux-0.1.0.tar.gz"
+hash = "sha256-fduG0KoaLPIK9HpNbKodYG845WoFU5so6mQd9k2NwtU="
+typstDeps = [
+    "polylux_0_4_0",
+]
+description = "LaTeX Beamer-inspired template for Polylux"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/felsenhower/rectangles-polylux.git"
+
 [red-agora."0.2.0"]
 url = "https://packages.typst.org/preview/red-agora-0.2.0.tar.gz"
 hash = "sha256-E5ugFwPQc8fvggezau06K7heIAgvlxmuN+qKe9t4krI="
@@ -26135,6 +26861,16 @@ license = [
 ]
 homepage = "https://github.com/augustebaum/epfl-thesis-typst"
 
+[scholarly-tauthesis."0.17.6"]
+url = "https://packages.typst.org/preview/scholarly-tauthesis-0.17.6.tar.gz"
+hash = "sha256-KlXJfJbLSUk1XkauHCf/vZ4tjM3lvKcY7oTVFf8DB3s="
+typstDeps = []
+description = "A template for writing Tampere University theses"
+license = [
+    "MIT",
+]
+homepage = "https://gitlab.com/tuni-official/thesis-templates/tau-typst-thesis-template"
+
 [scholarly-tauthesis."0.17.4"]
 url = "https://packages.typst.org/preview/scholarly-tauthesis-0.17.4.tar.gz"
 hash = "sha256-ct9QTNU7lbbRZVsyL9C0NrE7JfbtW02l3vc8oL6fMOk="
@@ -26562,6 +27298,26 @@ license = [
 ]
 homepage = "https://github.com/Dregen-Yor/sdu-exp-report"
 
+[sdu-touying-simpl."1.0.1"]
+url = "https://packages.typst.org/preview/sdu-touying-simpl-1.0.1.tar.gz"
+hash = "sha256-9x0nPQibh58f3bys128w0GC0U2zVrpPI7bzsAfNE/IM="
+typstDeps = [
+    "codly_1_3_0",
+    "codly-languages_0_1_10",
+    "ctheorems_1_1_3",
+    "fletcher_0_5_8",
+    "gentle-clues_1_2_0",
+    "mitex_0_2_2",
+    "showybox_2_0_4",
+    "timeliney_0_4_0",
+    "touying_0_6_1",
+]
+description = "A Touying-based Typst presentation template designed for Shandong University (SDU"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://github.com/Dregen-Yor/sdu-touying-simpl"
+
 [sdu-touying-simpl."1.0.0"]
 url = "https://packages.typst.org/preview/sdu-touying-simpl-1.0.0.tar.gz"
 hash = "sha256-ZM2jkUisW5nCk2PTSX+eukmSOxnJg0h9e4VjxMb3PIA="
@@ -26855,6 +27611,16 @@ license = [
 ]
 homepage = "https://github.com/shaneworld/HHU-Thesis-Template"
 
+[sheetstorm."0.5.0"]
+url = "https://packages.typst.org/preview/sheetstorm-0.5.0.tar.gz"
+hash = "sha256-EyZ/QsoLeie4iMe9ADajr7CdiZjWtgMODPUq3N6EmuM="
+typstDeps = []
+description = "A template for assignment sheets"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rabuu/sheetstorm"
+
 [sheetstorm."0.4.0"]
 url = "https://packages.typst.org/preview/sheetstorm-0.4.0.tar.gz"
 hash = "sha256-sWbpNlwTtWRL4bO8FBCMmfFcEMDZjEd3aKlxcOxyDFQ="
@@ -27972,6 +28738,16 @@ license = [
 ]
 homepage = "https://github.com/UtkarshVerma/sleek-university-assignment"
 
+[slipst."0.2.0"]
+url = "https://packages.typst.org/preview/slipst-0.2.0.tar.gz"
+hash = "sha256-FfcO9QPW9/rU+lCjHhX0BTApbRGWDCtX6/PSpfYyj3c="
+typstDeps = []
+description = "A new paradigm for presentations, inspired by slipshow"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/Wybxc/slipst"
+
 [slipst."0.1.0"]
 url = "https://packages.typst.org/preview/slipst-0.1.0.tar.gz"
 hash = "sha256-VP0qelJQk7mQ38Y2ioLkJBxvolX2Q+onKn2tZdOTJus="
@@ -28056,6 +28832,16 @@ license = [
 ]
 homepage = "https://github.com/mewmew/smartaref-typ"
 
+[smooth-tmlr."0.7.0"]
+url = "https://packages.typst.org/preview/smooth-tmlr-0.7.0.tar.gz"
+hash = "sha256-HFHyOH4mOe/nSV4AAI5BROcs1f0EWsGOWlVckgGlSXU="
+typstDeps = []
+description = "Paper template for submission to Transaction on Machine Learning Research (TMLR"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/daskol/typst-templates"
+
 [smooth-tmlr."0.4.0"]
 url = "https://packages.typst.org/preview/smooth-tmlr-0.4.0.tar.gz"
 hash = "sha256-qJ/+wPqqN/ZYYkTil4YIs8hUc+SustHn0ERBT7QX0sE="
@@ -28717,6 +29503,66 @@ license = [
 ]
 homepage = "https://github.com/mdavis-xyz/staves-typst"
 
+[std-sjtu-bachelor-thesis-midterm."0.1.0"]
+url = "https://packages.typst.org/preview/std-sjtu-bachelor-thesis-midterm-0.1.0.tar.gz"
+hash = "sha256-tIbjNi5VLosvkGnO46eneb3W1iMMqhd2r4sQzsqAqls="
+typstDeps = [
+    "cuti_0_2_1",
+]
+description = "上海交通大学本科生毕业设计（论文）中期检查报告模板 SJTU Bachelor Midterm Examination Report Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zh1-z/SJTU-Bachelor-Thesis-Midterm-Typst-Template"
+
+[std-sjtu-bachelor-thesis-proposal."0.1.0"]
+url = "https://packages.typst.org/preview/std-sjtu-bachelor-thesis-proposal-0.1.0.tar.gz"
+hash = "sha256-CXfwB8Ve0SVgSvw2yAmVfncqnrLKQNVp9qZm9inGx8c="
+typstDeps = [
+    "cuti_0_2_1",
+]
+description = "上海交通大学本科生毕业设计（论文）开题报告模板 SJTU Bachelor Thesis Proposal Template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zh1-z/SJTU-Bachelor-Thesis-Proposal-Typst-Template"
+
+[std-sjtu-doctoral-annual-progress."0.1.0"]
+url = "https://packages.typst.org/preview/std-sjtu-doctoral-annual-progress-0.1.0.tar.gz"
+hash = "sha256-//jKdN39jozJByuXiSyjPkZVv2h5ugEbzko3vxDBXpg="
+typstDeps = [
+    "cuti_0_2_1",
+]
+description = "上海交通大学博士研究生学位论文年度进展报告模板 SJTU Doctoral Annual Progress Report template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zh1-z/SJTU-Doctoral-Annual-Progress-Typst-Template"
+
+[std-sjtu-graduate-thesis-proposal."0.1.0"]
+url = "https://packages.typst.org/preview/std-sjtu-graduate-thesis-proposal-0.1.0.tar.gz"
+hash = "sha256-EZMnQ82xMcEcnPSM1t2ffNEoPwvKj5D/vyfT9V74G8M="
+typstDeps = [
+    "cuti_0_2_1",
+]
+description = "上海交通大学研究生学位论文开题报告模板 SJTU Graduate Thesis Proposal template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zh1-z/SJTU-Graduate-Thesis-Proposal"
+
+[std-sjtu-master-midterm-report."0.1.0"]
+url = "https://packages.typst.org/preview/std-sjtu-master-midterm-report-0.1.0.tar.gz"
+hash = "sha256-T2kEs+6I55kM4L3oueccL+V3rquvb8lQ6ffw0RcX+o8="
+typstDeps = [
+    "cuti_0_2_1",
+]
+description = "上海交通大学硕士研究生学位论文中期检查报告模板 SJTU Master Midterm Examination Report template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/zh1-z/SJTU-Master-Midterm-Typst-Template"
+
 [stellar-iac."0.5.0"]
 url = "https://packages.typst.org/preview/stellar-iac-0.5.0.tar.gz"
 hash = "sha256-lZqPmrK+Mdip7bI8h5UwgoMjC91AEWkuhAKKcHjU/Cg="
@@ -29447,6 +30293,15 @@ license = [
 ]
 homepage = "https://github.com/swaits/typst-collection"
 
+[swaralipi."0.1.0"]
+url = "https://packages.typst.org/preview/swaralipi-0.1.0.tar.gz"
+hash = "sha256-fv3U6hpkMRMx6ChStT4yt9ni/6xsqZRGDJ50HxXLtg0="
+typstDeps = []
+description = "Notation for Indian Classical Music"
+license = [
+    "MIT",
+]
+
 [swe-cv."1.0.0"]
 url = "https://packages.typst.org/preview/swe-cv-1.0.0.tar.gz"
 hash = "sha256-X//SJ3InPLqrXXSquT7YcLRa9vyyQj423sw3/zVpvT8="
@@ -29619,6 +30474,19 @@ license = [
 ]
 homepage = "https://github.com/typst-community/tabbyterms"
 
+[tableau-icons."0.336.0"]
+url = "https://packages.typst.org/preview/tableau-icons-0.336.0.tar.gz"
+hash = "sha256-SDOrMCUKqN400lgK3ufziwBqa5ri1jGUuZSeekVjSlI="
+typstDeps = [
+    "shadowed_0_2_0",
+    "tidy_0_4_3",
+]
+description = "Tabler.io Icons v3.36.1 for Typst"
+license = [
+    "MIT",
+]
+homepage = "https://codeberg.org/joelvonrotz/tableau-icons"
+
 [tableau-icons."0.334.1"]
 url = "https://packages.typst.org/preview/tableau-icons-0.334.1.tar.gz"
 hash = "sha256-lnJo0dJflKQJO1YFmJKwlUX7mhHXmUXBlPkm5KZLM3Y="
@@ -29912,6 +30780,16 @@ license = [
     "MIT-0",
 ]
 
+[taskize."0.2.5"]
+url = "https://packages.typst.org/preview/taskize-0.2.5.tar.gz"
+hash = "sha256-H+xE0HTlOgOt9+93e4ClQmAMxK2QhHv+MSbfWACqwMI="
+typstDeps = []
+description = "Horizontal and vertical columned lists for exercises and tasks, similar to LaTeX's tasks package"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/nathan-ed/typst-package-taskize"
+
 [taskize."0.2.0"]
 url = "https://packages.typst.org/preview/taskize-0.2.0.tar.gz"
 hash = "sha256-JJd8OtbN7bqXifOrKw3XeuIgpBSc156eXvtqU/baA7U="
@@ -29986,6 +30864,19 @@ license = [
 ]
 homepage = "https://github.com/maxcrees/tbl.typ"
 
+[tblr."0.4.4"]
+url = "https://packages.typst.org/preview/tblr-0.4.4.tar.gz"
+hash = "sha256-Q8PFFnvFY64FWwZC+oIwfZ7XlJ2UfN1FD1WdjZ49Uls="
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
 [tblr."0.4.3"]
 url = "https://packages.typst.org/preview/tblr-0.4.3.tar.gz"
 hash = "sha256-2UMyCmWYoKSSwoa3wqZqs7tpFE3/of7VR78MZ6gI1Vs="
@@ -30806,6 +31697,15 @@ license = [
 ]
 homepage = "https://github.com/Enter-tainer/zint-wasi"
 
+[tidbit-uoc."0.1.1"]
+url = "https://packages.typst.org/preview/tidbit-uoc-0.1.1.tar.gz"
+hash = "sha256-wOLb+engeErOR7jQXYw/jJtRs6uUxFfdJoLsPMs9bXQ="
+typstDeps = []
+description = "Academic reports at the UOC with APA styling"
+license = [
+    "MIT",
+]
+
 [tidbit-uoc."0.1.0"]
 url = "https://packages.typst.org/preview/tidbit-uoc-0.1.0.tar.gz"
 hash = "sha256-ak5zPsWhBxQFo+MluIzcem72GvuW6FqS/byVAPpg+tw="
@@ -32037,6 +32937,21 @@ license = [
 ]
 homepage = "https://github.com/btmxh/touying-ppt-hustvn"
 
+[touying-pres-uge."0.1.0"]
+url = "https://packages.typst.org/preview/touying-pres-uge-0.1.0.tar.gz"
+hash = "sha256-UU/5l6TMIC3J5/NtAkQ209POOhA8t3fwJD1JnK6gSC0="
+typstDeps = [
+    "codly_1_3_0",
+    "numbly_0_1_0",
+    "pinit_0_2_2",
+    "touying_0_6_1",
+]
+description = "Université Gustave Eiffel style slides for touying"
+license = [
+    "GPL-3.0-or-later",
+]
+homepage = "https://gitlab.inria.fr/ttoullie/touying-pres-uge"
+
 [touying-pres-ustc."0.2.0"]
 url = "https://packages.typst.org/preview/touying-pres-ustc-0.2.0.tar.gz"
 hash = "sha256-rvyRqZqi5P4LLhgtsUKsh71oXpMx8hmLoNbnJrKseUE="
@@ -32343,6 +33258,18 @@ license = [
 ]
 homepage = "https://github.com/SchrodingerBlume/touying-simpl-neu"
 
+[touying-simpl-nudt."0.1.0"]
+url = "https://packages.typst.org/preview/touying-simpl-nudt-0.1.0.tar.gz"
+hash = "sha256-M++DEWZRKLDmIFTNwhW+yS7LkMkXTnIiug7BlUSReQ4="
+typstDeps = [
+    "touying_0_6_1",
+]
+description = "国防科技大学 Touying 幻灯片主题 (Touying Slide Theme for NUDT"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/yelpevade/touying-nudt"
+
 [touying-simpl-sjtu."0.1.0"]
 url = "https://packages.typst.org/preview/touying-simpl-sjtu-0.1.0.tar.gz"
 hash = "sha256-cMHpV1gcDaxYeNXuvNmuMSCDKTbNMwPNPCdNxAsLC9A="
@@ -32525,6 +33452,20 @@ license = [
 ]
 homepage = "https://github.com/ToyHugs/toy-cv"
 
+[tracl."0.8.1"]
+url = "https://packages.typst.org/preview/tracl-0.8.1.tar.gz"
+hash = "sha256-ZX4Xiz8x7V0OjH5Npcm7QFsDGg1270q1r0AkfnpQnsc="
+typstDeps = [
+    "bullseye_0_1_0",
+    "oxifmt_1_0_0",
+    "pergamon_0_7_1",
+]
+description = "Template for papers at *ACL conferences"
+license = [
+    "Apache-2.0",
+]
+homepage = "https://github.com/coli-saar/tracl"
+
 [tracl."0.8.0"]
 url = "https://packages.typst.org/preview/tracl-0.8.0.tar.gz"
 hash = "sha256-SnuYI2fci9zmMtbk4wp48011HITmF6oy3S0bBBj2bLw="
@@ -33284,6 +34225,16 @@ license = [
 ]
 homepage = "https://github.com/ivaquero/typhorm.git"
 
+[typixel."0.1.0"]
+url = "https://packages.typst.org/preview/typixel-0.1.0.tar.gz"
+hash = "sha256-Jk1PaQJAjhOjcuamHozf8Cl66nFVl/mLgpHs4gDkUpA="
+typstDeps = []
+description = "Render pixel art from images or text grids with custom shapes"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/rice8y/typixel"
+
 [typographic-resume."0.1.0"]
 url = "https://packages.typst.org/preview/typographic-resume-0.1.0.tar.gz"
 hash = "sha256-0E3XQBFLGniJMBpbyLUReNhYh99CpCd7VkiX0GAEZVQ="
@@ -33669,6 +34620,24 @@ license = [
 ]
 homepage = "https://github.com/T1mVo/typwire"
 
+[typxidian."1.1.0"]
+url = "https://packages.typst.org/preview/typxidian-1.1.0.tar.gz"
+hash = "sha256-6fjib/dLCeMwEJ2wFzYpE9Pm5iPeJVBoouWF8Ii+85s="
+typstDeps = [
+    "booktabs_0_0_4",
+    "cetz_0_4_2",
+    "cetz-plot_0_1_3",
+    "decasify_0_11_2",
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
 [typxidian."1.0.0"]
 url = "https://packages.typst.org/preview/typxidian-1.0.0.tar.gz"
 hash = "sha256-dU1XaQOq37Dz6fXVBMUvgt/IsaUhu7+yPHjKD5aE4zM="
@@ -34413,6 +35382,16 @@ license = [
 ]
 homepage = "https://github.com/AnsgarLichter/unofficial-hka-thesis"
 
+[unofficial-kth-thesis-proposal."0.2.0"]
+url = "https://packages.typst.org/preview/unofficial-kth-thesis-proposal-0.2.0.tar.gz"
+hash = "sha256-vLgD9GuMEqlbXicFiXnognYOwEkOGq/iNJb+P35gSTk="
+typstDeps = []
+description = "Simple unofficial KTH degree project proposal template"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/cseas002/kth-thesis-proposal"
+
 [unofficial-kth-thesis-proposal."0.1.0"]
 url = "https://packages.typst.org/preview/unofficial-kth-thesis-proposal-0.1.0.tar.gz"
 hash = "sha256-NbLE/4DeP+0tSq/FIMYnxlKF0MbG8CFTG0aSjZb5VR8="
@@ -35055,6 +36034,16 @@ license = [
 ]
 homepage = "https://github.com/JamesxX/valkyrie"
 
+[vanilla."0.2.0"]
+url = "https://packages.typst.org/preview/vanilla-0.2.0.tar.gz"
+hash = "sha256-e7js3wcWx5LQJ7hZJIdCunJdPke2/H3q9zrDGyznZAI="
+typstDeps = []
+description = "A vanilla Typst package. Aims for minimilist styling fimilar to classic MS Word defaults"
+license = [
+    "MIT",
+]
+homepage = "https://github.com/juristack/typst-vanilla"
+
 [vanilla."0.1.1"]
 url = "https://packages.typst.org/preview/vanilla-0.1.1.tar.gz"
 hash = "sha256-r2bgKkQCmqSc1PbieLR+nHDo341dtm/vzfWu3l4ahQY="
