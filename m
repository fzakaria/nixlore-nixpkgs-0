From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] firefox-bin-unwrapped: 161.0.1 -> 162.0
Date: Wed, 09 Dec 2026 09:48:13 +0000
Message-ID: <599772.patch.5bd4358cbd04@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772/commits/5bd4358cbd0467635e796c7eaf9a971910845bd7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209094813.KFfq-IyNirqc0eanB4-w50CjYHEywuxIaXO9zN9XMDU@z>

https://www.firefox.com/en-US/firefox/162.0/releasenotes/

(cherry picked from commit 7534cfb75c679d83e07048c2b605f1c68543941e)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 2b3d5f6b97d1..e1add9178ca6 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "161.0.1";
+  version = "162.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ach/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ach/firefox-162.0.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "18f6b34b9c0104636147e197acc4945de7c601cf3c5b6d37c8c2dea7bc335bf1";
+      sha256 = "4dc665fe317eb90d6dddcfb322e48f70af3920afb0142f15788081875143b8e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/af/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/af/firefox-162.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "b3be756849585f075555ff4c95684c1045f6d78129a5f26f7dd0521f11692f2a";
+      sha256 = "35e804b6b181463bbb1e5584d0ff16dbb106b9506f22bb77d9b526da9c08cf11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/an/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/an/firefox-162.0.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "6f19bc8610213b97c435d9aec340752386604f4534112a523482af2b7e52494b";
+      sha256 = "3725d81900b2e0712dd8353279b6548500ebb2e6de20b8a3c8da5ae80186efce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ar/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ar/firefox-162.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "0ae71f95369201c784a917eafa9bc72088a8279cc0f9d247744a508b7b2b7dbf";
+      sha256 = "7905b99781f733114f85ff73d8121e227153268de3000bd5c6d51bcc64c7c0fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ast/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ast/firefox-162.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "f402d04d13b47901d903ac6d0976cd8becb7ee1610358d82731027cf9aaadfc4";
+      sha256 = "5ac5c1b5f4493161129f8ffc283c8615403ed097eb88b0dd5e1fe228a9069116";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/az/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/az/firefox-162.0.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "fdf5a4123d3a04c298432d828870011a9d20cfbe18f6a35e447dc1d48c424562";
+      sha256 = "983f2c1eb31d2e4a68deca07c61277330449bf1e926d927f5f511adf2ced85c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/be/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/be/firefox-162.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "49b6dbf7a1bbacc1bda84e0b11db811eaae5175f25346067b250879684fb894e";
+      sha256 = "43bcaca964f36d4826e7fde11839e3860c13b14ece2db6e376c35a599dd67413";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/bg/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/bg/firefox-162.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "09614f80e6b63c71d650052d1e40cbd1cb70ebadf48e808a806917e3b71722e3";
+      sha256 = "d8747502902a6543b7cc8501b3c9c4363b9837c70f8dd43e45ee9543b5bfb558";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/bn/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/bn/firefox-162.0.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "ce943a035376307b4155d55b473619c13487772cf9ee1543facc51e7e1f28c02";
+      sha256 = "e3a978042f75ee25a5d9aef4fa9666253e1cb10d33ad55ebafb1326631162f65";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/br/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/br/firefox-162.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "a23beb7d28a725d94ff8c6952731af52f1997c5321f78f1b776798ffd5ee8a3d";
+      sha256 = "bfc3f4ed0be47ac27515b0d21650cfc88145772c0d4fed431b7c4650c8d1741e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/bs/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/bs/firefox-162.0.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "fdbf1f26940365c892b15c9f6d057045f186c7783fe2cb4b99c50c03d77412ec";
+      sha256 = "7ec7c87be88d661ef54dff7340666e29eca84507e01cd7e8c8c72317390b6199";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ca-valencia/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ca-valencia/firefox-162.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "d8f6fa89922336a9990761a59140daff4603bd26602f11a0de4c07077066c9f2";
+      sha256 = "5edaf4e89106c34c979b6c8c0872ad173c6ba9719862b5412e9b81d2cb6e1aa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ca/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ca/firefox-162.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "d3195f3731c227c7c9e4a875b65c5a802ce00679633fbe764f7cd920a0c231bd";
+      sha256 = "97029153e08b77ef4060aae813c3ac6dab01c9c13ea4c1fdff7cf6df067e3295";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/cak/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/cak/firefox-162.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "402ea0f7f6c7238a34f7f19b6b29b6e86c7c65cea5cd3eee34918cfefb7b58fd";
+      sha256 = "96f23c34ac3c2e1ebf7808e0aec2a4dfc4c5755c820d8365cf83558eb997984f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/cs/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/cs/firefox-162.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "095fa6539cdbfd76420b817f0cef6c78c6c934489c390abafad470b9fd9296a5";
+      sha256 = "67f84ccb772c04c505cc9ddf526e551419c41d630c48902d57012c40c3f036aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/cy/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/cy/firefox-162.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "01180edbf43c8d60c852d30ef259df29b3323b8443224cd91231b611d63138e4";
+      sha256 = "d94768b1ede55bbed422bb079f4344bd1fd7d684f56a56a37bb6fadedd9d3f51";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/da/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/da/firefox-162.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "88cc017f36eb6e56545a36110c9bddee0502e6fe8faca41bf3fbc63baf4b0cee";
+      sha256 = "40bf8b473df0ef13c94429462a740aeea855fe5489191289a85900075f675fa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/de/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/de/firefox-162.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "85a9083b17f0afa9be949103801b616a3d330fb0a9aa32fe68b9c0ea7344aa02";
+      sha256 = "bd9c143511fd849db3ec2bee3d2b309d8f826c67360accc27e5777b0227762af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/dsb/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/dsb/firefox-162.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "a0d4fd6bc5e90d90da05117b28a20f0c9ded3bfb67f54b5b0d6df8e2e864b293";
+      sha256 = "ec74db1ee08cd01e00d7b9006ded13ebcc6c4fe078a4449bf0d1af6c320c6e13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/el/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/el/firefox-162.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "1b4409f7b91f7ab564644f1f762e94c0bf121544cc479cef770a2d2c0aa23db0";
+      sha256 = "e6aa0f927f78619499da69f2ee7680b3b1b82c43d9eed2910159c7ee9826c0e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/en-CA/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/en-CA/firefox-162.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "8046980e0ef94e257ccce189e820f83131400db748c84b264e6076b26a02d9b7";
+      sha256 = "e2c9c0dcad401f71e642d6d4f7456115680bf4c6aacd6e76fbd3eb384e2b5161";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/en-GB/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/en-GB/firefox-162.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "5e603b87b2a552a91cd3919acd715ddc745ce173dcc6d9c569bb9764a0fd4499";
+      sha256 = "9c153c683f4152a4491e261b227ca7907446dac31b555665f3d98e937adbce27";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/en-US/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/en-US/firefox-162.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "9ea2b36e5d7e5d2b73893d632dee3a74a6d3f35216a2f609b938cb1a8f5f91e9";
+      sha256 = "3cd015b2a42a2ae679680bfc711c3fcc1e18efc76c0c1a91e3a020b5a1747c03";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/eo/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/eo/firefox-162.0.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "ca6371e39a6c9adfccd9c0048fa89b6427314d6d8b17377ac73593425744e55a";
+      sha256 = "1659ae307b0cea32dc90356a517e8b79661b274e3d64642c6bb68bdd88a15f5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-AR/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/es-AR/firefox-162.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "f9f08d4a7ce1590f260e54af98993fa0fda544288a197bdc93f7f02afa943802";
+      sha256 = "022995aba040637d6e4dd661c097aeb7df1145799a3c69cdfc871d8a7ffed03c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-CL/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/es-CL/firefox-162.0.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "e609b87547cdbeb6e895651abf6f8ae4c59deeb5ecc225507ad684206f821482";
+      sha256 = "064985d9e417f1d34a8c66d392e7191127d4c8403bb9e20eb12a018e7c29f530";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-ES/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/es-ES/firefox-162.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "df1b919b35ac17e1bb39cc93c9aa78880c57e1e1a014de51eb35681a813a7fee";
+      sha256 = "b4843e56edac7f0db8d3ca733797c60dac86c0768b4be51a5fd660d2e375d3e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/es-MX/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/es-MX/firefox-162.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "9efce0551c801ba8e711d1910199561863bc7839dedd1399d2640164c2780fa1";
+      sha256 = "62f0a1379c8327becf8dd0a5a61e98fd99af9184c2f12da14fa8db8fefaa3096";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/et/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/et/firefox-162.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "0f25a57ba711d2cb8c1a729395683e3b5407ce87e0b9a1116f8bafac9e889c46";
+      sha256 = "a0e2f9d64d5fea9725503175dd9fb287e59c5127bca17e9416e4cecf43738401";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/eu/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/eu/firefox-162.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "da78244d5cd68681858c2878490cdd56e79a3b59097353f6fe0c66e558b93ef6";
+      sha256 = "8665ba2f25b1254a42a58a555c45a7316d4e957d42ecd1c858c30d3e3f78f009";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fa/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/fa/firefox-162.0.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "b0d51272293aa1ce689bd9c2f8a5e25a1548cdf321a5c431a42b0b66f637c33a";
+      sha256 = "0b8287283485fd0c5030a1078c4627020389ce5c64b62a18b532ef73841ee736";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ff/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ff/firefox-162.0.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "9d040b65b13a7266e1f7dac61ed3933e4b417cb2bf9ee2c9ed558f0ff02b4e1b";
+      sha256 = "fe6eb8fa4244b68e3060b1e5a4b0be79f775af8003025791a34ac667e55f838a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fi/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/fi/firefox-162.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "ad9da1ec813c89e20b45fb3889bb7254cc5a769fb0cb64396939a204ed1e0bea";
+      sha256 = "325e6b9058acff6d399c20c62dd862497d99082898a5343641deac3dec985d54";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/fr/firefox-162.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "0be41efda8eeb88a18142243f29cce70278f8061f0826b03dff5dd0d20539863";
+      sha256 = "6ddfed52624bb3008ca3838e453362c60cc0d407550bbea439212f0c75709762";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fur/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/fur/firefox-162.0.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "8ec7ea09466d4f8e11a3533565ba98d42871425976844e28bdc957bf87831ff4";
+      sha256 = "2ceb70c693ed50cc397c92cbcb35340f52308b2a723dfa4f0395139865ccdfd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/fy-NL/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/fy-NL/firefox-162.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "873b34bd300a9ddb448ccf3620cbd779b85e284986be8b0a3b7143d3e6f53e53";
+      sha256 = "1949ada01673159d902ef7ed3cda6d1a2a512cb702d7e859b619aa5e045bffac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ga-IE/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ga-IE/firefox-162.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "a686af85ea4458b5bf5b4c286b958bf7ac3eef8a6a25710aaefc7c58bc9ac647";
+      sha256 = "bf08249b3f48b61a9134eb2ac2cd4c151a82e41eb4267ea5cc586466249146df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gd/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/gd/firefox-162.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "0c4bf5ffc1085c099d55420841c452c4c377116ddce949fc5b0f5a556e63cce1";
+      sha256 = "e5a298e2f81b08f172f8fbb93cecfce9e5e5683725e07aed279a94d10d16bd6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/gl/firefox-162.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "7f2be2964f5094e3af1520c53753cc43cf1a99057ef6e47dcd0013f59358a7b2";
+      sha256 = "4acafb26288531d8c0d377da93316f454c2a18a793bf7eb71fd502068a0f1e40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gn/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/gn/firefox-162.0.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "bdd299a5c7e366cd0c998a1f7e912000b60b4b771b8550b60cb2e71284be2846";
+      sha256 = "1deb1c595b430c2cd8a8ca7e26b518e24f11d085499f9c8221a038611d1f88f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/gu-IN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/gu-IN/firefox-162.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "d3c8a07873bf1b12c148c554a3be6dd01cf1870753f4045e936826ba0047edc8";
+      sha256 = "6be73679145250756a972fc61318219394feea7b45d3959f50347c18433d119f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/he/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/he/firefox-162.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "cdc128aedb0ca22745ccdeefaa32c478f0b1910d912b1ef381a5b49300c4217c";
+      sha256 = "0fe8e2936289fe47c9c5adc8ebb359578fa03a17e7a5d230fb83407a89ddaa35";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hi-IN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/hi-IN/firefox-162.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "63a596ec2cbb2b2aae3c4a9a076af310c898203645429a9003b028272c69af26";
+      sha256 = "a2897bcbd5b53dc3d442f229efd4c6612372b71358ec0e431de9a98cd3d50bda";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/hr/firefox-162.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "c4dea3467d0d026628445fc396f6fcdf7577db4a2053ec48e526ef17979fc98a";
+      sha256 = "ef4f7fb0a128badfe044ab30f50c14925a45be4df3c2ad0e50c9072d584aa5d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hsb/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/hsb/firefox-162.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "546704e5a2a3a0022e6edc61166ce9caf27ac0b18c4d24a684f82fe6f7c16a20";
+      sha256 = "b8f7f5cc8dc99cc42384134f65d947758fe294532bebf849f1fd2496d6bcca64";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hu/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/hu/firefox-162.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "57bcb9ca8532f316680b6306824b0e5c045bb905c1d8012eefc1907896a0f491";
+      sha256 = "38e8337e8242381f3f1e6625533cd5cad9794b3e4b1e5d8430c1cc8f1924ee36";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/hy-AM/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/hy-AM/firefox-162.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "11e906b9d646341de402f2563f644d8b98371220a281e4b9cf7ce9e037391cb8";
+      sha256 = "f31b461c4ed055906add14744d2aec5399e3e68cb75de9a5b4ae19a5c6185e45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ia/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ia/firefox-162.0.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "74966d084ebb87bc01daa35293056bd5ce037f166d0cb7c33a85c32ad59327d9";
+      sha256 = "873dc6eabbb3b4206e91bcae2d04b86d6fdb5357d6ed67c435a07e7826db1b24";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/id/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/id/firefox-162.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "79b2fe90b2340bbe7b7d0ec5a6adc2093c951a36a425b5853cf9ed7fb7e5da17";
+      sha256 = "526ad4e2a436164734766bf55c5b94ac78c0017f612f4f9632441613457f8ad9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/is/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/is/firefox-162.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "3ec4b6d1e2278204ff6e63331be77b75449a8bc9a964fc4fd156112295f90b34";
+      sha256 = "a09fb13b162c32ed0c0665cb30b96d120d1f06c0a8c911797736bb30fa2bd9f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/it/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/it/firefox-162.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "bae87c9f11b462641524bc6601530e4167cc5d1666374e9730eaecbfd5cd9e38";
+      sha256 = "54b65de0361c1a8323c6c1c3334d34dd4c703717aed9a84c45ce77ab060e4578";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ja/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ja/firefox-162.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "170f29c44e8f2d4929e7b3e082220860a9753d8848ae42a37aa93856288d34a7";
+      sha256 = "d354bdecebc1a77fcc3c14472982d92c07b415c4aede6d509062d1443de736ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ka/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ka/firefox-162.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "111aedb6ab4b3736c13e3882994938d5b7160c5ad03a4cff3ca09c707ddb77a7";
+      sha256 = "5f3e7c74fa02531f6565d184543e757a84b834cd2fa2961de8442f1a4a69006e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/kab/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/kab/firefox-162.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "7ccee3af680944233683e6eecc2996f2dfa2372026504d7836daf9ca7bab7be6";
+      sha256 = "9549886010b080c19053147a74ed76b2ade75a5047e3429e33bb5b24476078c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/kk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/kk/firefox-162.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "5b04a7fe84b53eb4ae24408b93eaabccd60dd156a7f419262f5a4ed70cedb69b";
+      sha256 = "88ae284b3f45c6a9a660ce6ee4917081de830249021979e63f9e8ccae8e29e97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/km/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/km/firefox-162.0.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "8914279cc9dd3e6c1d17ef1b461c12c095215ee7e90c03e13061f8f011957f05";
+      sha256 = "3e415200b747a624275dfb07ccda3e9cb9f856b8ecca341796350787745c449b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/kn/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/kn/firefox-162.0.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "ddbb3397ebd50c22df95ee823a374d363b1dd2c63766eae1c29c5d6435b35575";
+      sha256 = "b96ea0f1e78beaba606b0f83d89588b06cd22a8170501f03afd746ee7146d58a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ko/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ko/firefox-162.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "62d5a124efc6ae705189af193e059256d879bc5cf73fe4b7515616df275559c6";
+      sha256 = "41a61c4e916480d47dc49c19389e0afd21364b6eeec91b8dda7bfe669b92742d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/lij/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/lij/firefox-162.0.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "4a976e123dbfdf48632102ed12ea56ba3048f74abe3c2ac7a1e1f4a9b6908c7a";
+      sha256 = "ae5377b646f0e97ae9323eb0990a09f4271ad7519b4ce25dbba934e33234ef73";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/lt/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/lt/firefox-162.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "a56aa543c36cfb13d9f99307601b0d24490c59332c22172810252b92dd706904";
+      sha256 = "12cb3da10d225dd22f2c5ea218a9b7447236ad10be1b46c9fc3d45fb7a97cdb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/lv/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/lv/firefox-162.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "2bc33137c170c713b8813b5ad3614f1256acaca76c7b38ec08f02f957ad5b6f5";
+      sha256 = "bfe769a1106da6e5d2265fd5e670bdda40583bd8a0823b62eb826b31378401a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/mk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/mk/firefox-162.0.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "51f5a24c46d9d63bc95b2ba1bf0327a27d70d3deb0968a3f8a8adf215326263b";
+      sha256 = "d680149ae94812831ddf09d395f238c475e5c477bfae21c63260fb71469fc1ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/mr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/mr/firefox-162.0.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "1be3ea7503d4e7f700dd48d66e01e7389cc42335543f583c704371dc3338f31b";
+      sha256 = "af754aa279bacd6c9850802030b66ca2c5f8d712018abd42d80fd04cd4262e37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ms/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ms/firefox-162.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "15001710a35fb6010a69750e45aa482e93eac5933d31e1bd9dcabdbf442b2aa8";
+      sha256 = "2a60e913692d09c3b3ac61cc8244b610c83da1fa74e24df12544aa1284d2201c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/my/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/my/firefox-162.0.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "44c248204e2f4625c6923ee1097e1c62a687463aa52d39034275c6559381ba25";
+      sha256 = "20a8e6980e4f21ceb746aec5a1b9920c2ee42beb8b9a24d22b39607a2471fce2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/nb-NO/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/nb-NO/firefox-162.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "a633198c86d3f05e6813cbe0d98d25475038c277344c833924a98f8d76eb5f5c";
+      sha256 = "c75bfebcf097f8f4b6030f99187bbcfa24f3f8585c8714cb7a60df27e2659fb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ne-NP/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ne-NP/firefox-162.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "b8987227a9aa5c649fd28977e020349115c67b33403611220f97763554380e2d";
+      sha256 = "38bc2cde05491e014a673761f2bb3959493586c2197924d88338c84d8b663e5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/nl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/nl/firefox-162.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "a933657a7df7835fd19a5dfabd6fa70a51deb725f87942efef189689566918e6";
+      sha256 = "43f40881541853062d22e3dea1dfc7d45ade6e04d7ec7ffa68e8d813599d39ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/nn-NO/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/nn-NO/firefox-162.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "6d16e46cc7efb82c62bde09a7127df7d1f87d0888ff792124b67882d18be9725";
+      sha256 = "afe356a4e3a7c53ad211c04d1a215862285c4325896a535ad576a23a5f797268";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/oc/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/oc/firefox-162.0.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "6cea5e9485a755be9526d9f5cebe088bc682cf5afcd036a0ae5369cbc9cd0052";
+      sha256 = "c56c4ba834467b7a08a910c80613f6034ec9a51282ef558778aa8d3416ed1a4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pa-IN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/pa-IN/firefox-162.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "c09ed5dbdf103bdf0bcd21fb8500bde1ee026de0b53a6655aecd6a99fa4e6548";
+      sha256 = "14631e0bb350537b679c45a00cdd89d29a7b6b50933d216c2c22d3a9c66e9d95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/pl/firefox-162.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "e664e4711b0bb37aecf66f63884481b123b2e611f3c6f0b1b62d4d51040cee08";
+      sha256 = "b1ca5a9fa46a552ecc14482eeff71fabc70e1953a9c12d59dd4dcac03dbdfcd7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pt-BR/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/pt-BR/firefox-162.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "896f7b5fd3589ff430c7a54096bf85b452788ff96d4a758dbfcd9041b40274b5";
+      sha256 = "9eee8a661be8b3410d10a9ef0bd82fd14b370aa27fad65cede3c26f4098a498a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/pt-PT/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/pt-PT/firefox-162.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "dbecb429cda2f6007c282299d23f464b2201db2aa5a08cc9ac79c2ea63cc8464";
+      sha256 = "c5ddc4a121dfdefa69d820fcac6fc2c320c642164c7a219b4e9f18e90e0c800a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/rm/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/rm/firefox-162.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "30dcfc36d5593a8f63853c10fd496f4716a9644e88c1b9953dbcc551376105af";
+      sha256 = "bc97e2dfe68d837ca676ecfb89fe4cd6416e3e25c236895e8ba9140119e2e978";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ro/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ro/firefox-162.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "7781f4d51290bd099072ce7f4ff93e67b6f292905398950d0086b9cdf6d9501d";
+      sha256 = "8125b58571478613b2f92c545923d43e53c87249dac4e645ff0b180283fec03f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ru/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ru/firefox-162.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "256847d98c4f140154646621d6543c9d5df9fe883fc6d831b22d5bd61a9b327d";
+      sha256 = "484839fecff76cf8574727924bc6d3232ccdd1225fbe32a4b3528cc10d878f22";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sat/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sat/firefox-162.0.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "6ec0be00b4e261e4f95d0c8916c7e3e6df652685331f2a88c2b062de82cf9690";
+      sha256 = "488bfdc16416c6090419d6af113e91bbe4e5f5dc6f65f58df8e235899ca92c8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sc/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sc/firefox-162.0.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "6a7734144957be18c87a068bc423371008bfc85b3f1f0638fc1d7ee6959f4400";
+      sha256 = "81928b1656e97ec75494c702f0df760b1d5709e7a8ef6d6bbb1683a07bab9b20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sco/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sco/firefox-162.0.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "2935c2554a78e4d269f28d90471bf2935e830303328cbd3b1fed02cca2c4aeb0";
+      sha256 = "dd870e02096760669bf94e6406694f61e1f97c2c6478c3c5a8f3c5d9e1b64fc9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/si/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/si/firefox-162.0.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "557f11bbfecf99f618504026d2e1be0179ac55dddd77864eeab1d8a1c524e5b8";
+      sha256 = "9fa8a0b5974c119660629bdd9a6d2e6656c63e42a11726e30fc44bcc0b7d7650";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sk/firefox-162.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "5d798727f729e579f52d048f94aef64264c1f0c6038fbfab31a522f5835847e2";
+      sha256 = "ecf9190f7421ae6d6656cf97e7cd9844483019a982e44e5796a4a9c4ad9d3256";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/skr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/skr/firefox-162.0.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "03658984af551d8cae7c9e658a5d6ae9ac1099ed74da93e8e5b57f9ed18f047f";
+      sha256 = "87f1887c60cb1ff5235648bd64a3f0e7375ffea365d61f96d988d9a47ba21d98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sl/firefox-162.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "fc7eaec892b6247a861291ce490dcefe8c7a366135539496b5ea2cb9501957aa";
+      sha256 = "119b10a6e80203e014bfc0b17d62dc8f67ebe483cbfb926d9afccd0847768b1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/son/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/son/firefox-162.0.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "0563634ac245fd7566b311bf6eb907a1d4fd6508fbe7c6f85fa07a7bbfa01746";
+      sha256 = "94dc725d80ae3abe2077a34ddd4e57e7a3f335cfd49d5fd842d9650fe91de232";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sq/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sq/firefox-162.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "7e84c84321f037424469b93b02428facc1272d912b23f171eaf23911054ccae9";
+      sha256 = "3376d943f0f85e285ffaf0dfabf8a56ee7a090dbb225b4872b958c0b7b3e0cab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sr/firefox-162.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "d67f7a10245e509f3b78eae9601f5a75c4711074aeb3885a31c760d82936a710";
+      sha256 = "fec2a093e650442bcd278734d0dd840224466f8c15deb2c021147e9a4acf18c4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/sv-SE/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/sv-SE/firefox-162.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "80427225421ca5486c247c0e1a370f9a12d9a628d0fba7083109d53bf728eaca";
+      sha256 = "8eccb5c1dbf93fca0b93ed6e2925d4608a68dec20ad9268d26a0c9df97c38e1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/szl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/szl/firefox-162.0.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "4b2b1e67a083173d59c678ca22dee0f58e0e311572c3e97d00c7c5d08e1c6a40";
+      sha256 = "d04c1053cd13e544ff424f2863031fa751e67aeafa4df933c32024378744d6b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ta/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ta/firefox-162.0.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "a5348bc9c86082f835f70129e318870025f5556a417a10aea84736f945e39296";
+      sha256 = "32f0369bc1a7c59c1c86b21cc7581dbac2eff9352178f9841943cd86b5a1021b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/te/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/te/firefox-162.0.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "456e2f3e5fae0054ef469566086bc545130a4bd9d5211286672c35721ac7b3ee";
+      sha256 = "3fba0e74a50b342f9ffd96fb5e8564c8aed2f3e042433f20c0245e7e1ae8bca5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/tg/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/tg/firefox-162.0.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "db7d1dc1672a726b9905d5f5a509cd013d2e99ae6f4db4ae068b380f46a2f364";
+      sha256 = "16af7032bebf78fa5855ca2780e79715277c48645370f71c849a05385de46d04";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/th/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/th/firefox-162.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "c77091661a6188e1531f796cc7cd9f1d1816e6c0df2c6536db1473bab7e5b20c";
+      sha256 = "d8f7079495e088ea386965c4a28a9a2a18148fe1debedec97e0c8b17c0bdb1c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/tl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/tl/firefox-162.0.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "0077f230d58dfcae90e07db3aae317d731e905ade503da2f21949d74f4d44bf3";
+      sha256 = "30ee1bd92c73217e8a7766fe0bec7a3c61ef6d890f038008e40b4b5004c318c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/tr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/tr/firefox-162.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "41ab7f93b4ed74a496d5a4bb66b3cc3b110b4405a638fcea1a7c4fee1d1722f8";
+      sha256 = "80c0db4c19507013960f6f6129003545f31f00e3cd5a902b2514ef7619e65a7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/trs/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/trs/firefox-162.0.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "2151a2c83ea5d2d77f06dd31a9e7fb43309d88d298f64fb3e50ae439306efe8c";
+      sha256 = "50f932f755918db7409823d4a6fa554597e4fd0f89013576e9ef6a65fd5136e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/uk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/uk/firefox-162.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "d9eec6f9e7b454bb870c8d20752d95d4408164f0ffd34ebbaee699c454b6e741";
+      sha256 = "2947e8f4cbc97191e131e980bd7ef15eb4ff6b824a51550c85409b1069443d25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/ur/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/ur/firefox-162.0.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "20478fb563cbcada43e78c8d88806c3cc14d40130ced57c79789b933df44b138";
+      sha256 = "fd60188ea22a13d5ed6201b79d240ed9c8b35c8b5ddbc510bf5795e1faf7adba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/uz/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/uz/firefox-162.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "8408b62b440774d75adc0aa7e395375381b6fa588a23576398fea3e320a62718";
+      sha256 = "76cf3d1a4d5a2de919c2248821fd02c58d3e4cc07f28b272ddf8ca773c12af0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/vi/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/vi/firefox-162.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "fded5ce6e78b5b538ca4d9bde0a9c6be57d41e01c31cb20d952623d3119474d4";
+      sha256 = "d3c063b18fe475302055dedcf344ead329436b10cb55da46f52cbadbc2d3af8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/xh/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/xh/firefox-162.0.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "0a76c3a17327787a8ec83686234cc506a595400b1ce2bad13a81ade3120a51c5";
+      sha256 = "8a4e5245cfd25c45578322bb61dd4dcfccf03b77fbbd702414d2e8396b50f3dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/zh-CN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/zh-CN/firefox-162.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "50ea2873469999c7e5a4d1d93f8785c1a3cf98a6a922672f690a52bc3cd3b618";
+      sha256 = "142be8a35d7b57f59c9a84c2fc3120577b3084a67bb37ced1685d7d2a21aaddd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-x86_64/zh-TW/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-x86_64/zh-TW/firefox-162.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "e7b10948ef478f1b9e38f739032c4c7de18193b03ae807c92958766c2c2f6ac2";
+      sha256 = "17073eea32b2d07a01efb2fb2f8118c8280c6af44c65f4df33cf957a0f5a8f4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ach/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ach/firefox-162.0.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "24f09d58aed1808c7aa9366b581b2d19693f25370c87fe234bdbaa450e11e0ed";
+      sha256 = "a33eb94cabf6d80fc0eed7708507343f4af61130ac5c44c2fd0aa523cebd101c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/af/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/af/firefox-162.0.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "171e8f6e43976caca0d2eadc1a8d00f16460f389f1ae7a3568c718de2eaefe18";
+      sha256 = "0500a18d032afe8240be3eeb220bf2c856e56976abdb25577dfab66f80e83bf0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/an/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/an/firefox-162.0.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "48500f3a2680b9aff667ec1a3e06ed9cd1568504814434b0e3bb5d7c40a64618";
+      sha256 = "c451bd5d0cb0114ac9a020f3894849bf1b43f49c66f8aa11b5b760c9fa05054c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ar/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ar/firefox-162.0.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "b74d6bacdb235789264d52ef10cc46a2ae7c680f771b86e4a5a1ffbbd91fcd2c";
+      sha256 = "c0e02c2c62c125d56f1c43fa5757b853c0d08190d46c1aa4d16446878c5582fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ast/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ast/firefox-162.0.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "0280d86cf51bbbb02be16b7f2099d2c0f04e294bdca1bcd6af896a930098c8c1";
+      sha256 = "d0bb4e8ecdaa5317adb09a3255bf33dba4a68e8e26fd54a76f4616c660f596ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/az/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/az/firefox-162.0.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "3ba0728f891405de43dfe6d1ad9fc097f0b6a329ee199b68d1a97ba82f07be03";
+      sha256 = "f83f80e7b2ea4dd89112f18a5fa575b8cbee4c61fa15d2e0e36ad99d1867f5cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/be/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/be/firefox-162.0.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "52d08d0f15fd18b41aa9d5abc4d58d37600bf4b90bb6854168bab0e5c04044a8";
+      sha256 = "1216ec9393e12935f78db6ad69eb7838b2000569ac79433f039a96f93d73fe0e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/bg/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/bg/firefox-162.0.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "e98c630c349025600ddd46e7a1ea140c5787684a2e39b3d4158837145996ff53";
+      sha256 = "5bb0a30057ae8521145cb9e8806ce663f7f0eab22014e651db77ffa59f96da0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/bn/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/bn/firefox-162.0.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "40c87d083d3c73b9b7b71e4f3ac5f50125de73a5ec4b1db999ec6b894add797a";
+      sha256 = "5a5b6d6f26dac9c5e918ec220461da248222419b236e0445a54918640512a11a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/br/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/br/firefox-162.0.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "2417166a0aab7f54cb2851bf24ddb7f882f9bb61800454ffed70e1cc1f89154c";
+      sha256 = "bae5707595c9d06001e9f24abd506f7c69ef9ae98d943101417829349cdee029";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/bs/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/bs/firefox-162.0.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "da9d72162f4f6538634b90c3b14afeeaf4deaed2cdb4355d7694fa9029a13aaf";
+      sha256 = "bb678c9dbb40e4146219c964dacc977bdbb450be535d1c236603a4478e9be8fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ca-valencia/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ca-valencia/firefox-162.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "2e0dd6093b3f12610801e285af341ea7fd6a7e71aeaa7dfa9d7d7558098fb8cb";
+      sha256 = "6ee53c72fcd74b6958db676206437925aac0319f6eb6f7f6ba278c9ecb0f1602";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ca/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ca/firefox-162.0.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "7cc480cb4d77d5ef8e91edefa81ceb290b75f6f93338dc254f6ed7428daf04a3";
+      sha256 = "4b4e02c1aca7ce879ab866494f05107e4b10dcca0992b0d275c38f388c7a211a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/cak/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/cak/firefox-162.0.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "4df8805b7fe3819ac063ad9be9443ef77cd355dba80dc2b3f92d96fbeadb2e4d";
+      sha256 = "8370b4d87c29ee075f6f23a4076a756deb4844d8a6f3da74e6d2dcf4de0aae61";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/cs/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/cs/firefox-162.0.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "0cefbbb7a9ea7055fa4681f1f4442d7e6e2bac66e4f96bbd30c82d0d1c7f7d81";
+      sha256 = "83fe8f7f66fb4140553cc61635b7e2c8bf9a3532564d652e998095f7ce2f7564";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/cy/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/cy/firefox-162.0.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "1bea1e38a907bfead26ddab6a9f045582c992008cc72d02df2ff76537f80d584";
+      sha256 = "ebca956adeb14d3dd10149fca76c46187ed1933f1c868f83ae6eb69923af5eb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/da/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/da/firefox-162.0.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "88e6e5fe66a1299a254e1936c4b925692d37542737d19cbd3fe9fe0206fa91a5";
+      sha256 = "8bdf9135ec742a3be8ed98a483953c6cd9ccf9651f7a6c8c0990c9ca8ed2dccc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/de/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/de/firefox-162.0.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "4e8492f23265a85d217db330357239a7c2535fe0b512e8b7ca82266738429399";
+      sha256 = "f4d4a3dc80395ec4ed81930ba7fbea751a7c7253a168f49ca0473e4cda11d972";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/dsb/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/dsb/firefox-162.0.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "1652745c24fb23f68db81a3ae9a531314cecbcbf8c24622467c5d9ff26a57e7a";
+      sha256 = "5785eb4736cf56ee58a4bfd8e071e94e8b79ecd203e8269d3ce86b9a7b903c2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/el/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/el/firefox-162.0.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "d9935d82ea0ac6a16d848d5327d71764871f860233828ad7cc670d41411ae508";
+      sha256 = "981848c925bc3d220023e7127da80fc2112ebef22a0c195634a0271a09f25246";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/en-CA/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/en-CA/firefox-162.0.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "aec65db88bcca1af5dff16bed11c4c2d0643d9bb733379843bb8d372ebee5fcf";
+      sha256 = "66dfd3cda487d95cdbe6dfef034366554697faefc26c4fd789ab13ddcbb1c8f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/en-GB/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/en-GB/firefox-162.0.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "5f930770aaac7327fbbc162b8602f91471cfdf1727e9d0e7758ebe8b2cdef1a7";
+      sha256 = "8364ec49603ff08faa56f3a7c0d69bff95d8bfd75fd3e2fde9cd664fb82a02a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/en-US/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/en-US/firefox-162.0.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "8823be72d0b519f73061d3010728d6eaf2be49ab5c28b310c59cd9efbd391a6d";
+      sha256 = "33ba86ddbf361fcc55e63dc4133370de2ed2a46d51f7d87bd753936aa54d03ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/eo/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/eo/firefox-162.0.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "20af6bf6f624cb8e9a88e964f11c22219c52e53e74322e80f429673a02e72bc3";
+      sha256 = "b0556d927d30ac4ec0f701038c4dbc0722f05c1dafe380475061e3c231e00614";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-AR/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/es-AR/firefox-162.0.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "0ae8a16c727fb437fefbcb8763a0c0caa247a6bf4f858cdfac7214efaa7c04a3";
+      sha256 = "2ba2aae599510d056bb85343e88f014ec44a638fa6e647f0f552e3e9bd74eb11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-CL/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/es-CL/firefox-162.0.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "0f6de016d9c6e7b761c6713d26b5bd73297a9638cb414398c7379c1d38d25bc7";
+      sha256 = "68d74318586b235cfde1d4cd1c67c508d880161f25bafbd9652706a18d7e1cfa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-ES/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/es-ES/firefox-162.0.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "319a201b95a18e0a5cbcf5a06493b6644343afc8ef94b9b3c97a0b78f0c811ac";
+      sha256 = "a07c3da2f620f30b5c407b5058fc42c7c7c6dfba857e650be2f78299993a0743";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/es-MX/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/es-MX/firefox-162.0.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "fffd37d6f383db1419e83885f7587fb5e42b475ab31299523c0e4a62d269c775";
+      sha256 = "65143523a2e299023ef4881d7dd12833c3def6f884cf3d3f3181dddd100691e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/et/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/et/firefox-162.0.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "a4bc94242217fba38c6c68d4e0a1a8c19d07e3d8f50a6ed5ae40f3172e106063";
+      sha256 = "4d0711f1d56f26ac02e347c916686ed987c14e41ad9fac3e60bd73004cf8b534";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/eu/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/eu/firefox-162.0.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "b961d9ece2506924b6e485e20bd697e6ee93dd80d8e830ac6fbd0161b5e3ddae";
+      sha256 = "8ff91a5c2ea865346448a8424f53d3cb52a1e0f3bede9222c9dbf05053a104d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fa/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/fa/firefox-162.0.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "e5bb2352c5cee076fa121099a840b918e3b40f86ee40315b9b16bb65df1dcdd7";
+      sha256 = "bc076ede9ee10d79ff45c4005a92ccd79afc73858f72157f60c1f260ca4fdbad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ff/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ff/firefox-162.0.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "998ab823686738b0e0183d1e1c2a0e824222bef6b0d3594add3b4ee4050a01af";
+      sha256 = "84ad227ec876e738f3020b388a9ff193d100a78c7cd2bfc794be07f44f353098";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fi/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/fi/firefox-162.0.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "7a5553578f0ffd7952813a7a2d8a4da46b7eedced055e7e88cad13c4a9776b77";
+      sha256 = "9d5f2f4f819de268c978fae1983e1d7b700b836a8a7bb0cf6706fa4966602184";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/fr/firefox-162.0.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "1c0ed853666321a7ef27e269f2d327ac62f62d1a0c42b094a092642b93ec8043";
+      sha256 = "409c3fda424c423812f4358a2c447ce024e5a8211330f61d089b781c7ed4a92e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fur/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/fur/firefox-162.0.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "698ae3d20bddf1be289f61a23a8b2c54c76e7a92e1a8483147f20de3deb175bc";
+      sha256 = "7f7cfe9cb2e2967ee1b2b2cae19450385e5634d8ea9722b37177ee5ee49a9c8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/fy-NL/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/fy-NL/firefox-162.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "6d46f3c23443d347eba921e5c45a3e96a77ae30a8d9948210179304db29421da";
+      sha256 = "53918338a2101458cff8ac889081a28d31d9d0f6b21095d7c52ef054f04376a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ga-IE/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ga-IE/firefox-162.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "87b2f8157f89da005a3c7b2b366671c425553c5fb80821b02460bdb8685078dc";
+      sha256 = "43d534f6932ff8dd9c3349d370991568447a71fe09702f056f409b60201d2833";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gd/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/gd/firefox-162.0.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "3e8f9f7ef45840b6ea8ab937d4667c0c6f7e1102d876513f5190a01092dc40a4";
+      sha256 = "281f67bfc908fbb9aa7c9421440ccb689cd97a9e06853e8c495327482c776ddb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/gl/firefox-162.0.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "0f817c687ba158e058256877ebe5922aea29c9ed48899b4dced0bc96e2759e36";
+      sha256 = "1bb8f7561d48784f4fdbb448529cb9d50bebc6834db6b3a0947f811544bd0530";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gn/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/gn/firefox-162.0.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "fc9905ce8a8b7133f4d71aa0e2bbd751be29f642af164b00d6a22e4f0ff85353";
+      sha256 = "4a808356afe94b716fbf86d34376665c66c0789e01be2a735a868dc8466c6641";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/gu-IN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/gu-IN/firefox-162.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "5e80762a57de876a09434353266954fcacc10152aa4d8be469cb909ab70ec427";
+      sha256 = "7cf1fb14fee407a3af44258b24c67526cb5f6c6c754f9720161896200755f061";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/he/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/he/firefox-162.0.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "ebf314ae16d453ba500506ebb98ae937727d0bf793744b95e36b05395865ae0a";
+      sha256 = "d3658e39a4b456f93d3093b3183358016959ff3448612f4a066128ce78de4b66";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hi-IN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/hi-IN/firefox-162.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "13fb9e3a1a96fb23bf0b82492b747cdf78e414e7c9faa98328514357cab7d5c1";
+      sha256 = "1515bb95a00e88d7963f18be07103df7e642ade7efc664e94a5d924f9e510932";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/hr/firefox-162.0.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "db082de591753b228360b5e89064eb52941cda06ae28223cf672a9e5ae0a4599";
+      sha256 = "eb93359542dfe79a1bab432c3bd1ac5696e67a19c73e1040a57cbac6dec96b19";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hsb/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/hsb/firefox-162.0.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "1108ac3f16b9f9be56cafd221226ee93dd560e53636a55ed08fb73baa087a212";
+      sha256 = "3a78289992ad225f26c6cf9b68e9299e8026c19929ed600041a142528e9129e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hu/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/hu/firefox-162.0.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "be075819e68a1e78e5730e0f986fa40d396a9f5bbf7ca5ad95082c7492e8b5d5";
+      sha256 = "191d8fc6f8236a587d0f07a6b7d64e5a2bde42c382a2867bdccf9fd4959477a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/hy-AM/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/hy-AM/firefox-162.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "b1b6002cbc1118d10e4c0f3e2fb9ded7c2daf4b138e80e243628ae940f9abaa8";
+      sha256 = "470917fad1fb0aa1ecba627021e16cba7a6f95de4b67eaf771ee245d7361777e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ia/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ia/firefox-162.0.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "4d9b871bda073fd3a6575579121940d8fa60ea39a4ab2266f9978e368eb07e17";
+      sha256 = "39aee4445212d66f60b1c40ce18cf5fe404d595d97156ad6e9ff97c4b9f1cbf5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/id/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/id/firefox-162.0.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "27ad1a513426beb6f4cb8312bbecb757fc5b1819df81118183838e82683c1911";
+      sha256 = "2191d40f38cad976613adacff76ba68c2984198d071385eaf81d4dca36c62009";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/is/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/is/firefox-162.0.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "768da1bae31386ef8f4f22aeac9bcb7f6888fd160036f50e5025fcaaf3b745aa";
+      sha256 = "50c19e80c686948905638efacd5da79057590c9000a1930348521a0a3ceb834c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/it/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/it/firefox-162.0.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "2f805da96be6fef55daf2719da862bc202bd911347e7da8679100b81ff037a57";
+      sha256 = "ca5dc08bc66d2c803b0330012cf1369ed196d500ea49ac91125cbdd3a3741020";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ja/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ja/firefox-162.0.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "782a610f5f0881fa65f05627db8795c3b7be82514ee8de666b8e09d5539b2b85";
+      sha256 = "ef049d4f41a1cdf8d945c64b1aa2a4550a69b07658808e03a3a64a58c6f8e549";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ka/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ka/firefox-162.0.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "6bf6c994fb1170a70483a6cc0949cbb0b5d94e0a8837be68efaa13ecdf6b50e3";
+      sha256 = "5a3e902942b99ff8ef5425c4606503c62b40eef1a523b7b48bded43edfdc4229";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/kab/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/kab/firefox-162.0.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "5d0edf4ea37f6fac8ead8ea3076487776a4b14731b1bcc06e15983101746c4d7";
+      sha256 = "96ca8e1374cb905030a16649c8d9034c3f75f21934a7f1c8dd280ee52f3c4050";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/kk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/kk/firefox-162.0.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "f2d5288d69efcec9d673976746891ef35493d145ed4f91612b2bd6f2605cbac9";
+      sha256 = "a4453b9e40344c17bf6a7c59ed4da59b9df228561caeeefb98ab18984e22c95c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/km/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/km/firefox-162.0.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "5f82b8eb081529678baba0c8a13f92e7422c3b9395511fab18fd3c7845482a1e";
+      sha256 = "66d27b14129609b84292120e472b3ff158a733d355175c4783d90d9d98fdcde5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/kn/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/kn/firefox-162.0.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "e1477ac90581fd8971f3f7d655312d792c3682020dbc4626f330d4ea9385354f";
+      sha256 = "efd427de54fe9cc70bb0d8abc97c877005dabc9d3ea1cb1633f9daba4a8973f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ko/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ko/firefox-162.0.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "6ba743027110bf4ff016d2ccbb68724620301864b818627b4d13dbc880b3e0f4";
+      sha256 = "9c2f4acd950dc2201b14e3f7a81c99815ae3485e4fdf03f3981fc16ef3915945";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/lij/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/lij/firefox-162.0.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "d156316e92403d4badfd509dc664e6bdff54c38633c64a6a1f61af26f61ac600";
+      sha256 = "c8ae7a1ee336550bbc310a1929e8b4546375d13b93a9a37b0602c794f81aab6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/lt/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/lt/firefox-162.0.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "d0f1cf2c0aa077578d613c912f841001d57bc851e2c3d129b97172c6afaf4389";
+      sha256 = "ac262796ec7b0c4527cf846ed52d1e96346f75a32a09103ddeb703c1892c4e7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/lv/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/lv/firefox-162.0.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "bf682617e14d699d5647d61ce7915a97ad336a822c7d1c57e2decd057d85d248";
+      sha256 = "24bcebb3f9515508ef38b09a9997e853d1b0cec9c8e827c94e0ab8e0b611c553";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/mk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/mk/firefox-162.0.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "7c9ec2644b8b43c2950e0d5151f638a05430cc86c41bf815153e6f15c75ee759";
+      sha256 = "749abce4e54d9d7181865c76093cf8450c49741f6b371556653cf516354b5c5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/mr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/mr/firefox-162.0.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "19f081714d7065ec1b1f4d0eaab4cf88693445a9b5c59794e8ea61f3acd6c6be";
+      sha256 = "3933e3e99aa8e5dcb401359cb05f085aa6f07c5b0cf9c6764bbecec1cfd96e10";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ms/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ms/firefox-162.0.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "5f69dd53e573debf33d070b956eeed6201f1e74c7a3020c7536a3fe1935f674f";
+      sha256 = "3c470f7fd2ac5fc2a2c9c79522e5e9a3010348c43f5972e5271ff0f487569775";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/my/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/my/firefox-162.0.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "615f2ddd837d20ae09c52effec01a05a968bdf5a2ae953cb25f153dff0cf611a";
+      sha256 = "b731d120e0eb7fdd1c2bd776e929c82a9fac32c67e4da023f3300f015930008f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/nb-NO/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/nb-NO/firefox-162.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "8d98b8c0e9f63629dc7fbb01b177a74059b081ab805bca14a6f97e6d9811400d";
+      sha256 = "d3e72b409898c65e3173f1283be735c9a2c2ccb99219b83951e5728c2cd91c1a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ne-NP/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ne-NP/firefox-162.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "be7e696f371dfa60070faab39ac334ad33271bb5b493547ec284a0eb1e51359e";
+      sha256 = "0c6e8a99d3e250ce03eeba5191380445d0e4db71f687885bce9beaed4d58db55";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/nl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/nl/firefox-162.0.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "3c2c57efc87012b8765215dab2fd63ee322546b6e0bd0c2c628fb1e3dd6f7174";
+      sha256 = "c747f1b26546ea97a168ad6096dc902bd9734d1a9ae1e33109ae3d05056ef00e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/nn-NO/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/nn-NO/firefox-162.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "f8e06bd5e0120af40f77778f1e6b7cdeb8dee7383ff9e7d4f2b7c001937f402b";
+      sha256 = "ba6860831dee85d22734dabb433468681eecdf7e16d5d0ae8ce3fb4447e9e313";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/oc/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/oc/firefox-162.0.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "a76c8b22658c8cd961f2f1e4b5dd7a564be8fb286dd43658ac4e6a114bd9d4f5";
+      sha256 = "be12e6533879c06a7e96d552cd420719d6703c151da8249dff628ffcefc4fad2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pa-IN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/pa-IN/firefox-162.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "f15183c4a2e7d3d5bf46b1c96bd1f4f0ad04b97a3d94798ddda84d3c19ee438b";
+      sha256 = "9721577444bd9b26235a2594dfb9e824b2cddc11886eda8185bb01695180e9dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/pl/firefox-162.0.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "ac6184a519a758151110a5bbaef4300e97f8ba8b9f445f1500e21d28aabaf7d9";
+      sha256 = "f4063e4610864e84ee686b5d54103ac7732f64d708bd3e715cee9b3af69c5add";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pt-BR/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/pt-BR/firefox-162.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "e3d3ce7f2e9288e1587f92238dbc04a5a392a604735126036c8dcaf8c8e42743";
+      sha256 = "969492a51e91cb3f9014987dd39d789739cbf1b0d5de3c95960f44f25760c9b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/pt-PT/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/pt-PT/firefox-162.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "d66027ce843b5417ec384e4c7cc2ac229729fef45ef363b7297210e106af13ef";
+      sha256 = "d165f046471d0b2c64ecbaddc86e968103b533307090ca8520ea944c51933084";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/rm/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/rm/firefox-162.0.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "12980e43e0bd0593d9adb5634511f1cea5fa5e2ef3df7b0ef0ab05944452328c";
+      sha256 = "7fb909417989ab418b56a117bba1aa65437b5b44ccce927610d8f2b5c7436629";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ro/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ro/firefox-162.0.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "492c67ad06ace5e74353b950b8eccde363c14813ad0206eb22d6433e00c6b61d";
+      sha256 = "1f5721dab02071639459b19eb3b0fa06950853eca13da1407ddfcf2856c0e57f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ru/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ru/firefox-162.0.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "a89caed8642747d8673deba156f6c53bff6dfa77c103549927172e12b5f79e69";
+      sha256 = "6626bd5d436bae7e31e27a1079160929ef446506a1931c9615bb514c64dfc792";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sat/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sat/firefox-162.0.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "2dce80a919fa6d889fa9680bb3894359e254c1e2e61e6789dbb93f3c795f86df";
+      sha256 = "fdb23338b8c98f7381ca57fa918292927d36f4ca5f60ef8f6e1d656b1d3086d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sc/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sc/firefox-162.0.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "6653fdfd2563635460ac3dac4517b151d3f6fe8b27e32c55065c31d4077d22d0";
+      sha256 = "90a04c0a6afd9fa9390ed6f962041c1b4c8951ad2686571e3104c7811bb84cfa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sco/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sco/firefox-162.0.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "b5d1c73ad24ca2af818f0fa5303d8ae06271f638d7f660f5b11678f42878ab83";
+      sha256 = "86d9515932c240055c6b7e5cbd4b5a1ea14d754370808ef69a553050f5a529f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/si/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/si/firefox-162.0.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "d0dc406173bad16f339a3228ef7135d15db17baf8130c145f6cb76eac7284c18";
+      sha256 = "bd43843a6ca50606d8eac5a0a2eebcc07521b2917e000ef2870c5ec37e363128";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sk/firefox-162.0.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "a8644af8e915c3d5dc08bdb0e438e03100a29f3ee1f5e9f034a0ef2c35d1f5dc";
+      sha256 = "fe368594978b3ac590b5b093054dc0522ae5ab465ff14f3a13da851c8ac9d25e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/skr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/skr/firefox-162.0.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "df01f7ef949cae5b523ebf8c51c5bbc51c2a3495bcf908cc261ee6c6ed18f4cc";
+      sha256 = "032b86c586bd255a97333d80f8487cf31af518c096145b21fc582594e4af3f56";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sl/firefox-162.0.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "010d347145e6a98c33a7af8e96faa495981d175efe7136b793d38e384fff3517";
+      sha256 = "658b79b32aa874bd0570335aa1c3c0e39bf48bbdb0c32c054f0cbfb90d1d60ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/son/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/son/firefox-162.0.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "0f5418d53e830e1d5468705808b1710213cb35f891b2d16295eddab8a2a98e7e";
+      sha256 = "f22cdee67206d6cb0e1ae8a96ff6572bac615d1f7036533b80c7b76e15000a34";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sq/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sq/firefox-162.0.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "7f608a4bd46709fad83684e77d275549819d1fd4912b575b04f376eda6b774f4";
+      sha256 = "23b7eae4023e41e49c36162899b2ecced3d52e6a8019ab7150519d1d202a2e4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sr/firefox-162.0.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "faac85801b063947644e7e2303b8a1626c50d7a57b1eb10c03fbb080764eb55f";
+      sha256 = "1da8c536e3e75ca4b4ed883697fb9abe1786dd0670b843a2a5f62701cd1754b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/sv-SE/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/sv-SE/firefox-162.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "6bbeb8a46f5c01bfbbf80159dd70f58bbb0eb89b90ebc75ea443fe79165a2480";
+      sha256 = "77a8f47718c38cb8c54c9d20f53a2b89e0274069473b9769558630cb3fa27902";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/szl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/szl/firefox-162.0.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "a55dcebc8aea1c29fb3b3c8d47d23cd74ba1de2edc1c56620c8dd8ebe99a6f8c";
+      sha256 = "6dba4c61949f3b83448250ad5b66e5aab33d14180fbea7f6063c1b3086de0091";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ta/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ta/firefox-162.0.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "bb232f346ae6b01230aa527ea0959f8a4b6a8a26850967babac39350d859fe7a";
+      sha256 = "3518b830767b9ab9fe122c6ac07833e791d0818d9e4a5cbf9fa9c3434f8f850b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/te/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/te/firefox-162.0.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "3efb62073191bcf0988733d25728c77883a1cdf24584b584db9db585b2ab90fb";
+      sha256 = "ae1336c80ecb9076bfdf3848a482e59cec9ac8a61393f44f6ca7b6eb66bb7e86";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/tg/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/tg/firefox-162.0.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "dba3b5a6e95c52c5c80c2887eb8525efa348f1b4ae42dbc2079033f172ce1c9e";
+      sha256 = "a7dda1b82936654ffb86d26a339776b9b59b506765ed052af4d35bde2809894c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/th/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/th/firefox-162.0.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "d7be9c00fc4cbe5055c1dc04fcc77220fed43d706b8832f2d84b33847ec1ee45";
+      sha256 = "7b8dd6eb20742cc87d2b8b7a862f5cc645596b41479dd3c4e967e24d5f17005e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/tl/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/tl/firefox-162.0.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "3f9ff53ebe828c5d45ed389ac0555593c6d6267e06aed55d58ac9928945bc44b";
+      sha256 = "3aff2f559713a2affb6b69569e7c7fdeb75a6833335b32cc46b6c27a2aa0069c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/tr/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/tr/firefox-162.0.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "b2c3ce1adb2b852202541473af690b076f5770f0a9af680bbde225cc92700455";
+      sha256 = "f729fe2b6b431b2cf255e5f09a4eb41435019e704fd0fec2f774effcf5d02104";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/trs/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/trs/firefox-162.0.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "5e243883dc75b35224c5bab9d9162005115cc81d8bfcaa19248b2fe2f3679eff";
+      sha256 = "b9ab4db536788103e271af9bf4aefd1d6fb9a459bfb6dedb1c869f16c64483f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/uk/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/uk/firefox-162.0.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "890afec90acc415c68e6de8e8b8d7419f16a8c14df9afc7723ecbf0e3c0d5c1e";
+      sha256 = "6c36282ebe0197ba1f03217d3421ea89de63cce28f35e20ff63ca8bb4ee4f161";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/ur/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/ur/firefox-162.0.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "36a219e3dd3796ec1e58d23451b721e33e2f697cec5385d33bdac5aaa12f583d";
+      sha256 = "17abcacb7999fe3a1cd2e21de78530d2e96a9424c0f1f099facc9dde039ffec9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/uz/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/uz/firefox-162.0.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "eb5884c8dbbb121689ea677cf22a0c2928836672cfdc6e61b44b7547e8aa94e2";
+      sha256 = "6d12667dc9c41c1581c70ba1f17c45e3899c84de31d539cca06423647987ab54";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/vi/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/vi/firefox-162.0.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "8399e8cba1233299433259f7f866a14f6a87656328db4dc47ee85613b099072e";
+      sha256 = "c2e2fdca1684cc1e420256114b33181d47c43f03b531ee63762e665fa6d8107e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/xh/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/xh/firefox-162.0.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "dec05c72e07cfcaa48a4d8bfe9b2145c05143fe7705cdf4442c6216d5019d6d4";
+      sha256 = "436affa31f13417be7f55bdc7b9062014096ee95a2aba4ea9b85a709eb016744";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/zh-CN/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/zh-CN/firefox-162.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "0c9bf23468c6f328a82fa42130593818077ff8e5cae370fa91087c72f010c120";
+      sha256 = "2039abfe94981c7423e432172852128711b597e75bac21606616f5930e40cbe0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/linux-aarch64/zh-TW/firefox-161.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/linux-aarch64/zh-TW/firefox-162.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "5fb1f24e29e66b97a0dc4e452b6769fed710587e421e064d5c3a6826cd7158d1";
+      sha256 = "318e4d02133c34f21d3371ff4c109a7e9397e43ec1e6eb003be989e6c35b240e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ach/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ach/Firefox%20162.0.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "ddc4c53a9204d1de3d9ed839833f03620cdb9c10dd11b19f393e4f26aea1d531";
+      sha256 = "6678b3ad0e0ca77a0fcd5992706c84c7f88d248301e4ca7690c419b2ba7e1a5f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/af/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/af/Firefox%20162.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "009ce078190e6e9445e92b36bb1ee5a78ad068ef2078065ea84fb7ab2ff0448f";
+      sha256 = "b5b34ff97ffcceae641fe58c80baed74cd33c9721a08babe7d3954671d744c72";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/an/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/an/Firefox%20162.0.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "2b7167e17f65c6d740dfeded68462be5436461f78f4b4c0bf998ae414fb646fb";
+      sha256 = "f9e9e8c2c36bf010365073a215e34540efbaf62c8c030ccee0b015ec9565b14e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ar/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ar/Firefox%20162.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "8cede2133b057d89b7e56e63f2ecd6b3a13a769e3abf7ba8b8166e5be5eefa84";
+      sha256 = "8728be6ac35ae955006b4a818903d04e530a02099b6edb7ce84b955cae27732e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ast/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ast/Firefox%20162.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "6df0bc4a3b813486088d923e54506ba55911628c2cb603b879f39552563d9c94";
+      sha256 = "99852833697ca4c060eb444120d8f4c9a418ee89d6705301a4269eb76c002499";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/az/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/az/Firefox%20162.0.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "8c8d1641f7e79bdd7a8585799f11462bdc921a222700ddc0492d33feed61c441";
+      sha256 = "6cbe4d7848f7137333ced3f01c860f6c7e0513ff6bc11f1544b491cf521d2b09";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/be/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/be/Firefox%20162.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "ed39626722f8363a7be59ba0bbb60b2ff513524c350c75c941024d9c84370231";
+      sha256 = "6bb04e3dd4aa706b4a93358181645a8a7c2c6178b6adfc53fdbbe39037743125";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/bg/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/bg/Firefox%20162.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "8595b4627f69b62398e5cd9b9c17ed2fd6f2705bad1dd79fd2c02eb6f8489783";
+      sha256 = "30b2f2c0560f335dfce0ceb84d3ddc2c519fd6879921963260a9c5b47b2be9f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/bn/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/bn/Firefox%20162.0.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "8c049e9aa86e80d4a3745092870561330e26db559f3fb95184fc6c55d9dd8bce";
+      sha256 = "fb7d0d228bf67d9e6e36a8aa2bbc1d8e9e9b7cefbe3d07f96a7e7b88595cf81f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/br/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/br/Firefox%20162.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "65f97d936ea90de9d450cee80c5cbc7eca67d0954539f75c4da8d624c28c4129";
+      sha256 = "1e36825a9bd72299b8feae223c116a45e17904574d7e5cbbbf1dc3189c4cc57c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/bs/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/bs/Firefox%20162.0.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "2c7cd3ae48040c465f019ae715b3e293ac32632c939c11d376e78e7effe9532b";
+      sha256 = "9d3861ef04ededd5d12d9b5432cd609faf19404a4aef547c31b251320ce5c0c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ca-valencia/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ca-valencia/Firefox%20162.0.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "65817caa3d2840d4962d47224304a96b375ced01715fbf5474f7e3d76e1971a2";
+      sha256 = "c4227a69aaa1463726dd3a8978d2b774906befb25fbe44e2696f05ab8b3833cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ca/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ca/Firefox%20162.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "09749598c9e34b098be6cab902d6efbd6a82c336b73ce38ff0d8f00cfa8dab5b";
+      sha256 = "6cd0b2b6059a164deddce03e470d8d037a2045259216a56a8d91d114d754eff3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/cak/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/cak/Firefox%20162.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "7d602ea15d580ce2f4a02cbca82c4e3b5e3b1da5796ab888b65974ace48e9e70";
+      sha256 = "b796caee056b97d5b836a720e95a1d1609de73edbc9b9ecaaeded6a6d087c2f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/cs/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/cs/Firefox%20162.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "073e68a94dce8483171cd9cda3a65d7f371d9c787eb66dcb02f2abe48ea611aa";
+      sha256 = "9414957b87b608650fc5cd754095d5e7ccb994d294d568d872d55fe6bb4cfe90";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/cy/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/cy/Firefox%20162.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "9081213fddac7a72735ff0617f5e986b79be467a6f67c94784caa9e3c72e31bd";
+      sha256 = "0e99789e2a4dada6c7b9f1c68e2d406db047971f020ba7e94a6a0cf5570d40fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/da/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/da/Firefox%20162.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "b8479e0d9cd5a5c6204582ca353cf930af17798fc5c932f9dafcdf851a560387";
+      sha256 = "3d3210bd2b34ded32f593de6327a5a043abc47d91178eadf2e7794fab422b38e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/de/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/de/Firefox%20162.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "a90f15cc691fbb84cefcdfb576b59a7bf564b6e2efe759c22e20c2491b47a98a";
+      sha256 = "184e2e3750dfa96b722c90eef2e5e79c79dcc46ecfc652d8f977420709b9cbbe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/dsb/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/dsb/Firefox%20162.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "20c42fe7ea505345effcfab9be0b851c34e18480c62acff7499c7112a7502eaf";
+      sha256 = "b5a9fdbd8dcb6d230d5eeabfc88368b19a78f8a81c208b9682549e09b75e7f0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/el/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/el/Firefox%20162.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "dc694fe22d4b1ae42005501425df7c9727c6469e0675958f3e2e8b41973acb4a";
+      sha256 = "b1f26ec025ebc7321132017f96b1f5efa1def73305af14dc4772a5a5a9446371";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/en-CA/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/en-CA/Firefox%20162.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "d66243b7b248e488d5bd18734a88ae2b93bd54977bd47b5f2068e4059254a761";
+      sha256 = "d5c56a2927f4deb91fefbd8a78e8a3c0ab5706e915cc4635d9507ca569aac586";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/en-GB/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/en-GB/Firefox%20162.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "5067eac5744a74a1b8fb47b7a1e967fd6ed040e17754c105c1746bd3b4233cff";
+      sha256 = "0f1180e445edec3046c68f5424f08ca8bc0295b513b055df118776aad9f95554";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/en-US/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/en-US/Firefox%20162.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "ca0d765e5c4bbf95015aafedafcbfb3a5dfd610cbf3287d84f84e82812e48956";
+      sha256 = "5a4df3dcf430831b698bc5ba95a2bf607a05401aab25630223261e382bcdd536";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/eo/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/eo/Firefox%20162.0.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "36afdd3d7058e8cbb50c05cf5fa229eb9af077a348d3c564c6e00665530d7752";
+      sha256 = "088bc743af055730e6075167023ceedb8a3d0363e22773ea809caaf4c2d2a63d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-AR/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/es-AR/Firefox%20162.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "c577052144b6219fdd3312c96d1d24cb371d404a11f33db564a6aaefffda566b";
+      sha256 = "29aa9ff53a6bc910ed19733faada1dcfe897d6a513cc59049570db748f209199";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-CL/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/es-CL/Firefox%20162.0.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "cf38bc213c4194c009a6bcd550b6209c7409f0bd6f226713b4ecb884caed39dd";
+      sha256 = "040a3754e7e95c8fe8abcc8a81606713be97c254f0fb8b14e563fd88d5fca294";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-ES/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/es-ES/Firefox%20162.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "9cf611fe877034013b699be4dd29536f1e4a2bc6431ad8b04e3c3301824522ad";
+      sha256 = "f33ca8031562247c60acfd238725ae79a22c5e0705be973d6ac4e740003cc5da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/es-MX/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/es-MX/Firefox%20162.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "c3dab463f00c1f836fbf22f97a99f3d79cea9ca37967f56c5463cb71520f2f37";
+      sha256 = "7ca39b590fbc7eec42c966de5add9d63f6f11ee7915f99560cf89769d1b84c6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/et/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/et/Firefox%20162.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "321f7cd274afa9a7ff83f93510ec5556a174866b6e5d2440bde5f8261b63dfc7";
+      sha256 = "a5bd637c9254353bb1868fa5177d3c16f6ce2369694fbedb93058e0e5bd71a9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/eu/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/eu/Firefox%20162.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "3d1e080f18d4253b8bb64ede81b13470faad9f34818a2172c627c38a19be02cd";
+      sha256 = "3cb2ab29cb60f7dfd5afdaa846fa4930e6f2a10b6a2f9e4ffec59a81d1750b5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fa/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/fa/Firefox%20162.0.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "4420c87fc3d6c5986c4bbc101c7e3611ffd38edb584225a6b2d49825a8b6dea6";
+      sha256 = "a413177a19295da49a7926002d8603171dbf45699ba571b292769ca2493ca2d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ff/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ff/Firefox%20162.0.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "5cacc75f812fdc2dd1bfcbcb5e2bbd6ab6b1ba81b0c5169694ed67f44b6edd11";
+      sha256 = "42cc8f83e6f049c645c3a9db1c8796e57a78c7abe0360699cdafc79dfa71664a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fi/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/fi/Firefox%20162.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "e58f9491f6020241b59ef0eaba7a50b0741e1cfbabb73fd6c4eb51f1fcf4a8a9";
+      sha256 = "542c8bf3ead56049cb56693a3d002a544b12040b855ac7e8ffef9b21b6a67061";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fr/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/fr/Firefox%20162.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "781cf39d9d892e236abca8303da2346dd2ff550428e10988dfdd196e64b7b5af";
+      sha256 = "5d32b7e1f972e3f60bbb4d58de4e379682a086ea187054ed393ba86798a3a7ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fur/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/fur/Firefox%20162.0.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "1ef734d16ad2a20a16ddfb81a0c897d09b16a1d153dd56b1c37749226f98faa1";
+      sha256 = "3ef35b60ddd9d4cd8c5cb6d570c244daeb8daf2f88097b65d15e7181ea896501";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/fy-NL/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/fy-NL/Firefox%20162.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "1982819b7a99d2b0b8780245e2d2c3a7ba353e92d91fde2b04d8ffd3475fe85d";
+      sha256 = "c4b205508743c34af6bcbb672d24667f70e17a5aab775c963018e56211f108e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ga-IE/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ga-IE/Firefox%20162.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "2c2df12a101555546311bf8779c4bad2f390afa3ed5518ce5a512d96bdfc7f05";
+      sha256 = "315f58a4ca4a50e206bdea9b2c9131e3dd356ad078034b064afe423163514025";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gd/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/gd/Firefox%20162.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "970be55e31d0b5450dd3df158aed91768742246b60fbaaa5f485fade9c254e01";
+      sha256 = "9259f4f4a7b3cd4f2781453359c540cbbed1c52c3d02fbaa92c994d56c2395f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gl/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/gl/Firefox%20162.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "6e1309bf54ab01cee214f114392ba439f86e1958e1b70c6d918f1183e4723c37";
+      sha256 = "57c880037364d71f68ee89ff01c7cd28ff5e8a0107e78ba54f06224883eb812a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gn/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/gn/Firefox%20162.0.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "ad9547bfd4a62e1b1a7a3389fe1fe69362fb228362b18491faad4d20f8e8f09e";
+      sha256 = "5829f125e1632c146d8bb83bee16be1d6f5f46cf256bcc596e4d7a16a14cc2b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/gu-IN/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/gu-IN/Firefox%20162.0.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "e10756e37809d56f5d11c8168baae1b7effd082756a88749676475130a5b758b";
+      sha256 = "76621897e104ca4137f872d033e69f9751c4a8ddf58ba99d9693f84f6ffc74c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/he/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/he/Firefox%20162.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "04236878028fcf6e955d4b19c64f06d7a8fcc296a9347e8b84ba50848b0473f4";
+      sha256 = "5343afcd4deca00c2478b2ebe624754b50ad97628db6da499016ec62cbbf6cd2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hi-IN/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/hi-IN/Firefox%20162.0.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "a711961a252afee63f471fa322a88d2c79790dd7626d1340f664c35dc0805f69";
+      sha256 = "cb9af892d56e8d23da7f9c817495b4cb4fe82c023d0901e7beb858704614c406";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hr/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/hr/Firefox%20162.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "24d7081250c7dea9e5942860a82148a66b8c295f78c3ef04a83f528d16559f73";
+      sha256 = "8fbabf9a23e6a7530e4e92fbec359a8f5d2b7c3234f3c697a3d5ea8597234c47";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hsb/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/hsb/Firefox%20162.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "004672d275b14d519aabdf230fae68a93cb404d087d9c41b3c5feb27ae936066";
+      sha256 = "4eeef727f7097498973ef0f3d349199beb6b8fbfce6a151d20fb6d982a56fd48";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hu/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/hu/Firefox%20162.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "f27812a4e4fa8b7fe5e38e3efcafdc98b7465a43cf8c64af6b4845bd3937ea5a";
+      sha256 = "a8fb13b1c76aa52fa696bc36b700c014b8da941721371aaa2bcba016e224f4c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/hy-AM/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/hy-AM/Firefox%20162.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "a6b8960e2fb2d5fcf8f2e538a99f2051374cc1ed8f70dec4a06db57324b14dab";
+      sha256 = "9d8ad26f728adbb449379df1da9784eb825efcb785e3096ddf8abf386db3165b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ia/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ia/Firefox%20162.0.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "bbf2d87c8a87805cd83ee34aaab7594b68f26d09f3718ed0e4bb1434c17bc025";
+      sha256 = "cf4b6bc687e7588f03cf2254125c5e70ad27432f564e0088e8f86406d1ae0c79";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/id/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/id/Firefox%20162.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "f685dfa1156b43f0f12a6bfb0f083aecee4e1b89287b92ed95f779648755c1af";
+      sha256 = "c942bb4b30c6d44f0a0199cfb9468668cd52849799e73dee90e1fbffabdb1d69";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/is/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/is/Firefox%20162.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "f9a3ed2442a056a7dabd5c4e38ed7a9f559351dd21512497f4bbf558fd5412b2";
+      sha256 = "6175a7a785c9f519de2cda93c5d98937658497d4611e570422a6bf0b41bd6a43";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/it/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/it/Firefox%20162.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "c90d134e7d64a1cde21551f05bee4f4cdbb9792d0be1d710e435e95d0df831aa";
+      sha256 = "404e2ce07f80318e266dd611f0cdd246d470a09e4e88727a3d02255f58ec88fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ja-JP-mac/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ja-JP-mac/Firefox%20162.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "2348f590f03896309be7db55db49451f770371c656ad1d395ef99a941379fe84";
+      sha256 = "d16449eab2c1d6c1b3831218090a06cf5dda74e48978d2dfca9862f0a34672cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ka/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ka/Firefox%20162.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "5e89008f1468ae455da7adb72fd6de99bf3fd233d04a2b268f395569dba17d6e";
+      sha256 = "b7f136c30d1e01f0bc4d19062ea5f67a0be7c4d70b119357cd6d8ac901490bd0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/kab/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/kab/Firefox%20162.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "626db7c02df50df3ebde6e4bd2439d870858c37024de9a5453636b69f1724352";
+      sha256 = "5b4390e1d51892c06d62f75edb4bea2d2a2da9ebc9372c0d0fe9dec2591787ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/kk/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/kk/Firefox%20162.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "1b5b3f8add51a05c3ee2858f824e98356ced834ff5b0f318d1c1c9d15c343902";
+      sha256 = "e462d174b90aa172ba2c6db1f5808fed4a8dfef21e61e76271c9cbb10d56c32e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/km/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/km/Firefox%20162.0.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "75347de847696705091ab4cd4a92fd31d0074c0f339c121015f224dce2f38fb5";
+      sha256 = "eb1521fce522e12e92f23759969545bbe2aa285ff29c221734711426e3cae05a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/kn/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/kn/Firefox%20162.0.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "e3fd0b76611a8fd4f0f51141d83d27dedd4cfd3e9d8140a0305b75482426d32e";
+      sha256 = "2343d2f1682405a2ff70599b96075fb174dc80b8a655496c3d6ee600d60d469c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ko/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ko/Firefox%20162.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "87deff9a1ab4beaf3a6ae5f5908a914bbe8d9f5d4179faa0ade5b8293293fe99";
+      sha256 = "ea05fe09243f63754ea2f61b418ad92608f43bc5716068fa7b82879aa2cb4f39";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/lij/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/lij/Firefox%20162.0.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "766bcd27bd7de47bb6f788fa8e91d6f04b25907fe01c7201492cb1519a64d2f6";
+      sha256 = "18605be6da1a61e294ec3091c53dba42798577263f9c541ecc986adfd3ae6201";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/lt/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/lt/Firefox%20162.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "de965770374df88a94c24d1b3ae400d8743c833b9f6181811d33354c6efb8147";
+      sha256 = "6ceb906fcf147369bb8ebde81c0875445fb3b8efc463d2801510625b6825e151";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/lv/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/lv/Firefox%20162.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "4637862464d7eeed1a0f26a13604a418e5646ef3f4dab7746a394773267ff9f8";
+      sha256 = "cbaae63d55974807f84062f9459069c9dc063f3a4b521ca8a3bfa72964b41b0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/mk/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/mk/Firefox%20162.0.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "eb98b423dd9b396fa41bc0daaecf42e9cace324e5cbed826fb4c6887769754f0";
+      sha256 = "1f1bca86bbc83fcedaf0d776308ae684e9a5593e60b6b76e0cd326804bb89a56";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/mr/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/mr/Firefox%20162.0.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "e24ecd0335c2365106132c726d2d1d584248fb68cb6675799ee3cd9c1a95ed22";
+      sha256 = "215abfa3ae5f14d12f653b9d47c18eb92a67c60628057708802125a74d7e9478";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ms/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ms/Firefox%20162.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "ca0cd294a03db299e512270442dda9ca34c971dbfe982af41227db8bfa6d5694";
+      sha256 = "84de0eb75325beee7eab57be36f4b43de0cd23db6ba510176cce124690fe9b9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/my/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/my/Firefox%20162.0.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "866091558f14c938abedd53eeee773e771431d56cacb6f260643b80c2cc01f63";
+      sha256 = "bb8a8e87fc4b99da6b8ff7baeda02ff9f78f5121f77d5060804363b33de72a15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/nb-NO/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/nb-NO/Firefox%20162.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "26048ba6e945f2312ecabe7b829ebbc169f5777b9bc008a5ece38ad54d16853d";
+      sha256 = "dbe484daed6c36f43ebb8bf6bdf7ced2b42b1671e3ee01f8bf03adfa5d120fe0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ne-NP/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ne-NP/Firefox%20162.0.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "eb2d5e7f9291888243fac12373fec1246da4a3ac355938977e49dc2bdc45722a";
+      sha256 = "297df8e590dd26209a8d4ee0e589abd7607d6ca409e93f276d174aa8d34597d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/nl/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/nl/Firefox%20162.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "0886f2c614a20749d11e3fd32a512da80aa91c7df5575deb1c7739cd7c281a8c";
+      sha256 = "a4c4fee01a303a8c21ed7ad32f193bbe2e5e0848732b5d0550fdfbedb2ae19f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/nn-NO/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/nn-NO/Firefox%20162.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "160294b9e24e3c12c1df7f84d791ca226eed5521e614c6d0e402c8bffda5d559";
+      sha256 = "1e68904fbceb8329d2e4119a9d0d10d64a9912b5218ffb9c2bc766e644fc77ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/oc/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/oc/Firefox%20162.0.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "f08b796e63825dd3cb02a9157eeed9c47a408d9473bd7add1f3400d195cd9b0c";
+      sha256 = "1b6060a26886048618686ee2ee7a7cd473248e1046acc36ba0d7feb8db456d52";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pa-IN/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/pa-IN/Firefox%20162.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "f6b38e9bbfaa7ee3aa2e3ec5ff2de841ac714c50f2eb52da1fd778ec8d71dfaa";
+      sha256 = "31b0762b9773814903c21bff074c75f3662be9570387de029eeca0524ec8d98d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pl/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/pl/Firefox%20162.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "608b5d51afc3e3af1301d7255218b3d3381059ca9707845469646fe3fae4858a";
+      sha256 = "0ef8c5fad76551c8b556e1190b321bc51512c1179bb8f10f5c95729f3ea45a60";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pt-BR/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/pt-BR/Firefox%20162.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "a4158ceb055506c79350734067a2b9a58afb8894167cc072c2ceb6e1d9d87c68";
+      sha256 = "f96dfe2264f259c69b846de0d5564553693df7eda51de5ad8ee16c373cac7983";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/pt-PT/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/pt-PT/Firefox%20162.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "ae1c4221fb9fe3931408ad109eabf5b7b730028e998438ba700e30d30cf76c12";
+      sha256 = "ff22da3332e7b960a31e293b161d5c88b45d38366990461312d89219bcb3acda";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/rm/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/rm/Firefox%20162.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "c846aaa328f9aa9e21023f7ea2111cb6322de9b6a61cf83c917c1955afa7c7b4";
+      sha256 = "c1aeca26371820a43d1f9c129ce2441883143f0ce6718cfb3249e741472fcc53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ro/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ro/Firefox%20162.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "a633b8eba407af543e989e0990ac1d493c3479f3e78dffb33812616158493ba5";
+      sha256 = "ac39aa4d3ddb3f2c93a89e1d193d18b3ae3007932568fe56ede64a170dd55264";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ru/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ru/Firefox%20162.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "4b2560c9d6df50228b4dde0f9c72a36db3ea0f73e90e69f1573f955a6879bdf9";
+      sha256 = "0051a4e7ec9e5851c73be65a214844b291ff7f448a3feeaee5ac21420c380c9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sat/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sat/Firefox%20162.0.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "55e1b5db06e4d3191f652ba72e0fc2e4982c385311e8c736532a906f59e2dae1";
+      sha256 = "3e23297452df23215f4ec3cb514f53a30dea6ff2c61d3ab8b1c233f3f53ed71f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sc/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sc/Firefox%20162.0.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "ae3fac8fdfce870803a37275e0f3dfd13cf9a2f0da39b2c74b41ff36b4ad8e2b";
+      sha256 = "44650388265f4f9ec85255689dca400885803385848ac6330c3c4e54e9ef1abc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sco/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sco/Firefox%20162.0.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "71ed99f57b72a8e137b679707c3e21dd46e58df280e33fc4c633330a9e3ba3e1";
+      sha256 = "d0d680caac4bb1fc6b28535b0bd21aa064006fa58d98686c54bb8a3067bc9b4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/si/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/si/Firefox%20162.0.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "f89a7c924d86897f2c89c1e8adc15f1e9000e768fcb1acea2677b037d3c0ad5d";
+      sha256 = "7254fd75a23f74700e56339f32023e9dc910320108410ed6b014122705095a99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sk/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sk/Firefox%20162.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "a2cd836d4c23d830c4f497744fbd2477a3fa19bfc6c191f0b1f8fad16ed63b6a";
+      sha256 = "d64ad900f35e78467a55ed9c21970d783007cd513f8f6c19773796ec93723009";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/skr/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/skr/Firefox%20162.0.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "f1208c38ef8c6380c0ec99dcd9704e68c620f371afe37718e1210edf38cabd4b";
+      sha256 = "14a44e04afd0b29fc190ee51b645f19e464665b9c66612fd2133a94efbe19ab8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sl/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sl/Firefox%20162.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "aaed209a19b34382b0fbdcd8d5391bd8cfed608427deaede2596916c95500232";
+      sha256 = "db6f704f829803e195d85d22eefb7e3a1bdeae97597fe5b1b39e8ce0cf4c2974";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/son/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/son/Firefox%20162.0.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "60bba1e01a3ce8081a422490fdb466888d649d7633698f2b98616532ead7fc42";
+      sha256 = "2ce1b60019dac613087b2046957a4f8ba92d4ffd4a5e479c2e1327147d8b5b11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sq/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sq/Firefox%20162.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "38d75263aa4b5cdf6d168bb514e3f97e0ffbcb47bc7fa57950b7f30774aeb47f";
+      sha256 = "37aa1dac47bfb3e3188592dbf70847e50d61273037cdcef49b67730b2b06f349";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sr/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sr/Firefox%20162.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "a24dbadb1367acae8e8f4456c9a601a7dee383e8db2a6a3b4cac7c5bcc89a036";
+      sha256 = "4dd2bee0d54d2a6f862ae79ff1b42f480319520b1d6b2833d5eb233ed5dd6b55";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/sv-SE/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/sv-SE/Firefox%20162.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "8167353a032955a5f23e6aa6044c28b373a48ce47f4dd8a023bcafbe7ce5e451";
+      sha256 = "f9d25558c40eb310aac66a687bafe33e136c8e106ff9c57981d80920131ac516";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/szl/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/szl/Firefox%20162.0.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "684584ffbdc49fee25208402c990d9df396a817fd7bf73a4b6576fbbb4f22a31";
+      sha256 = "74a248483484c4fd0126811507dfee6329b3bc38801f3ac2698e131144296bc8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ta/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ta/Firefox%20162.0.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "88fe0311b82fefda65679c5789860de00e5fc1d76f4d3909ffcc69fc0b228eb1";
+      sha256 = "c9efb10b65c6d1ab195e3481337f6b15a8fe01ba39b28d0c7be2657ea5b33dcd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/te/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/te/Firefox%20162.0.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "4e8003daf014fdba07c014a949e5b2118ddb3218cd7c13648fcae39409945459";
+      sha256 = "4bae20f04b1f3d57c0892f058cfd166d1196943ecf4968df286b68ff4a34332a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/tg/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/tg/Firefox%20162.0.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "7498e62a4f40094443de317e9b6cabe192bb856d8476143cbfcc46149ef02f98";
+      sha256 = "10be450e08688dfcee577337eb69d6a037c4cc8f2d083313408aed2923f457dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/th/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/th/Firefox%20162.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "85f4a896fa20f9b2dfbf273f7281ca8341e3590b55158bea10839f530947e08f";
+      sha256 = "cfa59e4ea57fa609097e49703f8f0cc31f9f557dfb4df1e67b0959c21c94b5dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/tl/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/tl/Firefox%20162.0.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "cdf3a284e61be08900f78cd575d8d54a75eff707933670dc8897d03f045dff02";
+      sha256 = "1c6b1f84b3daba69b8c8fc50b84e2fbbcb2f26cbc6e6c315e6d9ca80c0950124";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/tr/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/tr/Firefox%20162.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "57e303c2f84221926318ecf90784f6bc45f83dcba205e48614d7d72e7b825a66";
+      sha256 = "9e9ffeb7d3bbae3b4a366ed6446b38d836042a458c46df125c3747a4254b1897";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/trs/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/trs/Firefox%20162.0.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "aa013980c44ff678cc113d82f9cb9bcd8db3b3c948d33fd9a31347704d45d31b";
+      sha256 = "fe8c78cc63a5af18db747defd04749a2efe1b75e93c8d570cf0600616a86b479";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/uk/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/uk/Firefox%20162.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "1dce3552f18272fbb1f1576aaeacfd3002d5aedec0cea2c0b7aa4dc8f6e0057b";
+      sha256 = "3ff3d1912850da217b62941e84bca9b77cbc2bcb290c6f54d0b2544d53d3d5d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/ur/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/ur/Firefox%20162.0.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "0f543a47d5888407c9ed845ab7478cc58c5b207e69c355757dcfd04bfd1c55c0";
+      sha256 = "2a079bfcf9c1e78c29fd0d541e0afd3c1701f086870d2b1232dd42013c5a955a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/uz/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/uz/Firefox%20162.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "2b05c25d8f0df538182c6c9885cf811657ea3e40cc4e4f1d1f27c4a7442092c2";
+      sha256 = "5a3fa332df84ba75bad74bfb43dccf8b645b02b83d7c08517d435c4f0cf98a89";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/vi/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/vi/Firefox%20162.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "12930be4bc75ce17c2e192d94cf66a60bd68f1cbc44e17de481c8191787680dc";
+      sha256 = "a154aac50d41675c696f48be16ecbb3ce76f77ecb236493db2e55a833f24e579";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/xh/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/xh/Firefox%20162.0.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "0c248468309bf7d757b01142dd252331d3bdbe9e81dbd914acf90b186eb3963e";
+      sha256 = "aa233cee2c1f2afadc340966528ca66c4b92e3dee39d7645ca4521d3a4f784ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/zh-CN/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/zh-CN/Firefox%20162.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "0f2241b3a4401f5f2804d03b48eb3307bdae16533f306ebf8299b27a2cf485ef";
+      sha256 = "4c11516f63398d51877063acabf006491e88a736a7707c4976ef692df2a0de24";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/161.0.1/mac/zh-TW/Firefox%20161.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/162.0/mac/zh-TW/Firefox%20162.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "1ffcce007d250be6a5b6c4c31022ee6d8461d500b66890d2ec48686b6a8a846a";
+      sha256 = "dbf9739540e30008bcec2035f2dad56b04a01ea21b87532f6c22074662851626";
     }
   ];
 }
