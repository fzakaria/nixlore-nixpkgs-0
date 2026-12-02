From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-bin-unwrapped: 161.0 -> 161.0.1
Date: Wed, 02 Dec 2026 13:12:58 +0000
Message-ID: <596602.patch.8536ecb33dbf@nixpkgs.nixlore.dev>
In-Reply-To: <596602@nixpkgs.nixlore.dev>
References: <596602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596602/commits/8536ecb33dbf9f62030ab7e103d3475271f8598c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/161.0.1/releasenotes/

(cherry picked from commit 68f12559e38fed190cbd9c9b5c9f605494255139)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index db3245974ed6..2b3d5f6b97d1 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "161.0";
+  version = "161.0.1";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ach/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ach/firefox-161.0.1.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "fb7e0b25e6f6d14227e09b90444cde405dae20b21c3a1c72d2a72e1e34c48843";
+      sha256 = "18f6b34b9c0104636147e197acc4945de7c601cf3c5b6d37c8c2dea7bc335bf1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/af/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/af/firefox-161.0.1.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "4e93b8137e7499df808faf3bde39e3818c04c893819c565584cde047caa15144";
+      sha256 = "b3be756849585f075555ff4c95684c1045f6d78129a5f26f7dd0521f11692f2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/an/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/an/firefox-161.0.1.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "b012345dffe46fcfc3cf9d4b72f93aad461574904c83dc7cbad1365e61ed3112";
+      sha256 = "6f19bc8610213b97c435d9aec340752386604f4534112a523482af2b7e52494b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ar/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ar/firefox-161.0.1.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "6256fe399c7250e6f83d5f1c0b61f2488520f7a6f2de66573bd2d5128c403fe1";
+      sha256 = "0ae71f95369201c784a917eafa9bc72088a8279cc0f9d247744a508b7b2b7dbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ast/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ast/firefox-161.0.1.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "e75b275655e675a933dc66ab04a57b3283fa6b33fda9d1ae3c2c771974fe5a6c";
+      sha256 = "f402d04d13b47901d903ac6d0976cd8becb7ee1610358d82731027cf9aaadfc4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/az/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/az/firefox-161.0.1.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "f1a014c27457ad1bb8660894a6e87b99e9a389e5926302e32fc5ab7358dc31ae";
+      sha256 = "fdf5a4123d3a04c298432d828870011a9d20cfbe18f6a35e447dc1d48c424562";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/be/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/be/firefox-161.0.1.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "acf3ae42c469b5765981594a983454e8a5512a1521188a727004b01d42561d1d";
+      sha256 = "49b6dbf7a1bbacc1bda84e0b11db811eaae5175f25346067b250879684fb894e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/bg/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/bg/firefox-161.0.1.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "160ee33703e24667449b18b21e7a8012dbdb6d186ad6a5238df6d73eb157c69c";
+      sha256 = "09614f80e6b63c71d650052d1e40cbd1cb70ebadf48e808a806917e3b71722e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/bn/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/bn/firefox-161.0.1.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "596a2ed86faab149828c8942a9ba7cb46f89155555d499395359f7574c7eedd1";
+      sha256 = "ce943a035376307b4155d55b473619c13487772cf9ee1543facc51e7e1f28c02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/br/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/br/firefox-161.0.1.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "357451cbac50880cd27f7118dcf6b1f95919a804dea9914dd9d20f43a1c003f8";
+      sha256 = "a23beb7d28a725d94ff8c6952731af52f1997c5321f78f1b776798ffd5ee8a3d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/bs/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/bs/firefox-161.0.1.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "aa024bec5900adf48eac6a717e3a26bdc59902b4203896fad70c349c1505f180";
+      sha256 = "fdbf1f26940365c892b15c9f6d057045f186c7783fe2cb4b99c50c03d77412ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ca-valencia/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ca-valencia/firefox-161.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "6e67208a916477b3b22fe087dc9ba1189bf84a4688623249b69ceeb1d413f52f";
+      sha256 = "d8f6fa89922336a9990761a59140daff4603bd26602f11a0de4c07077066c9f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ca/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ca/firefox-161.0.1.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "e1b76a37f449b89402d500e23b15c6262ffc39d63957f9d282e42f4e05ac682f";
+      sha256 = "d3195f3731c227c7c9e4a875b65c5a802ce00679633fbe764f7cd920a0c231bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/cak/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/cak/firefox-161.0.1.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "b1ad8cc5d3d7cdff08c70da4ced4d2aa8e118e8ed4b3627877f3bb410593b049";
+      sha256 = "402ea0f7f6c7238a34f7f19b6b29b6e86c7c65cea5cd3eee34918cfefb7b58fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/cs/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/cs/firefox-161.0.1.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "15b19d4f52c7831e6e8abd0870e28bf5e95247529df3ad27dac2de883ce2adda";
+      sha256 = "095fa6539cdbfd76420b817f0cef6c78c6c934489c390abafad470b9fd9296a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/cy/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/cy/firefox-161.0.1.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "5ecd3aa543a0ccc99ae2e2cddf46bfde42fd85e1ce4b473b8079e24b3e07e71a";
+      sha256 = "01180edbf43c8d60c852d30ef259df29b3323b8443224cd91231b611d63138e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/da/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/da/firefox-161.0.1.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "6c8573fdb9d055ad7e933be1830e8adb34a15204339a9efcf0380c019caffbcc";
+      sha256 = "88cc017f36eb6e56545a36110c9bddee0502e6fe8faca41bf3fbc63baf4b0cee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/de/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/de/firefox-161.0.1.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "f156149ee72ea7f7e5415d76bc1e012423489733fc98707c35c1b494e009da86";
+      sha256 = "85a9083b17f0afa9be949103801b616a3d330fb0a9aa32fe68b9c0ea7344aa02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/dsb/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/dsb/firefox-161.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "b67013bce9ee9cf494003871450fb0ad5668830bfe82bf683151a3b414687cb1";
+      sha256 = "a0d4fd6bc5e90d90da05117b28a20f0c9ded3bfb67f54b5b0d6df8e2e864b293";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/el/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/el/firefox-161.0.1.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "04027efef19fd3c92c616aa3cce56c44c18b46e8300a81d813b728b7b56f7de0";
+      sha256 = "1b4409f7b91f7ab564644f1f762e94c0bf121544cc479cef770a2d2c0aa23db0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/en-CA/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/en-CA/firefox-161.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "c647d2c56402c13814e00ab237597332826c321cd80fd8c2451420df9556b67f";
+      sha256 = "8046980e0ef94e257ccce189e820f83131400db748c84b264e6076b26a02d9b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/en-GB/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/en-GB/firefox-161.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "c41a30596e3af42dff21deda5e3756ac3c6adc8dfd3a2add0bd3cba5cb170c7b";
+      sha256 = "5e603b87b2a552a91cd3919acd715ddc745ce173dcc6d9c569bb9764a0fd4499";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/en-US/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/en-US/firefox-161.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "3e9b1e5132d7b53b1ad968c7300281e90e6a0ef57d0656b1516202d686d25733";
+      sha256 = "9ea2b36e5d7e5d2b73893d632dee3a74a6d3f35216a2f609b938cb1a8f5f91e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/eo/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/eo/firefox-161.0.1.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "a1cc4696fca0012dd49b2805a92540199c191ef31fc66e0cac028d0a7b1bfff9";
+      sha256 = "ca6371e39a6c9adfccd9c0048fa89b6427314d6d8b17377ac73593425744e55a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-AR/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-AR/firefox-161.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "13af2ebfaea19d0d182c2752d8ab8a033f1603af306d26d3d35607c744b2b40e";
+      sha256 = "f9f08d4a7ce1590f260e54af98993fa0fda544288a197bdc93f7f02afa943802";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-CL/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-CL/firefox-161.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "ff33b2bae960bc7728b949d0f098b362d79eefb81747547f1525988465ae956f";
+      sha256 = "e609b87547cdbeb6e895651abf6f8ae4c59deeb5ecc225507ad684206f821482";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-ES/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-ES/firefox-161.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "44af006edc2df49bf727afa748407427578c7fa96ada1da9768a997fd930ab06";
+      sha256 = "df1b919b35ac17e1bb39cc93c9aa78880c57e1e1a014de51eb35681a813a7fee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-MX/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-MX/firefox-161.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "54788ac0b0ec56e1ec9e1fad4e885f5a1f7b4dcf9f66082b321b4ae80775340e";
+      sha256 = "9efce0551c801ba8e711d1910199561863bc7839dedd1399d2640164c2780fa1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/et/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/et/firefox-161.0.1.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "8a843fbac03881555bba17befc4408cbda8c332182798d36601d7483287ce8c0";
+      sha256 = "0f25a57ba711d2cb8c1a729395683e3b5407ce87e0b9a1116f8bafac9e889c46";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/eu/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/eu/firefox-161.0.1.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "c057d9a472be92b20167bc99e7c6a8092ba6bbfd4162490e19bf9b3dc8d51dda";
+      sha256 = "da78244d5cd68681858c2878490cdd56e79a3b59097353f6fe0c66e558b93ef6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fa/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fa/firefox-161.0.1.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "f024dfec64214336ea9c72e3dbeac22019566dfb903ee688071447c6373cf794";
+      sha256 = "b0d51272293aa1ce689bd9c2f8a5e25a1548cdf321a5c431a42b0b66f637c33a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ff/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ff/firefox-161.0.1.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "f8b5e335cc9c8b2f02dd0b8ef4ebe74ccc8fef2d50a80e5bc0b6fe8582ccf4e8";
+      sha256 = "9d040b65b13a7266e1f7dac61ed3933e4b417cb2bf9ee2c9ed558f0ff02b4e1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fi/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fi/firefox-161.0.1.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "4de3e77e7ae44cabb5fa932613cf9b6e7451782d3d00f684e55bdf9c578786b8";
+      sha256 = "ad9da1ec813c89e20b45fb3889bb7254cc5a769fb0cb64396939a204ed1e0bea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fr/firefox-161.0.1.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "2d1fc53b68c9364e9c8ab90ec391ba890ed480eb8d7242d5df0fe7d7855318cd";
+      sha256 = "0be41efda8eeb88a18142243f29cce70278f8061f0826b03dff5dd0d20539863";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fur/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fur/firefox-161.0.1.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "471504c8a918d07bc376243cfa12d0f82ad44803f7e9e85443a6784ac3f673a8";
+      sha256 = "8ec7ea09466d4f8e11a3533565ba98d42871425976844e28bdc957bf87831ff4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fy-NL/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fy-NL/firefox-161.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "8faa61ef3f89c702b99b064ff74f6420ff2c6acb332b0cb07ee9fc701c3f4d33";
+      sha256 = "873b34bd300a9ddb448ccf3620cbd779b85e284986be8b0a3b7143d3e6f53e53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ga-IE/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ga-IE/firefox-161.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "dcfdd609b1b0aab402277383dc771f4dbf0e9b9a79e2c7d1f0dfa765cbd26779";
+      sha256 = "a686af85ea4458b5bf5b4c286b958bf7ac3eef8a6a25710aaefc7c58bc9ac647";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gd/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gd/firefox-161.0.1.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "e80262d1abab5da466b71ab9ccb2a7393ebd14269779b7c247a192d6bd25cc7c";
+      sha256 = "0c4bf5ffc1085c099d55420841c452c4c377116ddce949fc5b0f5a556e63cce1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gl/firefox-161.0.1.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "c5eb9ca205c9ab04f092d5761748ee142bd08a0124e2e16d290e7a0c0fd0d3bf";
+      sha256 = "7f2be2964f5094e3af1520c53753cc43cf1a99057ef6e47dcd0013f59358a7b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gn/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gn/firefox-161.0.1.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "f3fe561424522b2ed480d8ddebf51bf3db594eaa412efb5d14217eae1578b959";
+      sha256 = "bdd299a5c7e366cd0c998a1f7e912000b60b4b771b8550b60cb2e71284be2846";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gu-IN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gu-IN/firefox-161.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "cba0fc30e027edb2a4d964cdf299360b98c110f58dc791881b3b16264d8d36f0";
+      sha256 = "d3c8a07873bf1b12c148c554a3be6dd01cf1870753f4045e936826ba0047edc8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/he/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/he/firefox-161.0.1.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "fdb09e28cabc78b7b4a5ab16786c559c756368dc91eeae6e6434d92bb5620117";
+      sha256 = "cdc128aedb0ca22745ccdeefaa32c478f0b1910d912b1ef381a5b49300c4217c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hi-IN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hi-IN/firefox-161.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "967677538b77af441434b52ee6c8175fb2f8037554584e5820316dcd9c8dfc1c";
+      sha256 = "63a596ec2cbb2b2aae3c4a9a076af310c898203645429a9003b028272c69af26";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hr/firefox-161.0.1.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "1705d077a85ad6f6c724dbe4af5889d88d7e32635485369b66244cf63a736c17";
+      sha256 = "c4dea3467d0d026628445fc396f6fcdf7577db4a2053ec48e526ef17979fc98a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hsb/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hsb/firefox-161.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "03e7b92662ea4a4c110aad9f9299e22fe6493f5e1fcffa0e4556ce44455bc98d";
+      sha256 = "546704e5a2a3a0022e6edc61166ce9caf27ac0b18c4d24a684f82fe6f7c16a20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hu/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hu/firefox-161.0.1.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "5cad1449e851eb9781944b23bf8db10066cea3d9f49ddd69b41265f9f2573110";
+      sha256 = "57bcb9ca8532f316680b6306824b0e5c045bb905c1d8012eefc1907896a0f491";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hy-AM/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hy-AM/firefox-161.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "08c388ed51474f7fc4c0d873f2e555484e96afb0bf16f53485af01d7eea999bc";
+      sha256 = "11e906b9d646341de402f2563f644d8b98371220a281e4b9cf7ce9e037391cb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ia/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ia/firefox-161.0.1.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "e1eb1de0d2e635959e9fdd32602a9067c25c07cc8f70155e5676cbd4b4116ee7";
+      sha256 = "74966d084ebb87bc01daa35293056bd5ce037f166d0cb7c33a85c32ad59327d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/id/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/id/firefox-161.0.1.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "5ad51bc5374acde5f304710c7f2ee6400f53dc0e9101a2d1363ef0cf256f2d05";
+      sha256 = "79b2fe90b2340bbe7b7d0ec5a6adc2093c951a36a425b5853cf9ed7fb7e5da17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/is/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/is/firefox-161.0.1.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "addbd52915b263b331cc9d58fb662ce4bdd866a82af166473db5fe55a321e2d7";
+      sha256 = "3ec4b6d1e2278204ff6e63331be77b75449a8bc9a964fc4fd156112295f90b34";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/it/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/it/firefox-161.0.1.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "edd41ee82c1842b729fdd12de302295cb79d6f6e3ee58304493e5cce3e0d5f61";
+      sha256 = "bae87c9f11b462641524bc6601530e4167cc5d1666374e9730eaecbfd5cd9e38";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ja/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ja/firefox-161.0.1.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "0e9a8cff37d9a6ad1bc9d7220101fb54e1b2a021790afbd65db5e10785f19736";
+      sha256 = "170f29c44e8f2d4929e7b3e082220860a9753d8848ae42a37aa93856288d34a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ka/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ka/firefox-161.0.1.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "20824f7795c54c44689f31d837a55a60f5a77b41498400314fc6dda2440ebf5d";
+      sha256 = "111aedb6ab4b3736c13e3882994938d5b7160c5ad03a4cff3ca09c707ddb77a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/kab/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/kab/firefox-161.0.1.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "79ffdf1f6bc023d91ccff64696e4a9d6dfb91c5ce024a048d3233e55ee22b074";
+      sha256 = "7ccee3af680944233683e6eecc2996f2dfa2372026504d7836daf9ca7bab7be6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/kk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/kk/firefox-161.0.1.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "1a7b902e121539d03122c9f9069589fe518223e6247657cf44dbdff124985fe1";
+      sha256 = "5b04a7fe84b53eb4ae24408b93eaabccd60dd156a7f419262f5a4ed70cedb69b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/km/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/km/firefox-161.0.1.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "9bea07e7d1b987351762439432d4b2b678972a58c1547027278a3956a22a7a27";
+      sha256 = "8914279cc9dd3e6c1d17ef1b461c12c095215ee7e90c03e13061f8f011957f05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/kn/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/kn/firefox-161.0.1.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "b50fa07d484e96edbcb7040c5c98f050f4679b10b1b09ab01e22302f1a4c8582";
+      sha256 = "ddbb3397ebd50c22df95ee823a374d363b1dd2c63766eae1c29c5d6435b35575";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ko/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ko/firefox-161.0.1.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "7d8d8970cdea7afaf2a98bc6c3dbf0fb6c00a4d498c7e6cdd00d9ca427412724";
+      sha256 = "62d5a124efc6ae705189af193e059256d879bc5cf73fe4b7515616df275559c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/lij/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/lij/firefox-161.0.1.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "a8a45f5cd80d03d9af45257ca7ad0339b559f28a4981c0d37bc26cb24923c95e";
+      sha256 = "4a976e123dbfdf48632102ed12ea56ba3048f74abe3c2ac7a1e1f4a9b6908c7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/lt/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/lt/firefox-161.0.1.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "a424a9c5f4e17460dd84c72cd2f25cbf7ce7f8c5c858282f3865ff42650c76ba";
+      sha256 = "a56aa543c36cfb13d9f99307601b0d24490c59332c22172810252b92dd706904";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/lv/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/lv/firefox-161.0.1.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "1ae78667db1fac015c5fb5c81f13c295a3efb2b3e16151d22f6305f2a1883b0a";
+      sha256 = "2bc33137c170c713b8813b5ad3614f1256acaca76c7b38ec08f02f957ad5b6f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/mk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/mk/firefox-161.0.1.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "6ef8dcf069cce2274f7517540fc894f59c14ea265c43b5c0a4e19e3a6048cb30";
+      sha256 = "51f5a24c46d9d63bc95b2ba1bf0327a27d70d3deb0968a3f8a8adf215326263b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/mr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/mr/firefox-161.0.1.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "81cd6694b446ecc676a81222a78ec3cf54c4aac06613f76cbe9a93bfd06ccec2";
+      sha256 = "1be3ea7503d4e7f700dd48d66e01e7389cc42335543f583c704371dc3338f31b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ms/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ms/firefox-161.0.1.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "323002aaaeb72c83a6a031d2294c668161d848efa8fbbb767b9cc7eb466099b1";
+      sha256 = "15001710a35fb6010a69750e45aa482e93eac5933d31e1bd9dcabdbf442b2aa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/my/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/my/firefox-161.0.1.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "36bc906e66312d243fcf62319ef8c55f186627bb1e01950a7c7a1cc0c7dc8b71";
+      sha256 = "44c248204e2f4625c6923ee1097e1c62a687463aa52d39034275c6559381ba25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/nb-NO/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/nb-NO/firefox-161.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "8d781f40e53bcbb9982f84d0937f0c209e67d6891675d6c8aed3cd29756ef32c";
+      sha256 = "a633198c86d3f05e6813cbe0d98d25475038c277344c833924a98f8d76eb5f5c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ne-NP/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ne-NP/firefox-161.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "d8c8bed4f01bacb2d28f7db9e780fc60fceb2edaddc88e353ccaf0bf0860a10d";
+      sha256 = "b8987227a9aa5c649fd28977e020349115c67b33403611220f97763554380e2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/nl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/nl/firefox-161.0.1.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "34cea97fda251b04f19dd556cd3cea659c9c326ab89f1e352db304b3fb3d1520";
+      sha256 = "a933657a7df7835fd19a5dfabd6fa70a51deb725f87942efef189689566918e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/nn-NO/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/nn-NO/firefox-161.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "da566e08b56a53b63fe90149162f84a472f1cbf798932422b85287143201bd7d";
+      sha256 = "6d16e46cc7efb82c62bde09a7127df7d1f87d0888ff792124b67882d18be9725";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/oc/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/oc/firefox-161.0.1.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "b8959d9afea1806bab810495f64684bf5ecf2233a272f0e268c05be2e96090cb";
+      sha256 = "6cea5e9485a755be9526d9f5cebe088bc682cf5afcd036a0ae5369cbc9cd0052";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pa-IN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pa-IN/firefox-161.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "80ac50f51493de4dea9e3f2a3a55cd0df8eb23bac80aa7246ce09646d6f978e3";
+      sha256 = "c09ed5dbdf103bdf0bcd21fb8500bde1ee026de0b53a6655aecd6a99fa4e6548";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pl/firefox-161.0.1.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "44bfacf83135169589ae4e1a2e7e77d792b66d17c02a3a0449a69b370d509d38";
+      sha256 = "e664e4711b0bb37aecf66f63884481b123b2e611f3c6f0b1b62d4d51040cee08";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pt-BR/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pt-BR/firefox-161.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "1400cecd31a70f7e2a2a7537b246a556f722a7bf20e8ba1291432db8ff994512";
+      sha256 = "896f7b5fd3589ff430c7a54096bf85b452788ff96d4a758dbfcd9041b40274b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pt-PT/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pt-PT/firefox-161.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "d86ca2782a50244cab3eef38f12a0539ec183cea06f832b90ac6fb0ad591ebbc";
+      sha256 = "dbecb429cda2f6007c282299d23f464b2201db2aa5a08cc9ac79c2ea63cc8464";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/rm/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/rm/firefox-161.0.1.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "fe858934ecb117fbcc9f922a9c958c6e21cdd4987d9bcbc78a7aa4a7096cf9f1";
+      sha256 = "30dcfc36d5593a8f63853c10fd496f4716a9644e88c1b9953dbcc551376105af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ro/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ro/firefox-161.0.1.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "b1507aabeab6e6db869c412124d04f103bbfe8699552d14ab917c07e11514f96";
+      sha256 = "7781f4d51290bd099072ce7f4ff93e67b6f292905398950d0086b9cdf6d9501d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ru/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ru/firefox-161.0.1.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "29787dfc497affaec76b6cf8e6408f2a5e2abe885388d58f84efeca2ac6da354";
+      sha256 = "256847d98c4f140154646621d6543c9d5df9fe883fc6d831b22d5bd61a9b327d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sat/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sat/firefox-161.0.1.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "e978315eb5c0a579010d25a63795de747497f34e6f4f404b8ba85243dc106177";
+      sha256 = "6ec0be00b4e261e4f95d0c8916c7e3e6df652685331f2a88c2b062de82cf9690";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sc/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sc/firefox-161.0.1.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "52241a2b1bdfaae49565f63bd9231d61cada9da3549281900642666cce1ff615";
+      sha256 = "6a7734144957be18c87a068bc423371008bfc85b3f1f0638fc1d7ee6959f4400";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sco/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sco/firefox-161.0.1.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "6a654494b2f35cb73b98bc12393f8517ef3b42edb28356a329eb1fc879838e74";
+      sha256 = "2935c2554a78e4d269f28d90471bf2935e830303328cbd3b1fed02cca2c4aeb0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/si/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/si/firefox-161.0.1.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "8df3d544cb361043157babc79e3bd484accd2a620f806d728474a85e498b311d";
+      sha256 = "557f11bbfecf99f618504026d2e1be0179ac55dddd77864eeab1d8a1c524e5b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sk/firefox-161.0.1.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "2fc0669c403c5781819b4fdcfbbb58e1ac6df70c5b9b2227fd9eb8170a1d7346";
+      sha256 = "5d798727f729e579f52d048f94aef64264c1f0c6038fbfab31a522f5835847e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/skr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/skr/firefox-161.0.1.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "56eb6fb5c917c1021801215a995efdc8968dc9eff4b9f5cfd10caab1821e2314";
+      sha256 = "03658984af551d8cae7c9e658a5d6ae9ac1099ed74da93e8e5b57f9ed18f047f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sl/firefox-161.0.1.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "cd06c424bb2b4d374c148f384c6b88b1993ccaf2a6515c8758996c9d4a1ad65d";
+      sha256 = "fc7eaec892b6247a861291ce490dcefe8c7a366135539496b5ea2cb9501957aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/son/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/son/firefox-161.0.1.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "798811866e3d7b2a0555fd47f882e561b54bb2931399eb3cdcc68a4c689e8369";
+      sha256 = "0563634ac245fd7566b311bf6eb907a1d4fd6508fbe7c6f85fa07a7bbfa01746";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sq/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sq/firefox-161.0.1.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "693c0cfdeb2b66cd5244d8498cf9f5d50e0387ade40289b2f897607551162c0f";
+      sha256 = "7e84c84321f037424469b93b02428facc1272d912b23f171eaf23911054ccae9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sr/firefox-161.0.1.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "86e9df6b833ee8d5ceabf23fb49b4e6022e383c0e1a37e71ae02452d938d2325";
+      sha256 = "d67f7a10245e509f3b78eae9601f5a75c4711074aeb3885a31c760d82936a710";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sv-SE/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sv-SE/firefox-161.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "522023ccb2dd4bc097df6517c8c91cd3a2c9d70417e852ce93e34fa3e505af6a";
+      sha256 = "80427225421ca5486c247c0e1a370f9a12d9a628d0fba7083109d53bf728eaca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/szl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/szl/firefox-161.0.1.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "c33cdb7c6ba7bf5d44c2c738890e554b6638e5574ea0631d68c411e607e80a0c";
+      sha256 = "4b2b1e67a083173d59c678ca22dee0f58e0e311572c3e97d00c7c5d08e1c6a40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ta/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ta/firefox-161.0.1.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "2e15689dc3c39566a82498ce159cfba108a77dfeb08a25d3f8897f6e23cdbbfb";
+      sha256 = "a5348bc9c86082f835f70129e318870025f5556a417a10aea84736f945e39296";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/te/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/te/firefox-161.0.1.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "a3b2b78f0a14fec96aa69569ef755cf496accb03ad8d64641715676a171fd653";
+      sha256 = "456e2f3e5fae0054ef469566086bc545130a4bd9d5211286672c35721ac7b3ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/tg/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/tg/firefox-161.0.1.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "d2fdf5d3b5fb51d13e0f196afae7d6a4dd7584ed3525abd08b29746a2df60192";
+      sha256 = "db7d1dc1672a726b9905d5f5a509cd013d2e99ae6f4db4ae068b380f46a2f364";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/th/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/th/firefox-161.0.1.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "7549ce1c70343237e253344131100e174086bf9cb1d3a7b78ff9667c0650ba71";
+      sha256 = "c77091661a6188e1531f796cc7cd9f1d1816e6c0df2c6536db1473bab7e5b20c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/tl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/tl/firefox-161.0.1.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "73a328e0cba6d91beab27aada9c56e63da26cff197669b4a11af6c5342f4076a";
+      sha256 = "0077f230d58dfcae90e07db3aae317d731e905ade503da2f21949d74f4d44bf3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/tr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/tr/firefox-161.0.1.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "be32115ea92f759f58cdedf4de1e4516b336f79d7e6eb95ad738d29e9c8a681d";
+      sha256 = "41ab7f93b4ed74a496d5a4bb66b3cc3b110b4405a638fcea1a7c4fee1d1722f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/trs/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/trs/firefox-161.0.1.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "873ac49e4b43ed24daa3ded57bb38aab67b526bf7edb54325113592ad057fed0";
+      sha256 = "2151a2c83ea5d2d77f06dd31a9e7fb43309d88d298f64fb3e50ae439306efe8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/uk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/uk/firefox-161.0.1.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "a62b045ec20ad00d56f685c13d42f5b7913e3a2dc5fd09ecef21fa8e7b8d5bff";
+      sha256 = "d9eec6f9e7b454bb870c8d20752d95d4408164f0ffd34ebbaee699c454b6e741";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ur/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ur/firefox-161.0.1.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "b024b02230c5ab31f0e53919013084360f3998c6bf7784f304e2760cc6216bfb";
+      sha256 = "20478fb563cbcada43e78c8d88806c3cc14d40130ced57c79789b933df44b138";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/uz/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/uz/firefox-161.0.1.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "e1d8a4ab836321b178738eff7d3c0675c9868b943c9f1dc25d76caafa01ee35b";
+      sha256 = "8408b62b440774d75adc0aa7e395375381b6fa588a23576398fea3e320a62718";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/vi/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/vi/firefox-161.0.1.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "1e15ef19942f96ae83ff93bfdf5e4aace9715e731b2762812e4bb916c8dfd8aa";
+      sha256 = "fded5ce6e78b5b538ca4d9bde0a9c6be57d41e01c31cb20d952623d3119474d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/xh/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/xh/firefox-161.0.1.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "850839f7991f1e5e6d30304c17c4c2329ec362b8d09e925e342dac8452d3e93b";
+      sha256 = "0a76c3a17327787a8ec83686234cc506a595400b1ce2bad13a81ade3120a51c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/zh-CN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/zh-CN/firefox-161.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "c4671c26b5f9e639f7365fcc884f1a0d82fb6baa7daf9ac84888361c24baf9d3";
+      sha256 = "50ea2873469999c7e5a4d1d93f8785c1a3cf98a6a922672f690a52bc3cd3b618";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/zh-TW/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/zh-TW/firefox-161.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "f6bce549c437b68c36d4c3530c3c5d69cf09fd1a0950349376856120aba9574a";
+      sha256 = "e7b10948ef478f1b9e38f739032c4c7de18193b03ae807c92958766c2c2f6ac2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ach/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ach/firefox-161.0.1.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "a7be3d7e8c27e7ac939046d122c8dcaa3ac9721dd8009a964353cb0422d16a61";
+      sha256 = "24f09d58aed1808c7aa9366b581b2d19693f25370c87fe234bdbaa450e11e0ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/af/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/af/firefox-161.0.1.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "9b62b64f1d0798023d3f14c6e1bdbc37b0fe3ce8d52af60f3f987c461df010fe";
+      sha256 = "171e8f6e43976caca0d2eadc1a8d00f16460f389f1ae7a3568c718de2eaefe18";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/an/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/an/firefox-161.0.1.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "cce702a600233505ef471fb39e0b7d7fd72ed8e4e621cf6092b988cb44e986a9";
+      sha256 = "48500f3a2680b9aff667ec1a3e06ed9cd1568504814434b0e3bb5d7c40a64618";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ar/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ar/firefox-161.0.1.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "6b1d0d7180391e76fb50d7437b4f12d24d9d42c86f87d2f1bacc4529ce8015bf";
+      sha256 = "b74d6bacdb235789264d52ef10cc46a2ae7c680f771b86e4a5a1ffbbd91fcd2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ast/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ast/firefox-161.0.1.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "67527a1d937bb15bd4bf8167a7ea208832db86640e86a070a1ee2ee17c419ecd";
+      sha256 = "0280d86cf51bbbb02be16b7f2099d2c0f04e294bdca1bcd6af896a930098c8c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/az/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/az/firefox-161.0.1.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "2f73cd3bbfe92f5343038586f5c71533b5cd0db8d870954a8f7f4e78744b5ee8";
+      sha256 = "3ba0728f891405de43dfe6d1ad9fc097f0b6a329ee199b68d1a97ba82f07be03";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/be/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/be/firefox-161.0.1.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "15541d149a1add303a06efbfc09cf7e344dbc18625f7ffa8b47e6610a1b405c2";
+      sha256 = "52d08d0f15fd18b41aa9d5abc4d58d37600bf4b90bb6854168bab0e5c04044a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/bg/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/bg/firefox-161.0.1.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "eb2c03a9f730f45e8f69a74b96d87d5c214c04c585161d2c278434286021377d";
+      sha256 = "e98c630c349025600ddd46e7a1ea140c5787684a2e39b3d4158837145996ff53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/bn/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/bn/firefox-161.0.1.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "125079bda56b73fb365cd2ddcc1758fb9d90dbd69bfb011f2c9ef435623c302d";
+      sha256 = "40c87d083d3c73b9b7b71e4f3ac5f50125de73a5ec4b1db999ec6b894add797a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/br/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/br/firefox-161.0.1.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "e3be1deb6f4202357299338e96d8c8424ad3a5017ad2dc2d50e407bfc17ce034";
+      sha256 = "2417166a0aab7f54cb2851bf24ddb7f882f9bb61800454ffed70e1cc1f89154c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/bs/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/bs/firefox-161.0.1.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "550d53e3f2a3ae92235675feab1c099d80672235cb6f72d3d3c2f7de3ad1b86e";
+      sha256 = "da9d72162f4f6538634b90c3b14afeeaf4deaed2cdb4355d7694fa9029a13aaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ca-valencia/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ca-valencia/firefox-161.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "e85073b43d2726cd7c7cbb47f6c630ea1d57650cf71f0d734d4cdec1ee3a8959";
+      sha256 = "2e0dd6093b3f12610801e285af341ea7fd6a7e71aeaa7dfa9d7d7558098fb8cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ca/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ca/firefox-161.0.1.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "dfde7215ecd27a125fb9d360785b1500c02805bcec9eeac5fd0a472bb37e6e9d";
+      sha256 = "7cc480cb4d77d5ef8e91edefa81ceb290b75f6f93338dc254f6ed7428daf04a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/cak/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/cak/firefox-161.0.1.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "321961c9173e42c01332a2a4fae77d6d6c1afad3f18260d7e1a66e95058ba737";
+      sha256 = "4df8805b7fe3819ac063ad9be9443ef77cd355dba80dc2b3f92d96fbeadb2e4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/cs/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/cs/firefox-161.0.1.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "d0298d1f4581515618fc153c4eabacff1ecc08b2de6aaa3de4d13ed4d479a46a";
+      sha256 = "0cefbbb7a9ea7055fa4681f1f4442d7e6e2bac66e4f96bbd30c82d0d1c7f7d81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/cy/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/cy/firefox-161.0.1.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "009cf2800fd9029672c8bf7348144815226f99251c41fe16f15fc997db286770";
+      sha256 = "1bea1e38a907bfead26ddab6a9f045582c992008cc72d02df2ff76537f80d584";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/da/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/da/firefox-161.0.1.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "3e26dfb9120245bcdd6a4c2e4008c06152178d79863eef55278557c55d7d4935";
+      sha256 = "88e6e5fe66a1299a254e1936c4b925692d37542737d19cbd3fe9fe0206fa91a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/de/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/de/firefox-161.0.1.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "37e6cb4a99000b3bfbeb4564819c470dea8d3b0292687d431d3f067e949d5c7c";
+      sha256 = "4e8492f23265a85d217db330357239a7c2535fe0b512e8b7ca82266738429399";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/dsb/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/dsb/firefox-161.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "b6beefb2258efc6cd4dbe1d1ea987cadd3a98362b80c7b891a19f6cdf49e99f8";
+      sha256 = "1652745c24fb23f68db81a3ae9a531314cecbcbf8c24622467c5d9ff26a57e7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/el/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/el/firefox-161.0.1.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "fb6c087ea9b68193085c691c2d926441bbd42460b70108d6cf3af57018a931f1";
+      sha256 = "d9935d82ea0ac6a16d848d5327d71764871f860233828ad7cc670d41411ae508";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/en-CA/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/en-CA/firefox-161.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "2834dca01f89c12ccb145097164905dc6cc71880f322c3c20ba9a6b739a5a869";
+      sha256 = "aec65db88bcca1af5dff16bed11c4c2d0643d9bb733379843bb8d372ebee5fcf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/en-GB/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/en-GB/firefox-161.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "9970379942a459929293da41b76923c19a7a9c7f502b7492e2e8e1a93a2f002d";
+      sha256 = "5f930770aaac7327fbbc162b8602f91471cfdf1727e9d0e7758ebe8b2cdef1a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/en-US/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/en-US/firefox-161.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "b3c2992292efc4a2f7ab6abe2de0ba6e15a482d41813e469c255a2528cacf10a";
+      sha256 = "8823be72d0b519f73061d3010728d6eaf2be49ab5c28b310c59cd9efbd391a6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/eo/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/eo/firefox-161.0.1.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "45503dae4a0ec6fb044b5ed088b65b7890db6f1db81ce6705dc1ae7ece005b7b";
+      sha256 = "20af6bf6f624cb8e9a88e964f11c22219c52e53e74322e80f429673a02e72bc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-AR/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-AR/firefox-161.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "3b147f0917a09dea06b7a9b2623bde17c6b676801307b0f579c9d4a1ae288fd5";
+      sha256 = "0ae8a16c727fb437fefbcb8763a0c0caa247a6bf4f858cdfac7214efaa7c04a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-CL/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-CL/firefox-161.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "ad6cb2fa0f72c49a1ae437c51daa10883837a7a4bf21bbf4caca373199e623d7";
+      sha256 = "0f6de016d9c6e7b761c6713d26b5bd73297a9638cb414398c7379c1d38d25bc7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-ES/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-ES/firefox-161.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "a93473dd5aba8e8303be7becf80a6ac07a6fbb0e90a610ddbf0b051b058b2c4b";
+      sha256 = "319a201b95a18e0a5cbcf5a06493b6644343afc8ef94b9b3c97a0b78f0c811ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-MX/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-MX/firefox-161.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "96f55fbe18e29f0d78be0f82a77c18b6e966ee372378483773c42508497140c5";
+      sha256 = "fffd37d6f383db1419e83885f7587fb5e42b475ab31299523c0e4a62d269c775";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/et/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/et/firefox-161.0.1.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "c87f82659e72fb5e5cb91e670d46fca1eb5235119a41b9873f82b2e627e0adfc";
+      sha256 = "a4bc94242217fba38c6c68d4e0a1a8c19d07e3d8f50a6ed5ae40f3172e106063";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/eu/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/eu/firefox-161.0.1.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "cd99818510d2c23d02b175727ffa6b9954ba2e84fbf66eeb2bec75313f497bf9";
+      sha256 = "b961d9ece2506924b6e485e20bd697e6ee93dd80d8e830ac6fbd0161b5e3ddae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fa/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fa/firefox-161.0.1.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "3145706847c94a101f7433aed8b64733c0b83f85be3be64c08456f8fe42649c7";
+      sha256 = "e5bb2352c5cee076fa121099a840b918e3b40f86ee40315b9b16bb65df1dcdd7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ff/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ff/firefox-161.0.1.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "a5da3d66a186bc648f6e96ef0bc9931d5e367e93bad67f017bb841248e29cbf2";
+      sha256 = "998ab823686738b0e0183d1e1c2a0e824222bef6b0d3594add3b4ee4050a01af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fi/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fi/firefox-161.0.1.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "7dd538df4648a80a8c519e89222c5a02b9f16de89775b8714b5f16a2ee9bb2d0";
+      sha256 = "7a5553578f0ffd7952813a7a2d8a4da46b7eedced055e7e88cad13c4a9776b77";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fr/firefox-161.0.1.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "adab8c54fda5cecb6a85c649372eade31e1e253eba4cc1a4e19e5f94b03a45d2";
+      sha256 = "1c0ed853666321a7ef27e269f2d327ac62f62d1a0c42b094a092642b93ec8043";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fur/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fur/firefox-161.0.1.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "3bbff46116bb4ffdd0d2f20c42912b0afc5bb2f2278e577967491430fc44c418";
+      sha256 = "698ae3d20bddf1be289f61a23a8b2c54c76e7a92e1a8483147f20de3deb175bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fy-NL/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fy-NL/firefox-161.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "3be46198cfc327e0a2d81c3ceb2e5e46e30d158df7576a0122dc36b4aa2dac58";
+      sha256 = "6d46f3c23443d347eba921e5c45a3e96a77ae30a8d9948210179304db29421da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ga-IE/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ga-IE/firefox-161.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "144f99c8e052780b85366aa591725a5e1370d73f260ee6bdd83567bd40e8e80d";
+      sha256 = "87b2f8157f89da005a3c7b2b366671c425553c5fb80821b02460bdb8685078dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gd/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gd/firefox-161.0.1.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "8be0e25173bdc1f82e5f5a02d9c84e2b9c39bc8ef2b31502340fafb8c641f186";
+      sha256 = "3e8f9f7ef45840b6ea8ab937d4667c0c6f7e1102d876513f5190a01092dc40a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gl/firefox-161.0.1.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "833d71da61a9a8899dd80961bbc916a814a24ab0b0e182b7ae4ab903aa153a87";
+      sha256 = "0f817c687ba158e058256877ebe5922aea29c9ed48899b4dced0bc96e2759e36";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gn/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gn/firefox-161.0.1.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "f02144543fa5127edb9be1580e07ac9dfd43958ff5cab2e9423f52e652092883";
+      sha256 = "fc9905ce8a8b7133f4d71aa0e2bbd751be29f642af164b00d6a22e4f0ff85353";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gu-IN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gu-IN/firefox-161.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "023be94bc8045cd9ae417cf7ca805cd9c75a52fa0c145e2052a7296886fdf6fa";
+      sha256 = "5e80762a57de876a09434353266954fcacc10152aa4d8be469cb909ab70ec427";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/he/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/he/firefox-161.0.1.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "abe8ee5d243cf6fd911817bf033835da448c7be07c7a96e6d16ad7c85559cffe";
+      sha256 = "ebf314ae16d453ba500506ebb98ae937727d0bf793744b95e36b05395865ae0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hi-IN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hi-IN/firefox-161.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "05986e88a18ed987ffc49ca7a3ba8b2b992f866de19ddf89edb517fa26c49a8e";
+      sha256 = "13fb9e3a1a96fb23bf0b82492b747cdf78e414e7c9faa98328514357cab7d5c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hr/firefox-161.0.1.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "b4102949ad3d1716ba4f3e52e7e212553bad20171574af48f4ab6ceecac074bb";
+      sha256 = "db082de591753b228360b5e89064eb52941cda06ae28223cf672a9e5ae0a4599";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hsb/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hsb/firefox-161.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "d95306c3174dbe83029cd1fe1d63af3bee7f6d79717f9fe2ca735fddeed83f31";
+      sha256 = "1108ac3f16b9f9be56cafd221226ee93dd560e53636a55ed08fb73baa087a212";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hu/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hu/firefox-161.0.1.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "d881cb072854a12689715b6f589f06abc940189072ae37d9634a6d541788d051";
+      sha256 = "be075819e68a1e78e5730e0f986fa40d396a9f5bbf7ca5ad95082c7492e8b5d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hy-AM/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hy-AM/firefox-161.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "6ae4ee2d881fb15eb3d58c944d42e063e0b1d622dc0819e326cbcba65107b92c";
+      sha256 = "b1b6002cbc1118d10e4c0f3e2fb9ded7c2daf4b138e80e243628ae940f9abaa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ia/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ia/firefox-161.0.1.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "ef3668237d7a07ed0fd8ef9d354391ffe48b8fb0bfec2e07f7e93f317e7761e7";
+      sha256 = "4d9b871bda073fd3a6575579121940d8fa60ea39a4ab2266f9978e368eb07e17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/id/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/id/firefox-161.0.1.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "89a3d9f2976b6956d385ba1385482ead4a3c0246869f671beeb2ece4c03ce521";
+      sha256 = "27ad1a513426beb6f4cb8312bbecb757fc5b1819df81118183838e82683c1911";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/is/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/is/firefox-161.0.1.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "fb720a67eec9d4b1ec8b99d1a000551caca027024970ec05c60dda76371a3f07";
+      sha256 = "768da1bae31386ef8f4f22aeac9bcb7f6888fd160036f50e5025fcaaf3b745aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/it/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/it/firefox-161.0.1.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "ced9eec792b1c0b5257bbf1dac67006531032e54e34f2e9c003c480b33471706";
+      sha256 = "2f805da96be6fef55daf2719da862bc202bd911347e7da8679100b81ff037a57";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ja/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ja/firefox-161.0.1.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "fb8af9d1da86e617dff0fd3a6a7e3970e154a1e54f6cdcff9c701a3c417d35bd";
+      sha256 = "782a610f5f0881fa65f05627db8795c3b7be82514ee8de666b8e09d5539b2b85";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ka/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ka/firefox-161.0.1.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "1767c5096e09d36ead3fb01793e43a051b0770a427d6e88ed00a2cf7353a8b53";
+      sha256 = "6bf6c994fb1170a70483a6cc0949cbb0b5d94e0a8837be68efaa13ecdf6b50e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/kab/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/kab/firefox-161.0.1.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "0b9a1738dc78e11cedeb4ced895353289cfa43d3e726185b8a8c6a52c8ee7cb4";
+      sha256 = "5d0edf4ea37f6fac8ead8ea3076487776a4b14731b1bcc06e15983101746c4d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/kk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/kk/firefox-161.0.1.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "215c515cf4e859e1dd6e3f45fe179fd146ec5b3464e71bf0909153f30168bd92";
+      sha256 = "f2d5288d69efcec9d673976746891ef35493d145ed4f91612b2bd6f2605cbac9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/km/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/km/firefox-161.0.1.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "97588ca14f8cdb2bc449184a137e09b3853d6fdafb58af7701593b5c5bf5a038";
+      sha256 = "5f82b8eb081529678baba0c8a13f92e7422c3b9395511fab18fd3c7845482a1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/kn/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/kn/firefox-161.0.1.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "705800a3a863fb7cf54bfbf5e252201a33ed2460cf8dc9293fb21ab5f5c0c5ff";
+      sha256 = "e1477ac90581fd8971f3f7d655312d792c3682020dbc4626f330d4ea9385354f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ko/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ko/firefox-161.0.1.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "945eb9a278f3e55a3b620a8db540b7e7000982b435b569baa0f3436ef794e831";
+      sha256 = "6ba743027110bf4ff016d2ccbb68724620301864b818627b4d13dbc880b3e0f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/lij/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/lij/firefox-161.0.1.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "ccb7988483eda7d0603977e0e66c741fa96fc48558c46c43ec4f48881c1c0fd2";
+      sha256 = "d156316e92403d4badfd509dc664e6bdff54c38633c64a6a1f61af26f61ac600";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/lt/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/lt/firefox-161.0.1.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "7e8e10f4ae52996e3ccbfbd5676302e470fa877bc058081776d1575c213683f6";
+      sha256 = "d0f1cf2c0aa077578d613c912f841001d57bc851e2c3d129b97172c6afaf4389";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/lv/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/lv/firefox-161.0.1.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "f9ae3ad25911e70144041eaa809a79f2815e8281b49a94227c2e3bf36327dbf7";
+      sha256 = "bf682617e14d699d5647d61ce7915a97ad336a822c7d1c57e2decd057d85d248";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/mk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/mk/firefox-161.0.1.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "9999428e3a361797fddea2c552f5d47eeff881c0368e88439555496d24031819";
+      sha256 = "7c9ec2644b8b43c2950e0d5151f638a05430cc86c41bf815153e6f15c75ee759";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/mr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/mr/firefox-161.0.1.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "36b6a0446c0800985d2f4725db1191d57ea5997557e843d47ebf667ea1e12b49";
+      sha256 = "19f081714d7065ec1b1f4d0eaab4cf88693445a9b5c59794e8ea61f3acd6c6be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ms/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ms/firefox-161.0.1.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "1c0116a87e11290bee9b2bd0e8b58873f5d5d33bbaed7a3a1aa212b74f99378d";
+      sha256 = "5f69dd53e573debf33d070b956eeed6201f1e74c7a3020c7536a3fe1935f674f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/my/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/my/firefox-161.0.1.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "5a7e3a614b08c440f8635dda053a253cc20ef2331580497180ddc92e91a5f06f";
+      sha256 = "615f2ddd837d20ae09c52effec01a05a968bdf5a2ae953cb25f153dff0cf611a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/nb-NO/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/nb-NO/firefox-161.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "f47886b2900ae683425abd21b7d8aeb15d8930061384b4ee8ef9cb07f54d8b17";
+      sha256 = "8d98b8c0e9f63629dc7fbb01b177a74059b081ab805bca14a6f97e6d9811400d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ne-NP/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ne-NP/firefox-161.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "4fd025ed554be68f8371d49ee410b187fc78208e8d62390a93472b2ec72ef866";
+      sha256 = "be7e696f371dfa60070faab39ac334ad33271bb5b493547ec284a0eb1e51359e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/nl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/nl/firefox-161.0.1.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "1460322d3c6faaf6e046a998d54e5c10b0f42220d001137892fa222f697df0bd";
+      sha256 = "3c2c57efc87012b8765215dab2fd63ee322546b6e0bd0c2c628fb1e3dd6f7174";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/nn-NO/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/nn-NO/firefox-161.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "e0f8f4cbeea4445a91b0c4596f932b9d5719afa5887b537252657427588e49cb";
+      sha256 = "f8e06bd5e0120af40f77778f1e6b7cdeb8dee7383ff9e7d4f2b7c001937f402b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/oc/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/oc/firefox-161.0.1.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "deeb1117d3b3addf6e62d0e2c30fa3217e5c2c8f0c270a631cbd9ce782538a64";
+      sha256 = "a76c8b22658c8cd961f2f1e4b5dd7a564be8fb286dd43658ac4e6a114bd9d4f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pa-IN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pa-IN/firefox-161.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "9d4f829f5ad91704c09281ca58c68e7e5ecfda045582ef0ff11b34152d279e17";
+      sha256 = "f15183c4a2e7d3d5bf46b1c96bd1f4f0ad04b97a3d94798ddda84d3c19ee438b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pl/firefox-161.0.1.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "87f37e96f35f89410eccea750e88970e1bd491beb596b76421c8949890129922";
+      sha256 = "ac6184a519a758151110a5bbaef4300e97f8ba8b9f445f1500e21d28aabaf7d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pt-BR/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pt-BR/firefox-161.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "7528f61610a70f3c47a3337da7b95138e7d2d9dc03cf37e4bb7cf47d09bfc439";
+      sha256 = "e3d3ce7f2e9288e1587f92238dbc04a5a392a604735126036c8dcaf8c8e42743";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pt-PT/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pt-PT/firefox-161.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "580b0fe99d918126fa9dd7416837c28800054c21757b80816b5d0ce1811f8e2a";
+      sha256 = "d66027ce843b5417ec384e4c7cc2ac229729fef45ef363b7297210e106af13ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/rm/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/rm/firefox-161.0.1.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "5d5365cc25cc5f706a32465b0fb79bd8ee8cce8550c8996a5afb415b36815705";
+      sha256 = "12980e43e0bd0593d9adb5634511f1cea5fa5e2ef3df7b0ef0ab05944452328c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ro/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ro/firefox-161.0.1.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "622d7f6096f9557a07027de38f9a2442293c4d4aaf9ed550926a2489648b7ed4";
+      sha256 = "492c67ad06ace5e74353b950b8eccde363c14813ad0206eb22d6433e00c6b61d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ru/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ru/firefox-161.0.1.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "798c670864e32488de2c3c05b002a76b1d55d01c3a3676fe9a91ea5371c6ea30";
+      sha256 = "a89caed8642747d8673deba156f6c53bff6dfa77c103549927172e12b5f79e69";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sat/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sat/firefox-161.0.1.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "4718bc7d585d5dff2688b2e60ed5f2f8c6d513ed952cb526c8599da2489294d7";
+      sha256 = "2dce80a919fa6d889fa9680bb3894359e254c1e2e61e6789dbb93f3c795f86df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sc/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sc/firefox-161.0.1.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "fe4e6fa262a5902f16fefe618932b6cc6a6fd6a4d22b487dd1645b5a8c0ff401";
+      sha256 = "6653fdfd2563635460ac3dac4517b151d3f6fe8b27e32c55065c31d4077d22d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sco/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sco/firefox-161.0.1.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "bfaabcf0fbcbe5d1e1b501c6cb967c4d7d67b315a2d652f86f21192f1f82f81c";
+      sha256 = "b5d1c73ad24ca2af818f0fa5303d8ae06271f638d7f660f5b11678f42878ab83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/si/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/si/firefox-161.0.1.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "307cdb5bbd510dd583253364db1bbdc8bd504e5eb7e0e85126fda476099e7cd1";
+      sha256 = "d0dc406173bad16f339a3228ef7135d15db17baf8130c145f6cb76eac7284c18";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sk/firefox-161.0.1.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "55872deebc07f7417f8880d2e43e46111844332843f2a49255358c7c90989be7";
+      sha256 = "a8644af8e915c3d5dc08bdb0e438e03100a29f3ee1f5e9f034a0ef2c35d1f5dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/skr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/skr/firefox-161.0.1.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "4cbd076e9f8b6af08d332ebf1a23f6a036c319198fe2c58118e0c5523671e66d";
+      sha256 = "df01f7ef949cae5b523ebf8c51c5bbc51c2a3495bcf908cc261ee6c6ed18f4cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sl/firefox-161.0.1.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "aa6b5972168b8ca46c3d788667b477beaa74d943399d0e271fa40b7726fbd0b3";
+      sha256 = "010d347145e6a98c33a7af8e96faa495981d175efe7136b793d38e384fff3517";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/son/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/son/firefox-161.0.1.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "87bdc0fd58cc24c739efd34aa46d1aca9455efc4434d54ab7367ea677be6e7f4";
+      sha256 = "0f5418d53e830e1d5468705808b1710213cb35f891b2d16295eddab8a2a98e7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sq/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sq/firefox-161.0.1.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "d7d0fb34ff81898eb3bbcf967a59a47d6cd1be1544310786e0afafe8dc833db3";
+      sha256 = "7f608a4bd46709fad83684e77d275549819d1fd4912b575b04f376eda6b774f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sr/firefox-161.0.1.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "59c984c630bc49ca75634f6cbc917af31203a4129cf0de7eedc54a7e7fe113aa";
+      sha256 = "faac85801b063947644e7e2303b8a1626c50d7a57b1eb10c03fbb080764eb55f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sv-SE/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sv-SE/firefox-161.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "5d2a9c805a29c2d88fa623b2d544fb0caf08fc41a8cd59a3f64b4c7ca96b329b";
+      sha256 = "6bbeb8a46f5c01bfbbf80159dd70f58bbb0eb89b90ebc75ea443fe79165a2480";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/szl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/szl/firefox-161.0.1.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "08d1b35406c1a890095c30100ead51cfe1d7e527a69b8d9a9d89310c2013008d";
+      sha256 = "a55dcebc8aea1c29fb3b3c8d47d23cd74ba1de2edc1c56620c8dd8ebe99a6f8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ta/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ta/firefox-161.0.1.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "b138f3ebe4f52744b10446914bfe101c2337dbf515a97a60be1ea37c2cce31bd";
+      sha256 = "bb232f346ae6b01230aa527ea0959f8a4b6a8a26850967babac39350d859fe7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/te/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/te/firefox-161.0.1.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "3feb2d9f53596e09f6f690876848ffff8422f39132889819fab06168b3fca853";
+      sha256 = "3efb62073191bcf0988733d25728c77883a1cdf24584b584db9db585b2ab90fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/tg/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/tg/firefox-161.0.1.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "1f27695558f3f6744a129d32f639047693ce5634bf1e8033c20fe10167d17fb1";
+      sha256 = "dba3b5a6e95c52c5c80c2887eb8525efa348f1b4ae42dbc2079033f172ce1c9e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/th/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/th/firefox-161.0.1.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "79a22eebbff4fc66c00a06875e1156522a3581ce57cfa4f00f6a4502ea97adcc";
+      sha256 = "d7be9c00fc4cbe5055c1dc04fcc77220fed43d706b8832f2d84b33847ec1ee45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/tl/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/tl/firefox-161.0.1.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "35726ff63fb86ed9f1ba3ff988d90c783727e4a7eee057990e8704779ded55cb";
+      sha256 = "3f9ff53ebe828c5d45ed389ac0555593c6d6267e06aed55d58ac9928945bc44b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/tr/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/tr/firefox-161.0.1.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "b5ee82b37422343ed13d13c137c3024d76d7e5ffb52e966fecadac8463961422";
+      sha256 = "b2c3ce1adb2b852202541473af690b076f5770f0a9af680bbde225cc92700455";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/trs/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/trs/firefox-161.0.1.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "dbf1e972764ceda1cc6980a90c2c1d07ef1482a6e5ba856c6fd7f25fab124de7";
+      sha256 = "5e243883dc75b35224c5bab9d9162005115cc81d8bfcaa19248b2fe2f3679eff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/uk/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/uk/firefox-161.0.1.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "1854003cb0b83b2344a009996120843b624fe4bb5346545146bcf806fafd7873";
+      sha256 = "890afec90acc415c68e6de8e8b8d7419f16a8c14df9afc7723ecbf0e3c0d5c1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ur/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ur/firefox-161.0.1.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "555bd7b6e7fe8805a8bbf047625e339dea06b0d63e479dccb086ef55120480fc";
+      sha256 = "36a219e3dd3796ec1e58d23451b721e33e2f697cec5385d33bdac5aaa12f583d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/uz/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/uz/firefox-161.0.1.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "9a446884104743c1da62ae39d38644aad2637289ea5c81f583793b4191bd15ac";
+      sha256 = "eb5884c8dbbb121689ea677cf22a0c2928836672cfdc6e61b44b7547e8aa94e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/vi/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/vi/firefox-161.0.1.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "c38296b960acbaa71b597d7f0eb9cfbc1a555aa08c3ee24c29b9cb283fe21ed4";
+      sha256 = "8399e8cba1233299433259f7f866a14f6a87656328db4dc47ee85613b099072e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/xh/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/xh/firefox-161.0.1.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "a29421a07a4f2e8eb8ab3ec73f4f75325b935cf974a16e8a2c5c07573d4a0924";
+      sha256 = "dec05c72e07cfcaa48a4d8bfe9b2145c05143fe7705cdf4442c6216d5019d6d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/zh-CN/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/zh-CN/firefox-161.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "5fe65ed24bf02d0a46a78a814548da8e7f6340eecf410ff4607bbd3f0e4a5096";
+      sha256 = "0c9bf23468c6f328a82fa42130593818077ff8e5cae370fa91087c72f010c120";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/zh-TW/firefox-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/zh-TW/firefox-161.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "6c6f2ef70b534eb1b91c7efd9a43d63a06b8b9d2d005d6aa499ef834df2f2627";
+      sha256 = "5fb1f24e29e66b97a0dc4e452b6769fed710587e421e064d5c3a6826cd7158d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ach/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ach/Firefox%20161.0.1.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "16c70460e9d7467455937ff0366c4972ae5c51859f00252c0cc62f80ecd5b02a";
+      sha256 = "ddc4c53a9204d1de3d9ed839833f03620cdb9c10dd11b19f393e4f26aea1d531";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/af/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/af/Firefox%20161.0.1.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "da44afc18dee256496b0b21a40cadb588463bd4d405691a3bc5817afc59a1422";
+      sha256 = "009ce078190e6e9445e92b36bb1ee5a78ad068ef2078065ea84fb7ab2ff0448f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/an/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/an/Firefox%20161.0.1.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "39aa70db974c07a4d1ad5b12692eb0e958740c47aa858b0f6d3a51b6b2692128";
+      sha256 = "2b7167e17f65c6d740dfeded68462be5436461f78f4b4c0bf998ae414fb646fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ar/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ar/Firefox%20161.0.1.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "5091131bd5f1c90d1ac55ff965229d98905934c435032888442c4f9eaf5525e7";
+      sha256 = "8cede2133b057d89b7e56e63f2ecd6b3a13a769e3abf7ba8b8166e5be5eefa84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ast/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ast/Firefox%20161.0.1.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "9526a7ab5e970cae9c995927a3c141636acb7d13de16a52f1f2915c34188baa5";
+      sha256 = "6df0bc4a3b813486088d923e54506ba55911628c2cb603b879f39552563d9c94";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/az/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/az/Firefox%20161.0.1.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "a5bdadb3db8d39595da24b96aa9ef092db37220673682faa770c7cd9ae2eec06";
+      sha256 = "8c8d1641f7e79bdd7a8585799f11462bdc921a222700ddc0492d33feed61c441";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/be/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/be/Firefox%20161.0.1.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "f045141005bc720bf17542c42d90391b07fe7d75d9740b3ac7c5b6b196b44bb7";
+      sha256 = "ed39626722f8363a7be59ba0bbb60b2ff513524c350c75c941024d9c84370231";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/bg/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/bg/Firefox%20161.0.1.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "8ed77e4287781b14288317b4bb726e0381da2ed09ac92d8e450f5efebeab9cbf";
+      sha256 = "8595b4627f69b62398e5cd9b9c17ed2fd6f2705bad1dd79fd2c02eb6f8489783";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/bn/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/bn/Firefox%20161.0.1.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "1fd6c693ca6354f8b5f6902d362dd88b2d5807c3232495262553d69e261a66b1";
+      sha256 = "8c049e9aa86e80d4a3745092870561330e26db559f3fb95184fc6c55d9dd8bce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/br/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/br/Firefox%20161.0.1.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "74d523b6f65aba31d771b856d2e8e1af63fff0b13d6a4ce87079f79961c79ee4";
+      sha256 = "65f97d936ea90de9d450cee80c5cbc7eca67d0954539f75c4da8d624c28c4129";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/bs/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/bs/Firefox%20161.0.1.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "bf2ba30144f1678aeb6952501addd080f77d799c35985c9ce7a74b89be309955";
+      sha256 = "2c7cd3ae48040c465f019ae715b3e293ac32632c939c11d376e78e7effe9532b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ca-valencia/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ca-valencia/Firefox%20161.0.1.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "2b01e85c369de31d312827c9df0f8f15598cb2ab485c84465f5c96070605051e";
+      sha256 = "65817caa3d2840d4962d47224304a96b375ced01715fbf5474f7e3d76e1971a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ca/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ca/Firefox%20161.0.1.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "a3a8423dc2b6bea9fbb4b6a77a76d506598e3f869246847bf73a60871fc42509";
+      sha256 = "09749598c9e34b098be6cab902d6efbd6a82c336b73ce38ff0d8f00cfa8dab5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/cak/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/cak/Firefox%20161.0.1.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "71d1e39af4f8a986599765ebe65df5d95b79cd98c6d7a37d230ecb3004bd0824";
+      sha256 = "7d602ea15d580ce2f4a02cbca82c4e3b5e3b1da5796ab888b65974ace48e9e70";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/cs/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/cs/Firefox%20161.0.1.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "bb7c7b43b76d4fcd2fce7ae2a3ccca7281d55bec37f0a31ba9ae09a0207325dd";
+      sha256 = "073e68a94dce8483171cd9cda3a65d7f371d9c787eb66dcb02f2abe48ea611aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/cy/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/cy/Firefox%20161.0.1.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "e62bc8ed96a94f919a3a240ffa211eb96bd3595b6ae95a7c7a0bd769f98f9380";
+      sha256 = "9081213fddac7a72735ff0617f5e986b79be467a6f67c94784caa9e3c72e31bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/da/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/da/Firefox%20161.0.1.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "0c7e333fef7f73c84a4466b7560bac58191803d8cddaefb3b0889a21e3af4566";
+      sha256 = "b8479e0d9cd5a5c6204582ca353cf930af17798fc5c932f9dafcdf851a560387";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/de/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/de/Firefox%20161.0.1.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "36be8bb8286be408021a233c50895be2478f33258fe28c2bb31b95a89c10044f";
+      sha256 = "a90f15cc691fbb84cefcdfb576b59a7bf564b6e2efe759c22e20c2491b47a98a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/dsb/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/dsb/Firefox%20161.0.1.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "038c8ac968c132ab49accfaef76d9339038f9a0588d09906cff0c1e3e3355b90";
+      sha256 = "20c42fe7ea505345effcfab9be0b851c34e18480c62acff7499c7112a7502eaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/el/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/el/Firefox%20161.0.1.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "79e9f7c45ac3c6f764308852a848296f4ec12ff1682656f88ef6b331f36a4dce";
+      sha256 = "dc694fe22d4b1ae42005501425df7c9727c6469e0675958f3e2e8b41973acb4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/en-CA/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/en-CA/Firefox%20161.0.1.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "c609ca5cb4d4cfbcf11127b659a06754510714737083ec049df5bc2e04fd531d";
+      sha256 = "d66243b7b248e488d5bd18734a88ae2b93bd54977bd47b5f2068e4059254a761";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/en-GB/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/en-GB/Firefox%20161.0.1.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "64278076de466c7cbb4bad138dde96cb005cb382e38e602c7948d2f1201263da";
+      sha256 = "5067eac5744a74a1b8fb47b7a1e967fd6ed040e17754c105c1746bd3b4233cff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/en-US/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/en-US/Firefox%20161.0.1.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "18f398ada9ba9faa5458dc01c2a68fc7df35517283be2e7a421a0867c5f47f83";
+      sha256 = "ca0d765e5c4bbf95015aafedafcbfb3a5dfd610cbf3287d84f84e82812e48956";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/eo/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/eo/Firefox%20161.0.1.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "bc08e6995f79ee02508efd83c9bb3aba549e92558bdc960451182e707a3ed641";
+      sha256 = "36afdd3d7058e8cbb50c05cf5fa229eb9af077a348d3c564c6e00665530d7752";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-AR/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-AR/Firefox%20161.0.1.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "afc5f8601076975f28f39628f63c6d8e6a1a0f36d7112cef3a80f17f44ed5ee5";
+      sha256 = "c577052144b6219fdd3312c96d1d24cb371d404a11f33db564a6aaefffda566b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-CL/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-CL/Firefox%20161.0.1.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "bf360da061c073f4acb88702e9383a2f9b939a0eafba10d221a44c215ccb9b9b";
+      sha256 = "cf38bc213c4194c009a6bcd550b6209c7409f0bd6f226713b4ecb884caed39dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-ES/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-ES/Firefox%20161.0.1.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "45aad7758d22954df112138d276fe85e083e19f5f2e495dbd86dfd6d5d53ed20";
+      sha256 = "9cf611fe877034013b699be4dd29536f1e4a2bc6431ad8b04e3c3301824522ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-MX/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-MX/Firefox%20161.0.1.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "03bc9ea3b6fd13855e464bf298eb6214e6525f53d1e072dcc66447acdc9f1e58";
+      sha256 = "c3dab463f00c1f836fbf22f97a99f3d79cea9ca37967f56c5463cb71520f2f37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/et/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/et/Firefox%20161.0.1.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "4eab9a1300808743194103314fdef5ccae343fb8fae583ccdb12639a50a8dcd8";
+      sha256 = "321f7cd274afa9a7ff83f93510ec5556a174866b6e5d2440bde5f8261b63dfc7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/eu/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/eu/Firefox%20161.0.1.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "6edcced52936cb3b05e9f518e6cfa49ba329e9aa1e96456b7fac9044af618047";
+      sha256 = "3d1e080f18d4253b8bb64ede81b13470faad9f34818a2172c627c38a19be02cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fa/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fa/Firefox%20161.0.1.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "a825766173cae7ec02bc3ff21a24a50899f699650b93ad6bdcbb1271993b570c";
+      sha256 = "4420c87fc3d6c5986c4bbc101c7e3611ffd38edb584225a6b2d49825a8b6dea6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ff/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ff/Firefox%20161.0.1.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "d129a8b0671ed5ec4863a3b9423c592235545e1a45df11498de0f42cfa64321b";
+      sha256 = "5cacc75f812fdc2dd1bfcbcb5e2bbd6ab6b1ba81b0c5169694ed67f44b6edd11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fi/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fi/Firefox%20161.0.1.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "fa34330091e226f51bd74cb60463020397d9b4696fdd5a3169616f2ab880ae05";
+      sha256 = "e58f9491f6020241b59ef0eaba7a50b0741e1cfbabb73fd6c4eb51f1fcf4a8a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fr/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fr/Firefox%20161.0.1.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "21eb6462a695bd1d81e1c69e11c513061da6fe12a706ec288b3798116eb3eac2";
+      sha256 = "781cf39d9d892e236abca8303da2346dd2ff550428e10988dfdd196e64b7b5af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fur/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fur/Firefox%20161.0.1.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "2574d5f57ba1bfa2b0cf168705c59a1bcc39bf323de9f090ce15313d16f73c48";
+      sha256 = "1ef734d16ad2a20a16ddfb81a0c897d09b16a1d153dd56b1c37749226f98faa1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fy-NL/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fy-NL/Firefox%20161.0.1.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "fc698dc1c4207e3d3cba5fc1fc112209501d3c051179093addb3a3bfc953a4c2";
+      sha256 = "1982819b7a99d2b0b8780245e2d2c3a7ba353e92d91fde2b04d8ffd3475fe85d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ga-IE/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ga-IE/Firefox%20161.0.1.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "8cf684261e2384d138ff850b38e29ea343f6f8fcb54535885ccd1ef4256c676d";
+      sha256 = "2c2df12a101555546311bf8779c4bad2f390afa3ed5518ce5a512d96bdfc7f05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gd/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gd/Firefox%20161.0.1.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "fb957b2e464344586256d306d4d8bc4e32845523024f3b8d2d1bd897321e5f58";
+      sha256 = "970be55e31d0b5450dd3df158aed91768742246b60fbaaa5f485fade9c254e01";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gl/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gl/Firefox%20161.0.1.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "32859e3b94ffb1fff827349356564d17c3e04b0c3ce46bee8fcc7f262f44ac9a";
+      sha256 = "6e1309bf54ab01cee214f114392ba439f86e1958e1b70c6d918f1183e4723c37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gn/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gn/Firefox%20161.0.1.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "034e7cb76fcaad1d5f3553e895eaffbdcf08ca97626e16442256fe491529200d";
+      sha256 = "ad9547bfd4a62e1b1a7a3389fe1fe69362fb228362b18491faad4d20f8e8f09e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gu-IN/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gu-IN/Firefox%20161.0.1.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "3d01f1f033c9f8dc16ffe7689dd8eb4e16199d854c743e859ff9858a9691b6da";
+      sha256 = "e10756e37809d56f5d11c8168baae1b7effd082756a88749676475130a5b758b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/he/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/he/Firefox%20161.0.1.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "4da69637d5836eae1cf318433138fd13536c3d66d0fb43d3a20bc08be6ff97c3";
+      sha256 = "04236878028fcf6e955d4b19c64f06d7a8fcc296a9347e8b84ba50848b0473f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hi-IN/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hi-IN/Firefox%20161.0.1.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "6b1e216bf6a8f97bcae8407a4da17f5cd5b733ee0883bb9c749c25d11130bc22";
+      sha256 = "a711961a252afee63f471fa322a88d2c79790dd7626d1340f664c35dc0805f69";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hr/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hr/Firefox%20161.0.1.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "18ba0afc2da0ed0a70e1aa3419f21021db943e1fab224f887dc0f935cb22ada5";
+      sha256 = "24d7081250c7dea9e5942860a82148a66b8c295f78c3ef04a83f528d16559f73";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hsb/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hsb/Firefox%20161.0.1.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "9f32a5c9a7f3a6ed99bf553021a0e3dd13b2040ddf4c1a1f072dae5bdd2260d7";
+      sha256 = "004672d275b14d519aabdf230fae68a93cb404d087d9c41b3c5feb27ae936066";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hu/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hu/Firefox%20161.0.1.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "2a44e8295b60a0e509b27d30668677da760b743ab2c3d1d346c6b7c5f281f986";
+      sha256 = "f27812a4e4fa8b7fe5e38e3efcafdc98b7465a43cf8c64af6b4845bd3937ea5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hy-AM/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hy-AM/Firefox%20161.0.1.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "e4599af26a61d9bbfdf7e3e0953124086cdcb91d60ed114c63aed047c4dc8375";
+      sha256 = "a6b8960e2fb2d5fcf8f2e538a99f2051374cc1ed8f70dec4a06db57324b14dab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ia/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ia/Firefox%20161.0.1.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "68f32fb302ddccd90649ea8177daffbe9c9ec1fa00883f0acabf83a9a3042136";
+      sha256 = "bbf2d87c8a87805cd83ee34aaab7594b68f26d09f3718ed0e4bb1434c17bc025";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/id/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/id/Firefox%20161.0.1.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "8e14b151acfb86b731ef5023246a68afe2b9cfe4540f04ee5c049599adc00fc2";
+      sha256 = "f685dfa1156b43f0f12a6bfb0f083aecee4e1b89287b92ed95f779648755c1af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/is/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/is/Firefox%20161.0.1.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "e1ed84af54e04b640de9e207e646c221874f46aa48244e0ff80c2f65cdab698f";
+      sha256 = "f9a3ed2442a056a7dabd5c4e38ed7a9f559351dd21512497f4bbf558fd5412b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/it/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/it/Firefox%20161.0.1.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "d20ce84960e3051b44e196a71b3101b81ac9287ae4105985eb9c0eb3193630b2";
+      sha256 = "c90d134e7d64a1cde21551f05bee4f4cdbb9792d0be1d710e435e95d0df831aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ja-JP-mac/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ja-JP-mac/Firefox%20161.0.1.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "b746bc3b72ae5b9af286c32ef8dc694cd093316c877f12dfeabe611bb6c8656e";
+      sha256 = "2348f590f03896309be7db55db49451f770371c656ad1d395ef99a941379fe84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ka/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ka/Firefox%20161.0.1.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "28ac3ffbf96a73de13da16afa37e5552abc261ed2c781b53ec51e0dd51083434";
+      sha256 = "5e89008f1468ae455da7adb72fd6de99bf3fd233d04a2b268f395569dba17d6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/kab/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/kab/Firefox%20161.0.1.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "91b2913c7ba9a1a4c172c8effa3f15fef2c5076149f41d94f2d69f6507a078a8";
+      sha256 = "626db7c02df50df3ebde6e4bd2439d870858c37024de9a5453636b69f1724352";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/kk/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/kk/Firefox%20161.0.1.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "1cbbc36fe02cdc46442d435cb505ed5bb60f37cb77c5c84f9f5fb4bf15be4454";
+      sha256 = "1b5b3f8add51a05c3ee2858f824e98356ced834ff5b0f318d1c1c9d15c343902";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/km/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/km/Firefox%20161.0.1.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "a036c3345f656beebcbdddd5ad4f026b91c5bcfecfebdd03f786119ff87b15ca";
+      sha256 = "75347de847696705091ab4cd4a92fd31d0074c0f339c121015f224dce2f38fb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/kn/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/kn/Firefox%20161.0.1.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "95bac82616ebd086c1c375535386e971a98a7529d126be776deb2c3803c9a9a7";
+      sha256 = "e3fd0b76611a8fd4f0f51141d83d27dedd4cfd3e9d8140a0305b75482426d32e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ko/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ko/Firefox%20161.0.1.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "ba64d28e8c781c2ad2c2de94ab5b2fd151987ccd464bc0f5d5bf3792c6abcf3a";
+      sha256 = "87deff9a1ab4beaf3a6ae5f5908a914bbe8d9f5d4179faa0ade5b8293293fe99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/lij/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/lij/Firefox%20161.0.1.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "136240ba8ac253e6eb365c02e17ceeef817edf6e45e8b50dc122219402d3556f";
+      sha256 = "766bcd27bd7de47bb6f788fa8e91d6f04b25907fe01c7201492cb1519a64d2f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/lt/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/lt/Firefox%20161.0.1.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "2508046795a50ea80fa0d51cc31e99f95dddf98de9f7fea30a8061ad4824f6f9";
+      sha256 = "de965770374df88a94c24d1b3ae400d8743c833b9f6181811d33354c6efb8147";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/lv/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/lv/Firefox%20161.0.1.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "38a009c360f9979de24a7a356508a59bdfb74c7716a942aeee2d2ee6e64580b2";
+      sha256 = "4637862464d7eeed1a0f26a13604a418e5646ef3f4dab7746a394773267ff9f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/mk/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/mk/Firefox%20161.0.1.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "e4144406b309fdb631459115fb61979ee2f8605191c3c69864ac8695d1e8af40";
+      sha256 = "eb98b423dd9b396fa41bc0daaecf42e9cace324e5cbed826fb4c6887769754f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/mr/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/mr/Firefox%20161.0.1.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "7ec37f1e66fc47b97eb16e3e6dbd92a576aa919e101759bebc67e78ad7ee264f";
+      sha256 = "e24ecd0335c2365106132c726d2d1d584248fb68cb6675799ee3cd9c1a95ed22";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ms/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ms/Firefox%20161.0.1.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "af503ffb57a687f8022b365f05d391b4709c84939ec09b6329244481abcb39dc";
+      sha256 = "ca0cd294a03db299e512270442dda9ca34c971dbfe982af41227db8bfa6d5694";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/my/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/my/Firefox%20161.0.1.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "5fd6926a781d37ba9d39fd7fadbc48dc23c44506e34df245134701100e623c78";
+      sha256 = "866091558f14c938abedd53eeee773e771431d56cacb6f260643b80c2cc01f63";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/nb-NO/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/nb-NO/Firefox%20161.0.1.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "49662a13bb6cfd16014f85b736b261608d701760ceb3ad19ad1369d068275f7a";
+      sha256 = "26048ba6e945f2312ecabe7b829ebbc169f5777b9bc008a5ece38ad54d16853d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ne-NP/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ne-NP/Firefox%20161.0.1.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "6ffd733f1c39e5a4e356d1d09d644c479a3f3ccd2d5f5531add9f980034ef497";
+      sha256 = "eb2d5e7f9291888243fac12373fec1246da4a3ac355938977e49dc2bdc45722a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/nl/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/nl/Firefox%20161.0.1.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "e470a9ff500635f74caedf1d5e55442ef81ab5fe1ec4d4dfeb1969497b721fbe";
+      sha256 = "0886f2c614a20749d11e3fd32a512da80aa91c7df5575deb1c7739cd7c281a8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/nn-NO/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/nn-NO/Firefox%20161.0.1.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "8e8dd636f74aae8e70bc1966467344a05442aeedf8e52cd3627ac3ec2ee9fe95";
+      sha256 = "160294b9e24e3c12c1df7f84d791ca226eed5521e614c6d0e402c8bffda5d559";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/oc/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/oc/Firefox%20161.0.1.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "3d8f56932b0b6a1ba4b324cd8fcfbe9b62f915dead41baceb0d502735c2599cc";
+      sha256 = "f08b796e63825dd3cb02a9157eeed9c47a408d9473bd7add1f3400d195cd9b0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pa-IN/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pa-IN/Firefox%20161.0.1.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "ebd9ef93e6da4398635ffd26bc3090edd61b57f285fa83c0b23e704f57ebe2f6";
+      sha256 = "f6b38e9bbfaa7ee3aa2e3ec5ff2de841ac714c50f2eb52da1fd778ec8d71dfaa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pl/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pl/Firefox%20161.0.1.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "1c5424ca44b238eb8535c42961fdc393119f0f63772d596a829f18a27944ff36";
+      sha256 = "608b5d51afc3e3af1301d7255218b3d3381059ca9707845469646fe3fae4858a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pt-BR/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pt-BR/Firefox%20161.0.1.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "212c32215d2609c59b1ee566979e669f8b709bcebebf8814ba717119fcfb3c50";
+      sha256 = "a4158ceb055506c79350734067a2b9a58afb8894167cc072c2ceb6e1d9d87c68";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pt-PT/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pt-PT/Firefox%20161.0.1.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "32c2b895652bed20996d5ef2a4805712b0d12c4865263bb6edf2131518e648b6";
+      sha256 = "ae1c4221fb9fe3931408ad109eabf5b7b730028e998438ba700e30d30cf76c12";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/rm/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/rm/Firefox%20161.0.1.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "4e6dc37c40d02f9e6ed0b3207a34223736f82ce233c3cbb09d3dcc71445fe87a";
+      sha256 = "c846aaa328f9aa9e21023f7ea2111cb6322de9b6a61cf83c917c1955afa7c7b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ro/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ro/Firefox%20161.0.1.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "bf6e97e35361038f5faf231ace9bb3c99b5790a6ae294e8d5370cff04c0a2c8a";
+      sha256 = "a633b8eba407af543e989e0990ac1d493c3479f3e78dffb33812616158493ba5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ru/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ru/Firefox%20161.0.1.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "ba672ffd1c7fdf1e23ce44a91896f4d2972dbc736ade08972653d3a996294554";
+      sha256 = "4b2560c9d6df50228b4dde0f9c72a36db3ea0f73e90e69f1573f955a6879bdf9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sat/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sat/Firefox%20161.0.1.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "1c27e17ee2f8d32aaea1e07bddce6ab15ef12501f3cb57fa7c1d5f7d037b9112";
+      sha256 = "55e1b5db06e4d3191f652ba72e0fc2e4982c385311e8c736532a906f59e2dae1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sc/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sc/Firefox%20161.0.1.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "4c18c6e49e45ecd04dbb46ec57afbbca0eb7c25c9c0ebb4def2029573400105d";
+      sha256 = "ae3fac8fdfce870803a37275e0f3dfd13cf9a2f0da39b2c74b41ff36b4ad8e2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sco/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sco/Firefox%20161.0.1.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "b3c8d5c5ff4db78634cac3de19ec9b792464c01335316c96cb5e246a6c424f10";
+      sha256 = "71ed99f57b72a8e137b679707c3e21dd46e58df280e33fc4c633330a9e3ba3e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/si/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/si/Firefox%20161.0.1.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "0bbc72873048f225b67139c21029964458e9e7eb863b0bbaac30e4230e188afe";
+      sha256 = "f89a7c924d86897f2c89c1e8adc15f1e9000e768fcb1acea2677b037d3c0ad5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sk/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sk/Firefox%20161.0.1.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "10e6768ba68c284475609a6368278e766272b9374c4fd13e7b2c8c92ff367716";
+      sha256 = "a2cd836d4c23d830c4f497744fbd2477a3fa19bfc6c191f0b1f8fad16ed63b6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/skr/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/skr/Firefox%20161.0.1.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "69b997a9c4eef9d31112dd385b434ee39d7b52aa684226f831a1013eb8e72270";
+      sha256 = "f1208c38ef8c6380c0ec99dcd9704e68c620f371afe37718e1210edf38cabd4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sl/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sl/Firefox%20161.0.1.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "512ec6f9a062779e0ba03e3bc7b8f86c0f8d2e3fee7e505fbc4238a479f63025";
+      sha256 = "aaed209a19b34382b0fbdcd8d5391bd8cfed608427deaede2596916c95500232";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/son/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/son/Firefox%20161.0.1.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "599ea429e0c7f0307606a34fe88a3e9b2691eafdd53dbf075201fd70fa8d2c81";
+      sha256 = "60bba1e01a3ce8081a422490fdb466888d649d7633698f2b98616532ead7fc42";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sq/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sq/Firefox%20161.0.1.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "7c25b2032569e27e037255087298dcbb16738b899e3eae2588758d308a2ae02d";
+      sha256 = "38d75263aa4b5cdf6d168bb514e3f97e0ffbcb47bc7fa57950b7f30774aeb47f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sr/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sr/Firefox%20161.0.1.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "b2cdd2e8d06c1798177b1011a30669793fb023624e7a9e8b94f7a6de0e7f0c30";
+      sha256 = "a24dbadb1367acae8e8f4456c9a601a7dee383e8db2a6a3b4cac7c5bcc89a036";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sv-SE/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sv-SE/Firefox%20161.0.1.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "566afcae540c672687d550f87590ca296e1f4b926b0ac2ebc399b58b6a1afcf4";
+      sha256 = "8167353a032955a5f23e6aa6044c28b373a48ce47f4dd8a023bcafbe7ce5e451";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/szl/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/szl/Firefox%20161.0.1.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "8d21d0596df8d6b5d7cace764ea624847b964addd3031a2c514124145af12b86";
+      sha256 = "684584ffbdc49fee25208402c990d9df396a817fd7bf73a4b6576fbbb4f22a31";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ta/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ta/Firefox%20161.0.1.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "197acc9d20b3a71eb45d50a7ec56aaad01d60adccfbe75574c844bc16f899fb6";
+      sha256 = "88fe0311b82fefda65679c5789860de00e5fc1d76f4d3909ffcc69fc0b228eb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/te/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/te/Firefox%20161.0.1.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "ab0985d0b29a8ab8530b27379dd148fb17483d251370dda464db01399fd58a26";
+      sha256 = "4e8003daf014fdba07c014a949e5b2118ddb3218cd7c13648fcae39409945459";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/tg/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/tg/Firefox%20161.0.1.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "47e38ae31b4a3b606c4a02d5bff9dee5b2be1dd1e36242bcd166cfbfbea0fcb7";
+      sha256 = "7498e62a4f40094443de317e9b6cabe192bb856d8476143cbfcc46149ef02f98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/th/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/th/Firefox%20161.0.1.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "9ba1972ed146592c378e7ef46708a843957d2114fb27740ea4a4f330b3f889fd";
+      sha256 = "85f4a896fa20f9b2dfbf273f7281ca8341e3590b55158bea10839f530947e08f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/tl/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/tl/Firefox%20161.0.1.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "2833c872b621bf2c9c60d6486ff8c0c28922692cc88dee1234efe790fe3a17b3";
+      sha256 = "cdf3a284e61be08900f78cd575d8d54a75eff707933670dc8897d03f045dff02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/tr/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/tr/Firefox%20161.0.1.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "2332139656b8a539106b0f7e4ffc0213d53220e90a113d4c3b3ab1b41f200439";
+      sha256 = "57e303c2f84221926318ecf90784f6bc45f83dcba205e48614d7d72e7b825a66";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/trs/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/trs/Firefox%20161.0.1.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "d058c5e51390debaf5389c7ac87a1c56f53a26a652b15f415fc4cf9f68bd2d87";
+      sha256 = "aa013980c44ff678cc113d82f9cb9bcd8db3b3c948d33fd9a31347704d45d31b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/uk/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/uk/Firefox%20161.0.1.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "fa27668ebd1f1770d63ce64918fd9c58c990765006b657c2fb5ca4a3f585f675";
+      sha256 = "1dce3552f18272fbb1f1576aaeacfd3002d5aedec0cea2c0b7aa4dc8f6e0057b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ur/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ur/Firefox%20161.0.1.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "b060dd64ade0aa0440cbd7c0271b5d54d0f0252bbce466dc220bd89d80b7cdde";
+      sha256 = "0f543a47d5888407c9ed845ab7478cc58c5b207e69c355757dcfd04bfd1c55c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/uz/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/uz/Firefox%20161.0.1.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "74ea803e9353b19809181cbbd99c67d66ef3eec0538eb0715dadda29e09148e6";
+      sha256 = "2b05c25d8f0df538182c6c9885cf811657ea3e40cc4e4f1d1f27c4a7442092c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/vi/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/vi/Firefox%20161.0.1.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "0f80a6f5931dacdb2521849e16214cac01a20609183feb291819733ee23af502";
+      sha256 = "12930be4bc75ce17c2e192d94cf66a60bd68f1cbc44e17de481c8191787680dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/xh/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/xh/Firefox%20161.0.1.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "3bef1f546746e12b745a73758e828cba8fc2153236ab235d2a22e0a90020f2fb";
+      sha256 = "0c248468309bf7d757b01142dd252331d3bdbe9e81dbd914acf90b186eb3963e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/zh-CN/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/zh-CN/Firefox%20161.0.1.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "281677036be102dd3dcf86722f371b84be26ddf88afe8f3e51ad6de0d22c7703";
+      sha256 = "0f2241b3a4401f5f2804d03b48eb3307bdae16533f306ebf8299b27a2cf485ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/zh-TW/Firefox%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/zh-TW/Firefox%20161.0.1.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "83201fc24c7346896bcb79d68a488774aa940e5f27e8b40d4475c368f0016c9c";
+      sha256 = "1ffcce007d250be6a5b6c4c31022ee6d8461d500b66890d2ec48686b6a8a846a";
     }
   ];
 }
