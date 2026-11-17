From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: 26.8.0.3 -> 26.8.3.1
Date: Tue, 17 Nov 2026 10:25:07 +0000
Message-ID: <589447.patch.52bd65223369@nixpkgs.nixlore.dev>
In-Reply-To: <589447@nixpkgs.nixlore.dev>
References: <589447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589447/commits/52bd652233693f070bc399aa591b3e0fb61b610c
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/default.nix            |   2 +-
 .../office/libreoffice/src-stable/deps.nix    | 200 +++++++++---------
 .../office/libreoffice/src-stable/help.nix    |   4 +-
 .../office/libreoffice/src-stable/main.nix    |   4 +-
 .../libreoffice/src-stable/translations.nix   |   4 +-
 .../office/libreoffice/src-stable/version.nix |   2 +-
 6 files changed, 108 insertions(+), 108 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 28f3c39a3573..3ec3fd3ee658 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -470,7 +470,7 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-tp7MW+8ExivGKKWjLy60lxWNf2hXF+jCD0pajo+YbVo=";
     })
   ]
-  ++ lib.optionals (lib.versionAtLeast version "26.8" && lib.versionOlder version "26.8.999") [
+  ++ lib.optionals (lib.versionAtLeast version "26.8" && lib.versionOlder version "26.8.3") [
     ./26.8-add-dir-prereq.patch
   ];
 
diff --git a/pkgs/applications/office/libreoffice/src-stable/deps.nix b/pkgs/applications/office/libreoffice/src-stable/deps.nix
index 2001b3319d96..552b7cc86919 100644
--- a/pkgs/applications/office/libreoffice/src-stable/deps.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/deps.nix
@@ -105,11 +105,11 @@
     md5name = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7-cppunit-1.15.1.tar.gz";
   }
   {
-    name = "curl-8.21.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/curl-8.21.0.tar.xz";
-    sha256 = "aa1b66a70eace83dc624508745646c08ae561de512ab403adffb93ac87fc72e6";
+    name = "curl-8.23.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/curl-8.23.0.tar.xz";
+    sha256 = "8dadd7d2536a314f982ad05a651b713f426bf7d02cc2c76cffb9796f2218e6c5";
     md5 = "";
-    md5name = "aa1b66a70eace83dc624508745646c08ae561de512ab403adffb93ac87fc72e6-curl-8.21.0.tar.xz";
+    md5name = "8dadd7d2536a314f982ad05a651b713f426bf7d02cc2c76cffb9796f2218e6c5-curl-8.23.0.tar.xz";
   }
   {
     name = "libe-book-0.1.4.tar.xz";
@@ -147,25 +147,25 @@
     md5name = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709-libetonyek-0.1.13.tar.xz";
   }
   {
-    name = "expat-2.8.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/expat-2.8.3.tar.xz";
-    sha256 = "f6256df90c906773d344da084402b7d3e4f22ed41b1a59c989098a83d3ea0c85";
+    name = "expat-2.10.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/expat-2.10.0.tar.xz";
+    sha256 = "c624ba2998fc65df1163a49641ff3f9ab73138b11641d92c86bee0fb01b1bc7f";
     md5 = "";
-    md5name = "f6256df90c906773d344da084402b7d3e4f22ed41b1a59c989098a83d3ea0c85-expat-2.8.3.tar.xz";
+    md5name = "c624ba2998fc65df1163a49641ff3f9ab73138b11641d92c86bee0fb01b1bc7f-expat-2.10.0.tar.xz";
   }
   {
-    name = "Firebird-3.0.13.33818-0.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.13.33818-0.tar.bz2";
-    sha256 = "bd263c4f685fb8fc3f1dcb8be8a411033cc31c5404d1dfce5d3849aa3f63a64d";
+    name = "Firebird-3.0.14.33856-0.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.14.33856-0.tar.bz2";
+    sha256 = "dce3f26c0f015b3c40f36085f8cc21de58dd568e0f347fdd0fcc7942deda8cff";
     md5 = "";
-    md5name = "bd263c4f685fb8fc3f1dcb8be8a411033cc31c5404d1dfce5d3849aa3f63a64d-Firebird-3.0.13.33818-0.tar.bz2";
+    md5name = "dce3f26c0f015b3c40f36085f8cc21de58dd568e0f347fdd0fcc7942deda8cff-Firebird-3.0.14.33856-0.tar.bz2";
   }
   {
-    name = "fontconfig-2.18.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/fontconfig-2.18.2.tar.xz";
-    sha256 = "cf8e6576ef0484c15079bdaf77cd9c51c464df5365814ada4d3ee7331ea31eb5";
+    name = "fontconfig-2.18.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/fontconfig-2.18.3.tar.xz";
+    sha256 = "4f7b554a38cdf78c033f666c8871f3749e14a094f65a07f630c91ed0b43d35e3";
     md5 = "";
-    md5name = "cf8e6576ef0484c15079bdaf77cd9c51c464df5365814ada4d3ee7331ea31eb5-fontconfig-2.18.2.tar.xz";
+    md5name = "4f7b554a38cdf78c033f666c8871f3749e14a094f65a07f630c91ed0b43d35e3-fontconfig-2.18.3.tar.xz";
   }
   {
     name = "crosextrafonts-20130214.tar.gz";
@@ -399,18 +399,18 @@
     md5name = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393-Lunasima-2.009.zip";
   }
   {
-    name = "libfreehand-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.3.tar.xz";
-    sha256 = "a431d78767e5aa27ade7c6d1b7a11a9f1848cb4b9260bf0a6a44689553ecccfe";
+    name = "libfreehand-0.1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.4.tar.xz";
+    sha256 = "350b10d24a76d7e8c8ae98b74c2d432a2c8ddec08935d09856d20b695a35e600";
     md5 = "";
-    md5name = "a431d78767e5aa27ade7c6d1b7a11a9f1848cb4b9260bf0a6a44689553ecccfe-libfreehand-0.1.3.tar.xz";
+    md5name = "350b10d24a76d7e8c8ae98b74c2d432a2c8ddec08935d09856d20b695a35e600-libfreehand-0.1.4.tar.xz";
   }
   {
-    name = "freetype-2.14.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/freetype-2.14.3.tar.xz";
-    sha256 = "36bc4f1cc413335368ee656c42afca65c5a3987e8768cc28cf11ba775e785a5f";
+    name = "freetype-2.15.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/freetype-2.15.0.tar.xz";
+    sha256 = "93cd47eb719c325107f2d3cf087d06299e944c3b48a40b55537302304dea1dd5";
     md5 = "";
-    md5name = "36bc4f1cc413335368ee656c42afca65c5a3987e8768cc28cf11ba775e785a5f-freetype-2.14.3.tar.xz";
+    md5name = "93cd47eb719c325107f2d3cf087d06299e944c3b48a40b55537302304dea1dd5-freetype-2.15.0.tar.xz";
   }
   {
     name = "frozen-1.2.0.tar.gz";
@@ -455,11 +455,11 @@
     md5name = "17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
   }
   {
-    name = "hunspell-1.7.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.3.tar.gz";
-    sha256 = "433274dac0619cb00c2e18b43a3dd3a9d50da5b5613fa9b5c21781e35dd76bc1";
+    name = "hunspell-1.7.6.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.6.tar.gz";
+    sha256 = "9c650ace31d4d8cc1da925a9507c3de1d50f1a54857af2f72429f517d5d53467";
     md5 = "";
-    md5name = "433274dac0619cb00c2e18b43a3dd3a9d50da5b5613fa9b5c21781e35dd76bc1-hunspell-1.7.3.tar.gz";
+    md5name = "9c650ace31d4d8cc1da925a9507c3de1d50f1a54857af2f72429f517d5d53467-hunspell-1.7.6.tar.gz";
   }
   {
     name = "hyphen-2.8.9.tar.gz";
@@ -581,18 +581,18 @@
     md5name = "ecae8008e2cc9ade2f2c1bb9d5e6d4fb73e7c433866a056bd82980741571a022-libjpeg-turbo-3.1.4.1.tar.gz";
   }
   {
-    name = "language-subtag-registry-2026-08-08.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2026-08-08.tar.bz2";
-    sha256 = "48293d95a13372f3e5bae04890d7d54ef4168b2469060e8e49cf60461cfc616f";
+    name = "language-subtag-registry-2026-9-17.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2026-9-17.tar.bz2";
+    sha256 = "10223cc8c219427c86a4c66ce98282a00c7f4d9b0609355146282344783007f2";
     md5 = "";
-    md5name = "48293d95a13372f3e5bae04890d7d54ef4168b2469060e8e49cf60461cfc616f-language-subtag-registry-2026-08-08.tar.bz2";
+    md5name = "10223cc8c219427c86a4c66ce98282a00c7f4d9b0609355146282344783007f2-language-subtag-registry-2026-9-17.tar.bz2";
   }
   {
-    name = "lcms2-2.19.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lcms2-2.19.1.tar.gz";
-    sha256 = "bfc54f7bab59fbc921012014a8032e4cba4abd46db47d46b76416a8c0b2815c8";
+    name = "lcms2-2.20.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/lcms2-2.20.tar.gz";
+    sha256 = "18ff5504fa9cc8a2b1f3591180d90ead16c8a2ea78e530523b46eab70e1ca6b9";
     md5 = "";
-    md5name = "bfc54f7bab59fbc921012014a8032e4cba4abd46db47d46b76416a8c0b2815c8-lcms2-2.19.1.tar.gz";
+    md5name = "18ff5504fa9cc8a2b1f3591180d90ead16c8a2ea78e530523b46eab70e1ca6b9-lcms2-2.20.tar.gz";
   }
   {
     name = "libassuan-3.0.2.tar.bz2";
@@ -623,11 +623,11 @@
     md5name = "93eb89fd4fc8f565806354e100e778b3ac9a24e5fc04c24e6a83fb1e9b6c9d59-libexttextcat-3.4.8.tar.xz";
   }
   {
-    name = "libffi-3.7.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libffi-3.7.1.tar.gz";
-    sha256 = "d5e9a6638ddbd2513ddb54518eb67e4bbe6fa707bcc01c10f6212f0a088d819d";
+    name = "libffi-3.8.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libffi-3.8.0.tar.gz";
+    sha256 = "7da3e2d9a171eb0a038f592ecad3ff2bb2550f3496d87b3b29ad0cf4430c0db4";
     md5 = "";
-    md5name = "d5e9a6638ddbd2513ddb54518eb67e4bbe6fa707bcc01c10f6212f0a088d819d-libffi-3.7.1.tar.gz";
+    md5name = "7da3e2d9a171eb0a038f592ecad3ff2bb2550f3496d87b3b29ad0cf4430c0db4-libffi-3.8.0.tar.gz";
   }
   {
     name = "libgpg-error-1.61.tar.bz2";
@@ -672,11 +672,11 @@
     md5name = "24045199af12d93fe5fdbbbf7e386e823e4842071e9432e2b90ac108b889a923-xmlsec1-1.3.12.tar.gz";
   }
   {
-    name = "libxml2-2.15.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxml2-2.15.3.tar.xz";
-    sha256 = "78262a6e7ac170d6528ebfe2efccdf220191a5af6a6cd61ea4a9a9a5042c7a07";
+    name = "libxml2-2.15.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libxml2-2.15.4.tar.xz";
+    sha256 = "98087fd181d9070724f3fbc65c7377db03038eb92bd882374daff44940138821";
     md5 = "";
-    md5name = "78262a6e7ac170d6528ebfe2efccdf220191a5af6a6cd61ea4a9a9a5042c7a07-libxml2-2.15.3.tar.xz";
+    md5name = "98087fd181d9070724f3fbc65c7377db03038eb92bd882374daff44940138821-libxml2-2.15.4.tar.xz";
   }
   {
     name = "libxslt-1.1.45.tar.xz";
@@ -693,25 +693,25 @@
     md5name = "26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
   }
   {
-    name = "lxml-6.1.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lxml-6.1.1.tar.gz";
-    sha256 = "ba96ae44888e0185281e937633a743ea90d5a196c6000f82565ebb0580012d40";
+    name = "lxml-6.1.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/lxml-6.1.3.tar.gz";
+    sha256 = "45222d94ddd511536f3b2f7d9deae3b2339b4ce0f075f1ca25703b07cad9dd21";
     md5 = "";
-    md5name = "ba96ae44888e0185281e937633a743ea90d5a196c6000f82565ebb0580012d40-lxml-6.1.1.tar.gz";
+    md5name = "45222d94ddd511536f3b2f7d9deae3b2339b4ce0f075f1ca25703b07cad9dd21-lxml-6.1.3.tar.gz";
   }
   {
-    name = "xz-5.8.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/xz-5.8.3.tar.gz";
-    sha256 = "3d3a1b973af218114f4f889bbaa2f4c037deaae0c8e815eec381c3d546b974a0";
+    name = "xz-5.8.4.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/xz-5.8.4.tar.gz";
+    sha256 = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9";
     md5 = "";
-    md5name = "3d3a1b973af218114f4f889bbaa2f4c037deaae0c8e815eec381c3d546b974a0-xz-5.8.3.tar.gz";
+    md5name = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9-xz-5.8.4.tar.gz";
   }
   {
-    name = "mariadb-connector-c-3.4.9-src.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.4.9-src.tar.gz";
-    sha256 = "a84bba97e59b6a322637a189964d4fd72bd8d92f2d22a9f8d6a5f0657c821e97";
+    name = "mariadb-connector-c-3.4.11-src.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.4.11-src.tar.gz";
+    sha256 = "521c0712e9291fa96558df9e2ff431376a3a79329f13751896b694cae12765b4";
     md5 = "";
-    md5name = "a84bba97e59b6a322637a189964d4fd72bd8d92f2d22a9f8d6a5f0657c821e97-mariadb-connector-c-3.4.9-src.tar.gz";
+    md5name = "521c0712e9291fa96558df9e2ff431376a3a79329f13751896b694cae12765b4-mariadb-connector-c-3.4.11-src.tar.gz";
   }
   {
     name = "mdds-3.2.1.tar.xz";
@@ -756,11 +756,11 @@
     md5name = "97bd2ba5738aebdba1bc31f30f1be42f1404386c94105ad5990d839a1311c8a5-mythes-1.2.6.tar.xz";
   }
   {
-    name = "nss-3.127-with-nspr-4.39.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/nss-3.127-with-nspr-4.39.tar.gz";
-    sha256 = "0281d5905b17b59caf556d4b2981953efd2b9f92312a9e8879d4deb4220d36cb";
+    name = "nss-3.133-with-nspr-4.39.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/nss-3.133-with-nspr-4.39.tar.gz";
+    sha256 = "21a9fa95043631db5331ad9202d8c7e7475f7d8d94fdf92c01624563c88502b4";
     md5 = "";
-    md5name = "0281d5905b17b59caf556d4b2981953efd2b9f92312a9e8879d4deb4220d36cb-nss-3.127-with-nspr-4.39.tar.gz";
+    md5name = "21a9fa95043631db5331ad9202d8c7e7475f7d8d94fdf92c01624563c88502b4-nss-3.133-with-nspr-4.39.tar.gz";
   }
   {
     name = "libodfgen-0.1.8.tar.xz";
@@ -798,18 +798,18 @@
     md5name = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90-onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
   }
   {
-    name = "openldap-2.6.13.tgz";
-    url = "https://dev-www.libreoffice.org/src/openldap-2.6.13.tgz";
-    sha256 = "d693b49517a42efb85a1a364a310aed16a53d428d1b46c0d31ef3fba78fcb656";
+    name = "openldap-2.7.2.tgz";
+    url = "https://dev-www.libreoffice.org/src/openldap-2.7.2.tgz";
+    sha256 = "aad731aa22118ff327b9b4ddfc4b6f18ef9476586205da88a532e90940b523d2";
     md5 = "";
-    md5name = "d693b49517a42efb85a1a364a310aed16a53d428d1b46c0d31ef3fba78fcb656-openldap-2.6.13.tgz";
+    md5name = "aad731aa22118ff327b9b4ddfc4b6f18ef9476586205da88a532e90940b523d2-openldap-2.7.2.tgz";
   }
   {
-    name = "openssl-3.5.7.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/openssl-3.5.7.tar.gz";
-    sha256 = "a8c0d28a529ca480f9f36cf5792e2cd21984552a3c8e4aa11a24aa31aeac98e8";
+    name = "openssl-3.5.9.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/openssl-3.5.9.tar.gz";
+    sha256 = "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a";
     md5 = "";
-    md5name = "a8c0d28a529ca480f9f36cf5792e2cd21984552a3c8e4aa11a24aa31aeac98e8-openssl-3.5.7.tar.gz";
+    md5name = "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a-openssl-3.5.9.tar.gz";
   }
   {
     name = "liborcus-0.21.0.tar.xz";
@@ -826,11 +826,11 @@
     md5name = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d-libpagemaker-0.0.4.tar.xz";
   }
   {
-    name = "pdfium-7681.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/pdfium-7681.tar.bz2";
-    sha256 = "8de122fff74461770c9ca93ca3e6ca946b077f9110d562f40815e187e1255774";
+    name = "pdfium-8073.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/pdfium-8073.tar.bz2";
+    sha256 = "a3624f6f0ac46a7e190969d405aa7a07dbc342baf69f81192487575bf64055a5";
     md5 = "";
-    md5name = "8de122fff74461770c9ca93ca3e6ca946b077f9110d562f40815e187e1255774-pdfium-7681.tar.bz2";
+    md5name = "a3624f6f0ac46a7e190969d405aa7a07dbc342baf69f81192487575bf64055a5-pdfium-8073.tar.bz2";
   }
   {
     name = "afdko-4.0.3.tar.gz";
@@ -854,11 +854,11 @@
     md5name = "a098c33924754ad43f981b740f6d576c70f9ed1006e12221b1845431ebce1239-pixman-0.46.4.tar.xz";
   }
   {
-    name = "libpng-1.6.58.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libpng-1.6.58.tar.xz";
-    sha256 = "28eb403f51f0f7405249132cecfe82ea5c0ef97f1b32c5a65828814ae0d34775";
+    name = "libpng-1.6.59.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libpng-1.6.59.tar.xz";
+    sha256 = "d80dd2a38a37f803cb9b6ac7b14bd6e74ddc3b654780a8380bdf93523fdb4389";
     md5 = "";
-    md5name = "28eb403f51f0f7405249132cecfe82ea5c0ef97f1b32c5a65828814ae0d34775-libpng-1.6.58.tar.xz";
+    md5name = "d80dd2a38a37f803cb9b6ac7b14bd6e74ddc3b654780a8380bdf93523fdb4389-libpng-1.6.59.tar.xz";
   }
   {
     name = "tiff-4.7.2.tar.xz";
@@ -868,11 +868,11 @@
     md5name = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88-tiff-4.7.2.tar.xz";
   }
   {
-    name = "poppler-26.07.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/poppler-26.07.0.tar.xz";
-    sha256 = "304832f48f8a47fdca90c6b6d1f684e68f37c10c9a0726f345f4ca9df4ca01e2";
+    name = "poppler-26.11.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/poppler-26.11.0.tar.xz";
+    sha256 = "41c32680160addf5a8dd7a830e4869c01e9f6bee1abb91e44fabd1ba9d7828fb";
     md5 = "";
-    md5name = "304832f48f8a47fdca90c6b6d1f684e68f37c10c9a0726f345f4ca9df4ca01e2-poppler-26.07.0.tar.xz";
+    md5name = "41c32680160addf5a8dd7a830e4869c01e9f6bee1abb91e44fabd1ba9d7828fb-poppler-26.11.0.tar.xz";
   }
   {
     name = "poppler-data-0.4.12.tar.gz";
@@ -889,18 +889,18 @@
     md5name = "e1a64a87a46b825b88c082e4518161a47aab53c45694964f8ba1df28f7859f89-postgresql-15.19.tar.bz2";
   }
   {
-    name = "Python-3.13.15.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/Python-3.13.15.tar.xz";
-    sha256 = "1e66a7945a48390ee4c2a4268a0e4185884059a13c4aab6d148aa208deea4a76";
+    name = "Python-3.13.18.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/Python-3.13.18.tar.xz";
+    sha256 = "abb0102e6d4ae027509bcb82327d9dd85515b44a3ba8ad538cfc5e9847029f68";
     md5 = "";
-    md5name = "1e66a7945a48390ee4c2a4268a0e4185884059a13c4aab6d148aa208deea4a76-Python-3.13.15.tar.xz";
+    md5name = "abb0102e6d4ae027509bcb82327d9dd85515b44a3ba8ad538cfc5e9847029f68-Python-3.13.18.tar.xz";
   }
   {
-    name = "quickjs-0.16.1-amalgam.zip";
-    url = "https://dev-www.libreoffice.org/src/quickjs-0.16.1-amalgam.zip";
-    sha256 = "153f1940c5f61a59ab62703a6d13cf71ba0b2d2ba597683fe5315f14a64ed782";
+    name = "quickjs-0.18.0-amalgam.zip";
+    url = "https://dev-www.libreoffice.org/src/quickjs-0.18.0-amalgam.zip";
+    sha256 = "6c05066a6b62b483e2ba0f83d7a16688c6958182b214bfd693529434cef84a9e";
     md5 = "";
-    md5name = "153f1940c5f61a59ab62703a6d13cf71ba0b2d2ba597683fe5315f14a64ed782-quickjs-0.16.1-amalgam.zip";
+    md5name = "6c05066a6b62b483e2ba0f83d7a16688c6958182b214bfd693529434cef84a9e-quickjs-0.18.0-amalgam.zip";
   }
   {
     name = "python.3.12.8.nupkg";
@@ -945,11 +945,11 @@
     md5name = "52a65e904d255dbdd97a8b7bb28d6574e14f999eb01416aff004502406d0904d-librevenge-0.0.6.tar.bz2";
   }
   {
-    name = "md4c-release-0.5.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/md4c-release-0.5.3.tar.gz";
-    sha256 = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e";
+    name = "md4c-0.6.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/md4c-0.6.0.tar.gz";
+    sha256 = "4d151298125a81da3b2efa2e0eed8bdb7a9318569804e4fa4d7a2375ab83ef70";
     md5 = "";
-    md5name = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e-md4c-release-0.5.3.tar.gz";
+    md5name = "4d151298125a81da3b2efa2e0eed8bdb7a9318569804e4fa4d7a2375ab83ef70-md4c-0.6.0.tar.gz";
   }
   {
     name = "rhino-1.7.15.1.zip";
@@ -966,11 +966,11 @@
     md5name = "92f613b60126f9068af02c5eb29abef6931e343888f027d87da100ddf2a003a1-skia-m147-ad8ecedbfdef9f4ae4b1e73347b6dd56e6637d38.tar.xz";
   }
   {
-    name = "sqlite-amalgamation-3530400.zip";
-    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3530400.zip";
-    sha256 = "1e71ddf93849c6a6ecf58b827c0692073d2dd7ee40196158068f7b29f422e87d";
+    name = "sqlite-amalgamation-3540100.zip";
+    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3540100.zip";
+    sha256 = "0a9c8e34352dad46006aa82836d5383bff9dc6bc9ce5a60553c05aa30e6ad1f9";
     md5 = "";
-    md5name = "1e71ddf93849c6a6ecf58b827c0692073d2dd7ee40196158068f7b29f422e87d-sqlite-amalgamation-3530400.zip";
+    md5name = "0a9c8e34352dad46006aa82836d5383bff9dc6bc9ce5a60553c05aa30e6ad1f9-sqlite-amalgamation-3540100.zip";
   }
   {
     name = "libstaroffice-0.0.8.tar.xz";
@@ -1029,11 +1029,11 @@
     md5name = "67c02f1b74fda33bcc824a310028c100ce2a84b6e63ade46ae1a3258e867a225-y-crdt-0.23.5.tar.gz";
   }
   {
-    name = "zlib-1.3.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/zlib-1.3.2.tar.xz";
-    sha256 = "d7a0654783a4da529d1bb793b7ad9c3318020af77667bcae35f95d0e42a792f3";
+    name = "zlib-1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/zlib-1.4.tar.xz";
+    sha256 = "4f11c512053d7bab8d9e9b89bde3575add3e4c50a383b42ef6cb837035fc5a7c";
     md5 = "";
-    md5name = "d7a0654783a4da529d1bb793b7ad9c3318020af77667bcae35f95d0e42a792f3-zlib-1.3.2.tar.xz";
+    md5name = "4f11c512053d7bab8d9e9b89bde3575add3e4c50a383b42ef6cb837035fc5a7c-zlib-1.4.tar.xz";
   }
   {
     name = "zstd-1.5.7.tar.gz";
diff --git a/pkgs/applications/office/libreoffice/src-stable/help.nix b/pkgs/applications/office/libreoffice/src-stable/help.nix
index 31a145f1de10..ccdf8201b3b6 100644
--- a/pkgs/applications/office/libreoffice/src-stable/help.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/help.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "0d8fx7n070dn0hh3h6qb9y0k2spcjks1zh3jnj2d1jr7f4dz4hw4";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-help-26.8.0.3.tar.xz";
+  sha256 = "sha256-77gt6ah9qmv9xLOpuxwlVHbyHG/ly4+3vWIX5ggscrg=";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.8.3/libreoffice-help-26.8.3.1.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/main.nix b/pkgs/applications/office/libreoffice/src-stable/main.nix
index 1d4143bd49ec..81385a9ba2c5 100644
--- a/pkgs/applications/office/libreoffice/src-stable/main.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/main.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "154gyq3jmbyygn8d19bw9dphkmvw9yhgy874ficmgaikd4jnw4a2";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-26.8.0.3.tar.xz";
+  sha256 = "sha256-gwBqgTdpiNBKc+qk3PRPbxJ3SoH9djcmQGqDGQWp3ig=";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.8.3/libreoffice-26.8.3.1.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/translations.nix b/pkgs/applications/office/libreoffice/src-stable/translations.nix
index 1e9c94739626..616ed67b20db 100644
--- a/pkgs/applications/office/libreoffice/src-stable/translations.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/translations.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "1942pxl3ifgaddg2yarbml7yb19q8p6v2a0zn0shg102dzy1j56w";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-translations-26.8.0.3.tar.xz";
+  sha256 = "sha256-IsGRoRkH0cRJ8nqiypduAqvdmOr1n4I+z4s1YJv4OPA=";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.8.3/libreoffice-translations-26.8.3.1.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/version.nix b/pkgs/applications/office/libreoffice/src-stable/version.nix
index cb3900ff1b59..0fc0dee78b3f 100644
--- a/pkgs/applications/office/libreoffice/src-stable/version.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/version.nix
@@ -1 +1 @@
-"26.8.0.3"
+"26.8.3.1"
