From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firefox-bin-unwrapped: 160.0.1 -> 161.0
Date: Tue, 24 Nov 2026 09:32:16 +0000
Message-ID: <592506.patch.c83b8a0a255a@nixpkgs.nixlore.dev>
In-Reply-To: <592506@nixpkgs.nixlore.dev>
References: <592506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592506/commits/c83b8a0a255afdf9f00caeb1ecdb406265dfa3c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/161.0/releasenotes/

(cherry picked from commit d5bdb44c4d6d06c8a9133721056bfeb21da3773a)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 74ee19c5d32c..db3245974ed6 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "160.0.1";
+  version = "161.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ach/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ach/firefox-161.0.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "9e56fa89155d53274159b0b185b9759fcf7fe229198bfc5b2be813fd31bf5416";
+      sha256 = "fb7e0b25e6f6d14227e09b90444cde405dae20b21c3a1c72d2a72e1e34c48843";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/af/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/af/firefox-161.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "1a504c2b44316c130062322ebbead1b2597086c739f21b2b50dccfae60ce150b";
+      sha256 = "4e93b8137e7499df808faf3bde39e3818c04c893819c565584cde047caa15144";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/an/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/an/firefox-161.0.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "e7af57b44a823fcd758d632b09ee3daaa3299db679898588e0118819d208d338";
+      sha256 = "b012345dffe46fcfc3cf9d4b72f93aad461574904c83dc7cbad1365e61ed3112";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ar/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ar/firefox-161.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "0b825318fbf4aef3ba70fa8766d95ffcef71f390adc5caa90ef56ad68be1f179";
+      sha256 = "6256fe399c7250e6f83d5f1c0b61f2488520f7a6f2de66573bd2d5128c403fe1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ast/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ast/firefox-161.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "eac7f6877d3f01383e3d23687f48f8242040278e76238a749783b4ef3e79824f";
+      sha256 = "e75b275655e675a933dc66ab04a57b3283fa6b33fda9d1ae3c2c771974fe5a6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/az/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/az/firefox-161.0.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "f8b86fff3a650cd54ceb5be134e0f5ea6eed550a16a405d28be99ce1fcf02889";
+      sha256 = "f1a014c27457ad1bb8660894a6e87b99e9a389e5926302e32fc5ab7358dc31ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/be/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/be/firefox-161.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "f2ffc8d2947aff801a3b758e6f01ec15c1fd4adb2e766ee0ec55ba93ca4d6bf0";
+      sha256 = "acf3ae42c469b5765981594a983454e8a5512a1521188a727004b01d42561d1d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/bg/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/bg/firefox-161.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "375c01191bbc9817c5814501c9103361eaed66ccd80d85761883b835ae2db1cd";
+      sha256 = "160ee33703e24667449b18b21e7a8012dbdb6d186ad6a5238df6d73eb157c69c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/bn/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/bn/firefox-161.0.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "428bf449a1607943a4439bcbb23b5c3c0a4ca5d52a35b6a7221f3dcecee7564c";
+      sha256 = "596a2ed86faab149828c8942a9ba7cb46f89155555d499395359f7574c7eedd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/br/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/br/firefox-161.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "078e0b3876b70b644e1fe01393a74302d9ce85e704d367d399797f9a91b5ee2e";
+      sha256 = "357451cbac50880cd27f7118dcf6b1f95919a804dea9914dd9d20f43a1c003f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/bs/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/bs/firefox-161.0.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "6b1da928534076cc864d06f8963ca437947ad758a63a998e77a755e7b03cb601";
+      sha256 = "aa024bec5900adf48eac6a717e3a26bdc59902b4203896fad70c349c1505f180";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ca-valencia/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ca-valencia/firefox-161.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "2ad28f558cd0411b4a42439439bd55bee66cb5fc28e409eca245a311b9a09f43";
+      sha256 = "6e67208a916477b3b22fe087dc9ba1189bf84a4688623249b69ceeb1d413f52f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ca/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ca/firefox-161.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "851636509c9ddee316d3092ac116c150791b35e021718f0633f38309502b6344";
+      sha256 = "e1b76a37f449b89402d500e23b15c6262ffc39d63957f9d282e42f4e05ac682f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/cak/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/cak/firefox-161.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "678dd2f54be9bdaf25f73ca3e503dd2307ff34562a76a28a05f7891d1db04240";
+      sha256 = "b1ad8cc5d3d7cdff08c70da4ced4d2aa8e118e8ed4b3627877f3bb410593b049";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/cs/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/cs/firefox-161.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "c03956292cae30cd9fb923ff921fc370dd48311ac6e4540be1c2677ddd6b6cb6";
+      sha256 = "15b19d4f52c7831e6e8abd0870e28bf5e95247529df3ad27dac2de883ce2adda";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/cy/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/cy/firefox-161.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "56c371ee7e3b389899e8980f8a372d9ac31ee36cc2331f12342e3b786e3b9671";
+      sha256 = "5ecd3aa543a0ccc99ae2e2cddf46bfde42fd85e1ce4b473b8079e24b3e07e71a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/da/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/da/firefox-161.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "19aa9cbc895da37996d1a905870a483fe78029b97f67624d03ba4bad72750dce";
+      sha256 = "6c8573fdb9d055ad7e933be1830e8adb34a15204339a9efcf0380c019caffbcc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/de/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/de/firefox-161.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "d0b5f07deec226621f6ffb08fbdf18faca4f7110117104537dc7d306efc2333e";
+      sha256 = "f156149ee72ea7f7e5415d76bc1e012423489733fc98707c35c1b494e009da86";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/dsb/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/dsb/firefox-161.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "108491879bcd38be088110418ed8c861a94fe8c19399b92459e3826a4ca63b42";
+      sha256 = "b67013bce9ee9cf494003871450fb0ad5668830bfe82bf683151a3b414687cb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/el/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/el/firefox-161.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "41b355ad3fc1bd85ed527adb2fac1cb3218962fac53edfb6ee49b5e9fe3984d7";
+      sha256 = "04027efef19fd3c92c616aa3cce56c44c18b46e8300a81d813b728b7b56f7de0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/en-CA/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/en-CA/firefox-161.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "2414fe0547dfb17afcdf0d833cf6f1195518976ee746823c53ff26d0f9b9fbb9";
+      sha256 = "c647d2c56402c13814e00ab237597332826c321cd80fd8c2451420df9556b67f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/en-GB/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/en-GB/firefox-161.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "3ff24c4f25ad44be04ab3d96bdf9dc263d9c6d26149d1391af48b0a73ed1afdb";
+      sha256 = "c41a30596e3af42dff21deda5e3756ac3c6adc8dfd3a2add0bd3cba5cb170c7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/en-US/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/en-US/firefox-161.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "844d8a77aa4672a08ded949b6206f84d91bb82f6637c090fd58c3126e9d44119";
+      sha256 = "3e9b1e5132d7b53b1ad968c7300281e90e6a0ef57d0656b1516202d686d25733";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/eo/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/eo/firefox-161.0.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "88c8a431553dd0bf714e3ca0bf437bcfa2e8435b6b50b1bb5fc3d57d714ca652";
+      sha256 = "a1cc4696fca0012dd49b2805a92540199c191ef31fc66e0cac028d0a7b1bfff9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-AR/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-AR/firefox-161.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "4ca09109c75b265ab6ce297940b970208833361e6ab26796f7661f17497ccc6f";
+      sha256 = "13af2ebfaea19d0d182c2752d8ab8a033f1603af306d26d3d35607c744b2b40e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-CL/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-CL/firefox-161.0.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "1cc08d3a63c41f456a0f477bd302b38ab1004e0bb7eefe5e805b4e0b3be2b655";
+      sha256 = "ff33b2bae960bc7728b949d0f098b362d79eefb81747547f1525988465ae956f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-ES/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-ES/firefox-161.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "a127b193e1e6df98879e2f979cc790c331314881af6460602d841a02200ede98";
+      sha256 = "44af006edc2df49bf727afa748407427578c7fa96ada1da9768a997fd930ab06";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-MX/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/es-MX/firefox-161.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "6a05ecd93fe57ad1a5c542175b87ca3891ba7d8ecd7df5897d78493837b68036";
+      sha256 = "54788ac0b0ec56e1ec9e1fad4e885f5a1f7b4dcf9f66082b321b4ae80775340e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/et/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/et/firefox-161.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "88353f96ac32bc3313486269e890279dfab7ad1657196ec66d545f7077de2f96";
+      sha256 = "8a843fbac03881555bba17befc4408cbda8c332182798d36601d7483287ce8c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/eu/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/eu/firefox-161.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "7c89e4da89b56d65367e256534f5f43b23cb471faea4fc18977b5f9c39286e4f";
+      sha256 = "c057d9a472be92b20167bc99e7c6a8092ba6bbfd4162490e19bf9b3dc8d51dda";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fa/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fa/firefox-161.0.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "5aa488fd2cc0994d37ab726ee64abb756d4794d1b6f58fae2ee45e1ac90d672a";
+      sha256 = "f024dfec64214336ea9c72e3dbeac22019566dfb903ee688071447c6373cf794";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ff/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ff/firefox-161.0.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "f40e0b9516697fa5b7dc9fc192ab8602fe3bd9f5c254c35c77649ee21a7e6087";
+      sha256 = "f8b5e335cc9c8b2f02dd0b8ef4ebe74ccc8fef2d50a80e5bc0b6fe8582ccf4e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fi/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fi/firefox-161.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "2e652c0b6e6047d76e27df61847b57d1d5bb6aaf975ed97d061e92987ad48ca5";
+      sha256 = "4de3e77e7ae44cabb5fa932613cf9b6e7451782d3d00f684e55bdf9c578786b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fr/firefox-161.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "4e921ab30355eda95774bc089f55a983e23dfbf0413e57d67a28d75176b73402";
+      sha256 = "2d1fc53b68c9364e9c8ab90ec391ba890ed480eb8d7242d5df0fe7d7855318cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fur/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fur/firefox-161.0.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "4ed5f4f490a69d212e7e5eeaa8b87de2602268f2499a557c6b7aa6a2cf58dc24";
+      sha256 = "471504c8a918d07bc376243cfa12d0f82ad44803f7e9e85443a6784ac3f673a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fy-NL/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/fy-NL/firefox-161.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "4480b3cf5615d4966268aec5844f636cb23609698dbebeba7aa13d3783a87953";
+      sha256 = "8faa61ef3f89c702b99b064ff74f6420ff2c6acb332b0cb07ee9fc701c3f4d33";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ga-IE/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ga-IE/firefox-161.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "e44a87791b23c3a8ee62248e35a38b206307e50d08e75fe2096a00c2091d35f2";
+      sha256 = "dcfdd609b1b0aab402277383dc771f4dbf0e9b9a79e2c7d1f0dfa765cbd26779";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gd/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gd/firefox-161.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "bdacb83d61b00aa10a3fa0774bccc93775128a347986c9ef406c0ae791ec31be";
+      sha256 = "e80262d1abab5da466b71ab9ccb2a7393ebd14269779b7c247a192d6bd25cc7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gl/firefox-161.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "12040259d7db82879c4a85a61d09ad8ee886262c0b08db3128ddab2dbddb7567";
+      sha256 = "c5eb9ca205c9ab04f092d5761748ee142bd08a0124e2e16d290e7a0c0fd0d3bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gn/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gn/firefox-161.0.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "8d90a063f17eb0bf3d40fd6d4f78116d14751f115f370a1f46f60233d071829e";
+      sha256 = "f3fe561424522b2ed480d8ddebf51bf3db594eaa412efb5d14217eae1578b959";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gu-IN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/gu-IN/firefox-161.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "8bc4197eea4443d763fea8a38412f98a87df284b2536505850861e475cba7f4c";
+      sha256 = "cba0fc30e027edb2a4d964cdf299360b98c110f58dc791881b3b16264d8d36f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/he/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/he/firefox-161.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "4a32c187a382038b0c80c44f8535edefe8a0a87ca95b09adfa4e4d5d0d428be4";
+      sha256 = "fdb09e28cabc78b7b4a5ab16786c559c756368dc91eeae6e6434d92bb5620117";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hi-IN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hi-IN/firefox-161.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "ea608f4163ffdfb490fcbce6e66775998c4c3d70c37b282fb3615eb0ee2fd590";
+      sha256 = "967677538b77af441434b52ee6c8175fb2f8037554584e5820316dcd9c8dfc1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hr/firefox-161.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "716d3d2623d0c30cc23a1caffb1dfed72fe38438ce6644e265b2ebf93acacfa8";
+      sha256 = "1705d077a85ad6f6c724dbe4af5889d88d7e32635485369b66244cf63a736c17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hsb/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hsb/firefox-161.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "3e29aa422eb6953e4e984392ea22d0cae6940b85af2ae066d9dc0268f4400cc0";
+      sha256 = "03e7b92662ea4a4c110aad9f9299e22fe6493f5e1fcffa0e4556ce44455bc98d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hu/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hu/firefox-161.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "e57a1a85e09e2f14dc41591b2b961f25cd2f068d8455287cb997ae448b35e7b5";
+      sha256 = "5cad1449e851eb9781944b23bf8db10066cea3d9f49ddd69b41265f9f2573110";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hy-AM/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/hy-AM/firefox-161.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "0e882625b9492a0f7ccf105670087e64e29ccb298880df1013999b8df8d062d8";
+      sha256 = "08c388ed51474f7fc4c0d873f2e555484e96afb0bf16f53485af01d7eea999bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ia/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ia/firefox-161.0.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "7526ee892ac70db0227942f9194bd4f033bb80e8f3d966720148e007fea397c8";
+      sha256 = "e1eb1de0d2e635959e9fdd32602a9067c25c07cc8f70155e5676cbd4b4116ee7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/id/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/id/firefox-161.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "61c0d7893b4f9b1be03b317bbee9fc1f7dd612a19b585bdf1c3c77b513a6dd13";
+      sha256 = "5ad51bc5374acde5f304710c7f2ee6400f53dc0e9101a2d1363ef0cf256f2d05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/is/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/is/firefox-161.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "bb37ef53b6df72928e6c9ab30a16ca6232e66ecef8bf0c6374619101f7eb7388";
+      sha256 = "addbd52915b263b331cc9d58fb662ce4bdd866a82af166473db5fe55a321e2d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/it/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/it/firefox-161.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "6df213d75d11cdcb24c2d75f25e424426acd55498719c823a448a51f01f090cb";
+      sha256 = "edd41ee82c1842b729fdd12de302295cb79d6f6e3ee58304493e5cce3e0d5f61";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ja/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ja/firefox-161.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "23ada07d9e9b3d7f1b37915814b2368aaaf1d9f5a9bd5a5c2c3ba51f1cc821d7";
+      sha256 = "0e9a8cff37d9a6ad1bc9d7220101fb54e1b2a021790afbd65db5e10785f19736";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ka/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ka/firefox-161.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "2c2797a141162d9b7abc551d7bea9a539939dfd1b0d7ce9064cdbf11326c3882";
+      sha256 = "20824f7795c54c44689f31d837a55a60f5a77b41498400314fc6dda2440ebf5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/kab/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/kab/firefox-161.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "85d01031d8c48467bdd5438fe29f5df1abd40f780a3c33ca0aeaad1da3c54a7e";
+      sha256 = "79ffdf1f6bc023d91ccff64696e4a9d6dfb91c5ce024a048d3233e55ee22b074";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/kk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/kk/firefox-161.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "3fe53b2da0bc9d0319a18e8baa56a82eebaf52b6f5e97e6d3ce1d6162ce2eb8d";
+      sha256 = "1a7b902e121539d03122c9f9069589fe518223e6247657cf44dbdff124985fe1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/km/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/km/firefox-161.0.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "e4e5d358bb9503b7bf135345beb150f79ea7c660c710257b25218eb0a3dcbab9";
+      sha256 = "9bea07e7d1b987351762439432d4b2b678972a58c1547027278a3956a22a7a27";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/kn/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/kn/firefox-161.0.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "8d6112d7cfc1a90b1079cba6ac80b63961fafd6cf40a6ff919bfd71023aead13";
+      sha256 = "b50fa07d484e96edbcb7040c5c98f050f4679b10b1b09ab01e22302f1a4c8582";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ko/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ko/firefox-161.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "9d6b393557f8ba7b0193fd14cb98bd48a0750b8c2d55868e52d2b35529ac84c9";
+      sha256 = "7d8d8970cdea7afaf2a98bc6c3dbf0fb6c00a4d498c7e6cdd00d9ca427412724";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/lij/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/lij/firefox-161.0.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "cdf274fce229fad82753b61cea78c5bb930d6fa36bd3d5cd3b45ff4a6786c562";
+      sha256 = "a8a45f5cd80d03d9af45257ca7ad0339b559f28a4981c0d37bc26cb24923c95e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/lt/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/lt/firefox-161.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "0be300b8ff1cc43459eb985945c200bfb4a995b6f2c66251e4033f79b34e6365";
+      sha256 = "a424a9c5f4e17460dd84c72cd2f25cbf7ce7f8c5c858282f3865ff42650c76ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/lv/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/lv/firefox-161.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "4fcf3ca7b61fa3a16e37370b830e6723ada6faae7d65668eb52fe2e738af8404";
+      sha256 = "1ae78667db1fac015c5fb5c81f13c295a3efb2b3e16151d22f6305f2a1883b0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/mk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/mk/firefox-161.0.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "d4f5ec5ea5d728461b71ab41e4e7fba45d1c7b8585b71ecde6ad0fc5eec47bc3";
+      sha256 = "6ef8dcf069cce2274f7517540fc894f59c14ea265c43b5c0a4e19e3a6048cb30";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/mr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/mr/firefox-161.0.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "3e2359fa6dbbf91e1cb15e495f4154b8d8a2166f2d3c02d0a0caf189e5e93be6";
+      sha256 = "81cd6694b446ecc676a81222a78ec3cf54c4aac06613f76cbe9a93bfd06ccec2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ms/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ms/firefox-161.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "2383a5ecf1017c0f074a197b38c1ef19c41c7c5fa7a8f3de81436ab81bd4498b";
+      sha256 = "323002aaaeb72c83a6a031d2294c668161d848efa8fbbb767b9cc7eb466099b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/my/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/my/firefox-161.0.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "b253de50ab20fcf9c9632b142caf8b593d75581ca5acfaa23044d594c7413202";
+      sha256 = "36bc906e66312d243fcf62319ef8c55f186627bb1e01950a7c7a1cc0c7dc8b71";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/nb-NO/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/nb-NO/firefox-161.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "4dcb954ac997c3464acccf374934fc4d16e52c3ce4830fedec550368413acebf";
+      sha256 = "8d781f40e53bcbb9982f84d0937f0c209e67d6891675d6c8aed3cd29756ef32c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ne-NP/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ne-NP/firefox-161.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "16c08c6dd7f8fae587936f36750a91e23771809d8a0666b249818ad1927d0ba0";
+      sha256 = "d8c8bed4f01bacb2d28f7db9e780fc60fceb2edaddc88e353ccaf0bf0860a10d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/nl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/nl/firefox-161.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "c1aa0877d09bb633b5de11885e2ce5fc3bcffec605ddcf4ff7aef2fd66fcde55";
+      sha256 = "34cea97fda251b04f19dd556cd3cea659c9c326ab89f1e352db304b3fb3d1520";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/nn-NO/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/nn-NO/firefox-161.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "3b0c6903e43dd2d85cd229425f86d8e8cc448ef655d9815db289538d5fa4e3a0";
+      sha256 = "da566e08b56a53b63fe90149162f84a472f1cbf798932422b85287143201bd7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/oc/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/oc/firefox-161.0.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "9bfbe6b3df4a94aa51de762190446d6b373a6992a23f0d18d40e9965dee5cd4b";
+      sha256 = "b8959d9afea1806bab810495f64684bf5ecf2233a272f0e268c05be2e96090cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pa-IN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pa-IN/firefox-161.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "d787e430f6acfa6740878e8440d46885d7fb73786292c9a666df4c90aef8c737";
+      sha256 = "80ac50f51493de4dea9e3f2a3a55cd0df8eb23bac80aa7246ce09646d6f978e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pl/firefox-161.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "c29b6cfff78a64ae1a735caeb6529a006df4633ac9788199acdd6c704c5cf08e";
+      sha256 = "44bfacf83135169589ae4e1a2e7e77d792b66d17c02a3a0449a69b370d509d38";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pt-BR/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pt-BR/firefox-161.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "7cba08876cc090ebed3fbc75ace4702b5d7a6cc9c26512da245b9df1fe099113";
+      sha256 = "1400cecd31a70f7e2a2a7537b246a556f722a7bf20e8ba1291432db8ff994512";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pt-PT/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/pt-PT/firefox-161.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "1a9061c65d6f97aaa02b9a9688b5efd4693201781a3351822ee494c0b696bee7";
+      sha256 = "d86ca2782a50244cab3eef38f12a0539ec183cea06f832b90ac6fb0ad591ebbc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/rm/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/rm/firefox-161.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "af6559b742d29bd5cccd8c070623fe9574d4fd3ffe51cd10e9cd8581a4fc170c";
+      sha256 = "fe858934ecb117fbcc9f922a9c958c6e21cdd4987d9bcbc78a7aa4a7096cf9f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ro/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ro/firefox-161.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "d63abfb69cbf79a5232bd5aad54b9c15ab981c7727ef8fc0affd1e5ec9a36599";
+      sha256 = "b1507aabeab6e6db869c412124d04f103bbfe8699552d14ab917c07e11514f96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ru/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ru/firefox-161.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "c71ab93aab9a0af48243b2ef222eaee524618bc40042a3d880bc14d5eb1af811";
+      sha256 = "29787dfc497affaec76b6cf8e6408f2a5e2abe885388d58f84efeca2ac6da354";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sat/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sat/firefox-161.0.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "4aad7e9ae3f763f0021e6da497b86d4150c2a22e2302e9b6422f9cacc8981f97";
+      sha256 = "e978315eb5c0a579010d25a63795de747497f34e6f4f404b8ba85243dc106177";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sc/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sc/firefox-161.0.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "b193a3d48ce7fcad95102c95d68057fd3ddd8ec2e134cd4cc28e92be86f62f39";
+      sha256 = "52241a2b1bdfaae49565f63bd9231d61cada9da3549281900642666cce1ff615";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sco/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sco/firefox-161.0.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "8811a474ece3381be266281c022b36d3c888468f3b652616b0e819a02561dbfd";
+      sha256 = "6a654494b2f35cb73b98bc12393f8517ef3b42edb28356a329eb1fc879838e74";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/si/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/si/firefox-161.0.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "3fdaf00f1cc37b96d6d316c7abd29c73f523c356d6c47232f2060179ea1e441f";
+      sha256 = "8df3d544cb361043157babc79e3bd484accd2a620f806d728474a85e498b311d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sk/firefox-161.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "0f346b5b6845618fd4d3561748ea672f84de98982315495de57ea49d7e2e1995";
+      sha256 = "2fc0669c403c5781819b4fdcfbbb58e1ac6df70c5b9b2227fd9eb8170a1d7346";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/skr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/skr/firefox-161.0.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "63f7f66b56d494ad1ff0108d4dbe83f62574dca98e66495e2d92243a2b84eeaa";
+      sha256 = "56eb6fb5c917c1021801215a995efdc8968dc9eff4b9f5cfd10caab1821e2314";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sl/firefox-161.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "0e9ff221e9033fecafda02f6413f9dbf89b55367cde2849c1ac45a57d1a7a54f";
+      sha256 = "cd06c424bb2b4d374c148f384c6b88b1993ccaf2a6515c8758996c9d4a1ad65d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/son/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/son/firefox-161.0.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "ab1da5c5df2bf3de3cea60bedf90f0329a40e318fdca54cd0e4ae63980dc433e";
+      sha256 = "798811866e3d7b2a0555fd47f882e561b54bb2931399eb3cdcc68a4c689e8369";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sq/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sq/firefox-161.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "93059b33b08af68560024c58dd998a6c50a04a47d002f265c71652a852188bae";
+      sha256 = "693c0cfdeb2b66cd5244d8498cf9f5d50e0387ade40289b2f897607551162c0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sr/firefox-161.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "791c5386ccbc420671ae1b9e3d50da4584799f4cc2ed8ea53c37bc0fd43109b8";
+      sha256 = "86e9df6b833ee8d5ceabf23fb49b4e6022e383c0e1a37e71ae02452d938d2325";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sv-SE/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/sv-SE/firefox-161.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "171ab5553b487dc0610cbb71b2277fc8dee4f2f268f76dbeb1f554354de1748d";
+      sha256 = "522023ccb2dd4bc097df6517c8c91cd3a2c9d70417e852ce93e34fa3e505af6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/szl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/szl/firefox-161.0.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "6db82e6b0db4fc4da1d4299678a9aa0d10afa63b16ed137d70ad1248d5c8660a";
+      sha256 = "c33cdb7c6ba7bf5d44c2c738890e554b6638e5574ea0631d68c411e607e80a0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ta/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ta/firefox-161.0.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "763456e8e0b9e81f1ca572627760be4fc0a416a4b66124120efb02b73b38022a";
+      sha256 = "2e15689dc3c39566a82498ce159cfba108a77dfeb08a25d3f8897f6e23cdbbfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/te/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/te/firefox-161.0.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "36c1a95b9473e955ddcdc16072c2033b82e7dac28e3002a144d96642495f9b88";
+      sha256 = "a3b2b78f0a14fec96aa69569ef755cf496accb03ad8d64641715676a171fd653";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/tg/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/tg/firefox-161.0.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "5ba8e40effc16f68e0875630ee410e6bfa97558962c5231045a0252d0baac4e3";
+      sha256 = "d2fdf5d3b5fb51d13e0f196afae7d6a4dd7584ed3525abd08b29746a2df60192";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/th/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/th/firefox-161.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "772cc9e23067a665aadbef4be866af3523d0c592f1ca6c5919ce3204e5418846";
+      sha256 = "7549ce1c70343237e253344131100e174086bf9cb1d3a7b78ff9667c0650ba71";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/tl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/tl/firefox-161.0.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "041decac83bf1ebc3f7a143c761bfc7d3f83a11e4237e354b746a1fd0b774d5e";
+      sha256 = "73a328e0cba6d91beab27aada9c56e63da26cff197669b4a11af6c5342f4076a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/tr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/tr/firefox-161.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "500a809c1b65a524852733a88450a6cc2db98a94aa5a6781d2d7e1cd9d38aa00";
+      sha256 = "be32115ea92f759f58cdedf4de1e4516b336f79d7e6eb95ad738d29e9c8a681d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/trs/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/trs/firefox-161.0.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "9f7c5cef9784ed31563fdbdf48b25ad1d5381f4d1afb32455370c2b03c5658de";
+      sha256 = "873ac49e4b43ed24daa3ded57bb38aab67b526bf7edb54325113592ad057fed0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/uk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/uk/firefox-161.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "843f050d68e1e900026c1b66a0b3e9fcf4caaaad7b3077180f03ee865d60c6d2";
+      sha256 = "a62b045ec20ad00d56f685c13d42f5b7913e3a2dc5fd09ecef21fa8e7b8d5bff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ur/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/ur/firefox-161.0.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "2f663855e55cbecab624e5e9dd5de127b4fff64a42539ab4efd6e388f9784a62";
+      sha256 = "b024b02230c5ab31f0e53919013084360f3998c6bf7784f304e2760cc6216bfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/uz/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/uz/firefox-161.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "40f63877c3c5687405111df2796be6ed5c412f92d44cf9678ddeb7dd378ff1e7";
+      sha256 = "e1d8a4ab836321b178738eff7d3c0675c9868b943c9f1dc25d76caafa01ee35b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/vi/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/vi/firefox-161.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "1d3f1c178ece4f1fd54dc6f80e050f315b22059644894a0fc7ad86387c1f2b37";
+      sha256 = "1e15ef19942f96ae83ff93bfdf5e4aace9715e731b2762812e4bb916c8dfd8aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/xh/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/xh/firefox-161.0.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "6cd591cfd11bc047b354201b65eb1e8134b0928d1ecb3adbfdf44393e346f33c";
+      sha256 = "850839f7991f1e5e6d30304c17c4c2329ec362b8d09e925e342dac8452d3e93b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/zh-CN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/zh-CN/firefox-161.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "e15cb40ea011925ac5d6b4ab376e174f62223997b30df1cf10796771c2cf34bf";
+      sha256 = "c4671c26b5f9e639f7365fcc884f1a0d82fb6baa7daf9ac84888361c24baf9d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/zh-TW/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-x86_64/zh-TW/firefox-161.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "393f3ca807617c70533132c5c2aafa1c8af605d905ea4727f277bb6a50727af7";
+      sha256 = "f6bce549c437b68c36d4c3530c3c5d69cf09fd1a0950349376856120aba9574a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ach/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ach/firefox-161.0.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "9462f7f5a3f66cd3a655ab6d1e7b4d05f9eaf8ac4eab9ad16c462ce5de86173a";
+      sha256 = "a7be3d7e8c27e7ac939046d122c8dcaa3ac9721dd8009a964353cb0422d16a61";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/af/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/af/firefox-161.0.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "7bcc3146aeb2411a48b90a710875da205d011cd2de9dbcdb2daa8d9ab46c5fff";
+      sha256 = "9b62b64f1d0798023d3f14c6e1bdbc37b0fe3ce8d52af60f3f987c461df010fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/an/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/an/firefox-161.0.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "8d282c2d54298bad847d5b1ce207994163f1be2d6d068154ae48bc8fc6aa34af";
+      sha256 = "cce702a600233505ef471fb39e0b7d7fd72ed8e4e621cf6092b988cb44e986a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ar/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ar/firefox-161.0.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "af46b7193028fb21b514d5aa2b4e49a52517cde77c59d7218023e8fe0c0c9c57";
+      sha256 = "6b1d0d7180391e76fb50d7437b4f12d24d9d42c86f87d2f1bacc4529ce8015bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ast/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ast/firefox-161.0.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "79c5671c789a0f9db0fe427a9a899fc5b2a9c115c49803e0771d1de096f8fc17";
+      sha256 = "67527a1d937bb15bd4bf8167a7ea208832db86640e86a070a1ee2ee17c419ecd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/az/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/az/firefox-161.0.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "c76718f0f8892e4e632082b52d5524e24d393d446fb23be92e713fc2290815e4";
+      sha256 = "2f73cd3bbfe92f5343038586f5c71533b5cd0db8d870954a8f7f4e78744b5ee8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/be/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/be/firefox-161.0.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "269daf7e03cb558da19dcbfe1c5b35121a2f920299edd1a99bd2b95db6da62ff";
+      sha256 = "15541d149a1add303a06efbfc09cf7e344dbc18625f7ffa8b47e6610a1b405c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/bg/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/bg/firefox-161.0.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "c93afe56a31902626ca0c7defdb9a11587b4142b329ce95702141dafc77081e0";
+      sha256 = "eb2c03a9f730f45e8f69a74b96d87d5c214c04c585161d2c278434286021377d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/bn/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/bn/firefox-161.0.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "8ea815c7b466c564a8bcd95c78788600da68926b1ca6b8072c179f175d2e0042";
+      sha256 = "125079bda56b73fb365cd2ddcc1758fb9d90dbd69bfb011f2c9ef435623c302d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/br/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/br/firefox-161.0.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "bf0d8cc0834a2aa158034dd3d211090422c2143a6db1650e1d83d30063912d2f";
+      sha256 = "e3be1deb6f4202357299338e96d8c8424ad3a5017ad2dc2d50e407bfc17ce034";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/bs/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/bs/firefox-161.0.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "dc3e9286e854793649ee4f93807c93091db8db96a8ebda3c7be8249505c2db8e";
+      sha256 = "550d53e3f2a3ae92235675feab1c099d80672235cb6f72d3d3c2f7de3ad1b86e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ca-valencia/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ca-valencia/firefox-161.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "21f243de53c8b01a27e84c3c53349440bc57c861715b232a468ec57e6435cc82";
+      sha256 = "e85073b43d2726cd7c7cbb47f6c630ea1d57650cf71f0d734d4cdec1ee3a8959";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ca/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ca/firefox-161.0.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "e198f6f58960649330426e6f217cdd9abb3a477d281232d38305b7ccb660886d";
+      sha256 = "dfde7215ecd27a125fb9d360785b1500c02805bcec9eeac5fd0a472bb37e6e9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/cak/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/cak/firefox-161.0.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "9af50d4f84b0325bfae41c7b6a13a63a7e425a6a85a1166b8f2ba2f2ca8afe04";
+      sha256 = "321961c9173e42c01332a2a4fae77d6d6c1afad3f18260d7e1a66e95058ba737";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/cs/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/cs/firefox-161.0.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "83643796d1d6aa9dd1f911e306aae2006ba6a2520d653410e174710205d43d0b";
+      sha256 = "d0298d1f4581515618fc153c4eabacff1ecc08b2de6aaa3de4d13ed4d479a46a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/cy/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/cy/firefox-161.0.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "23846415c2c6a152e0c4fa151aa236a4b8d5c2d68645ca1e38ac97af3c7fad37";
+      sha256 = "009cf2800fd9029672c8bf7348144815226f99251c41fe16f15fc997db286770";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/da/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/da/firefox-161.0.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "3fda35e48af89f88cfe39326502446c3433cad59c393eb90c3c4ca4d8b6ee396";
+      sha256 = "3e26dfb9120245bcdd6a4c2e4008c06152178d79863eef55278557c55d7d4935";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/de/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/de/firefox-161.0.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "121146ec37272deafa198b1f687748cb988d1baad2d0b34034eec258239f37a2";
+      sha256 = "37e6cb4a99000b3bfbeb4564819c470dea8d3b0292687d431d3f067e949d5c7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/dsb/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/dsb/firefox-161.0.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "c2fdb2e86e330c50c68628f97ea7d08b88ffdd1b28143fffa4a9863db5cddb5e";
+      sha256 = "b6beefb2258efc6cd4dbe1d1ea987cadd3a98362b80c7b891a19f6cdf49e99f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/el/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/el/firefox-161.0.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "fe8930829cb70eb94dbd4ccd6714e1e95dfaa15cae49ce1983443d91a868d30e";
+      sha256 = "fb6c087ea9b68193085c691c2d926441bbd42460b70108d6cf3af57018a931f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/en-CA/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/en-CA/firefox-161.0.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "e89270a58172a487fba5e0da2e923aa3cd1840168b364422e2a00e9fef187e6f";
+      sha256 = "2834dca01f89c12ccb145097164905dc6cc71880f322c3c20ba9a6b739a5a869";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/en-GB/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/en-GB/firefox-161.0.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "5a627439b5eaaeaf14e1541326dd0f269d3476e69577ddda2389baecc9966798";
+      sha256 = "9970379942a459929293da41b76923c19a7a9c7f502b7492e2e8e1a93a2f002d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/en-US/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/en-US/firefox-161.0.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "6cf6cac855472e9268ff611d897af1bea951ae9cdcd809e2ad1bcedce6459323";
+      sha256 = "b3c2992292efc4a2f7ab6abe2de0ba6e15a482d41813e469c255a2528cacf10a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/eo/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/eo/firefox-161.0.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "fb1af2535f48a083e39f97c6e3a4814eff579b23fcec56d9c19c575db62d34da";
+      sha256 = "45503dae4a0ec6fb044b5ed088b65b7890db6f1db81ce6705dc1ae7ece005b7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-AR/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-AR/firefox-161.0.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "3f79515266810c8fb7d0b32982924fef8c8be508b59fa92f73be8c1dff31f79a";
+      sha256 = "3b147f0917a09dea06b7a9b2623bde17c6b676801307b0f579c9d4a1ae288fd5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-CL/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-CL/firefox-161.0.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "5ed251bf86ffb152585016cec6cfd236c2a39660c94f0f3d7957eec0786c1a7f";
+      sha256 = "ad6cb2fa0f72c49a1ae437c51daa10883837a7a4bf21bbf4caca373199e623d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-ES/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-ES/firefox-161.0.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "19eba0c4c392570ef2a840da5abad851f438df8cf8b1030a7794e3edf04956ca";
+      sha256 = "a93473dd5aba8e8303be7becf80a6ac07a6fbb0e90a610ddbf0b051b058b2c4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-MX/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/es-MX/firefox-161.0.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "29c1e1bbeb980b5ae46f56612eb729d393d660201e0b18da5ea73e28972d30e5";
+      sha256 = "96f55fbe18e29f0d78be0f82a77c18b6e966ee372378483773c42508497140c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/et/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/et/firefox-161.0.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "ece3be51cb8a226efd083e6ad0737255b3e1c291ab79c9741cc9c88ff9934b2c";
+      sha256 = "c87f82659e72fb5e5cb91e670d46fca1eb5235119a41b9873f82b2e627e0adfc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/eu/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/eu/firefox-161.0.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "8ff7a295ebd6c548b9cff1d04a40468b557e6e1ac101122d8a7b520c437daa6e";
+      sha256 = "cd99818510d2c23d02b175727ffa6b9954ba2e84fbf66eeb2bec75313f497bf9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fa/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fa/firefox-161.0.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "ee7ee22d531b8985cf2d95393f49c0ef1ff6206a6146ba33d29ef211cc32b876";
+      sha256 = "3145706847c94a101f7433aed8b64733c0b83f85be3be64c08456f8fe42649c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ff/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ff/firefox-161.0.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "a030ed6b7dd3322d619b3a234f57d3ee35fe7de0678be99f4835b400508028df";
+      sha256 = "a5da3d66a186bc648f6e96ef0bc9931d5e367e93bad67f017bb841248e29cbf2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fi/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fi/firefox-161.0.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "2ac29533ece4676f96947123577fbfc81b0889a2b988a7923f057d14e89cb4b6";
+      sha256 = "7dd538df4648a80a8c519e89222c5a02b9f16de89775b8714b5f16a2ee9bb2d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fr/firefox-161.0.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "721762c42314e123e952588f7a9e3c6bc58d2b5dd398571d83645bcfce941107";
+      sha256 = "adab8c54fda5cecb6a85c649372eade31e1e253eba4cc1a4e19e5f94b03a45d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fur/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fur/firefox-161.0.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "f1929b85cbed7724e32c396a9e9afe5716551173034d37125d79eb0e822f1cdf";
+      sha256 = "3bbff46116bb4ffdd0d2f20c42912b0afc5bb2f2278e577967491430fc44c418";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fy-NL/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/fy-NL/firefox-161.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "aeca40f3323eecc30f21384e8361e837db8f06e26ce887c2098d0c0d61591de4";
+      sha256 = "3be46198cfc327e0a2d81c3ceb2e5e46e30d158df7576a0122dc36b4aa2dac58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ga-IE/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ga-IE/firefox-161.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "41d9f88827f6cabebc0bc5d8909e93d96927fa87a73e3c6040d753f80d93e36f";
+      sha256 = "144f99c8e052780b85366aa591725a5e1370d73f260ee6bdd83567bd40e8e80d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gd/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gd/firefox-161.0.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "cbaa30c45d61bcb02a30abc4c969c892e32e5ca657b4115c04b9750920f4106c";
+      sha256 = "8be0e25173bdc1f82e5f5a02d9c84e2b9c39bc8ef2b31502340fafb8c641f186";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gl/firefox-161.0.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "fe8229b67ed374ddeb576d31e38a46609730ebe899a18481cf81ce3b2225e5e3";
+      sha256 = "833d71da61a9a8899dd80961bbc916a814a24ab0b0e182b7ae4ab903aa153a87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gn/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gn/firefox-161.0.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "1401d8d80643bc416d61eb9fce71b543d48eeec52182696a326e4f616f78bde9";
+      sha256 = "f02144543fa5127edb9be1580e07ac9dfd43958ff5cab2e9423f52e652092883";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gu-IN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/gu-IN/firefox-161.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "c34832dc5046d26bdc0ffcd5aff5f4f46b1c22a26712840419c3c844fff1e5ba";
+      sha256 = "023be94bc8045cd9ae417cf7ca805cd9c75a52fa0c145e2052a7296886fdf6fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/he/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/he/firefox-161.0.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "63f23d4cb4798ed541434eea40a55cde02428fbf11f8b6a6888124147c93cf0c";
+      sha256 = "abe8ee5d243cf6fd911817bf033835da448c7be07c7a96e6d16ad7c85559cffe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hi-IN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hi-IN/firefox-161.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "738bf365ec354cbd976636d676463817e4fab95c2d0a8cd074b7335be2475d19";
+      sha256 = "05986e88a18ed987ffc49ca7a3ba8b2b992f866de19ddf89edb517fa26c49a8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hr/firefox-161.0.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "754096d2567bcea526eff751e387a5a44d7a38131b478972eff420569e8f3e15";
+      sha256 = "b4102949ad3d1716ba4f3e52e7e212553bad20171574af48f4ab6ceecac074bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hsb/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hsb/firefox-161.0.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "3dd318b85ccef3b25363050c283b7305d9b8889222368595e2d2fa4d74fcb627";
+      sha256 = "d95306c3174dbe83029cd1fe1d63af3bee7f6d79717f9fe2ca735fddeed83f31";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hu/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hu/firefox-161.0.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "8f46f21bdbab0710c59a8ac7dad1a1a5bcd482ff7bf4b8c1991a4b554cf88145";
+      sha256 = "d881cb072854a12689715b6f589f06abc940189072ae37d9634a6d541788d051";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hy-AM/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/hy-AM/firefox-161.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "7ca34fea2d8683fa114ee4ae6d96f0fea2ed32e8f8751e934c4996d7af985320";
+      sha256 = "6ae4ee2d881fb15eb3d58c944d42e063e0b1d622dc0819e326cbcba65107b92c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ia/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ia/firefox-161.0.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "9e162cd3aa123c7cb5a51283ef65102b03effc8c7b8c21a1050fc665896b4b23";
+      sha256 = "ef3668237d7a07ed0fd8ef9d354391ffe48b8fb0bfec2e07f7e93f317e7761e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/id/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/id/firefox-161.0.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "2aaa355830a23c3055e51397585a26b9e46271a32c924993a63dd16a80548861";
+      sha256 = "89a3d9f2976b6956d385ba1385482ead4a3c0246869f671beeb2ece4c03ce521";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/is/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/is/firefox-161.0.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "33da7d3a42f2bae1acf37631e9c2303065138d6d2320001c030e5b8156de2e84";
+      sha256 = "fb720a67eec9d4b1ec8b99d1a000551caca027024970ec05c60dda76371a3f07";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/it/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/it/firefox-161.0.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "47cf7af74b662d7e21514c55ff4af7d97a0ce482655eb480090888b5a05e597d";
+      sha256 = "ced9eec792b1c0b5257bbf1dac67006531032e54e34f2e9c003c480b33471706";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ja/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ja/firefox-161.0.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "09bfa9c3600225cd36dd58e475a386496db4f958e18e80a4bcbded7340c47c70";
+      sha256 = "fb8af9d1da86e617dff0fd3a6a7e3970e154a1e54f6cdcff9c701a3c417d35bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ka/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ka/firefox-161.0.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "147cbf4d28f3755f62c1262a3c6f8ba843f6bcee4e6b86fb0e0f5a4c6c50a4c6";
+      sha256 = "1767c5096e09d36ead3fb01793e43a051b0770a427d6e88ed00a2cf7353a8b53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/kab/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/kab/firefox-161.0.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "e0848c9dcd2539126d9a79a9a68730302b6b3ad9702cabeb77ddce9ba4f6c37c";
+      sha256 = "0b9a1738dc78e11cedeb4ced895353289cfa43d3e726185b8a8c6a52c8ee7cb4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/kk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/kk/firefox-161.0.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "b7fabdd85e8f80992fbdac22270b53c623d01197836597add0363d92ba3c0820";
+      sha256 = "215c515cf4e859e1dd6e3f45fe179fd146ec5b3464e71bf0909153f30168bd92";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/km/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/km/firefox-161.0.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "98ac41ca657359d02c6d73d21ebdc1eb1c4f08bd20f8c9f241d28f3e8c97dff7";
+      sha256 = "97588ca14f8cdb2bc449184a137e09b3853d6fdafb58af7701593b5c5bf5a038";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/kn/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/kn/firefox-161.0.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "cac22d00b582739c4b6ca044034bba3597d42581ac4250c8e3c0f0e3503233c3";
+      sha256 = "705800a3a863fb7cf54bfbf5e252201a33ed2460cf8dc9293fb21ab5f5c0c5ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ko/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ko/firefox-161.0.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "93edf98fb30a835768b924d836e6eb21f569612aed8f5976b138db479a44d5b3";
+      sha256 = "945eb9a278f3e55a3b620a8db540b7e7000982b435b569baa0f3436ef794e831";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/lij/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/lij/firefox-161.0.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "229fea270d118c68859dafc01830731d2209e42d6dfc440eede27d3b90afb469";
+      sha256 = "ccb7988483eda7d0603977e0e66c741fa96fc48558c46c43ec4f48881c1c0fd2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/lt/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/lt/firefox-161.0.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "3107e8eb6f8616884436de7fd2406d2541cd8f061c7c050b299128c31494f98b";
+      sha256 = "7e8e10f4ae52996e3ccbfbd5676302e470fa877bc058081776d1575c213683f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/lv/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/lv/firefox-161.0.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "0f9f3ff083de9ebddfdd715d6742a80dcf6c46613c8c62a82fdf7a67016f2bcb";
+      sha256 = "f9ae3ad25911e70144041eaa809a79f2815e8281b49a94227c2e3bf36327dbf7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/mk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/mk/firefox-161.0.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "955ddb808e9cfa7342f2697da2b40e0735d29b608729ce9acaad209ff52f1162";
+      sha256 = "9999428e3a361797fddea2c552f5d47eeff881c0368e88439555496d24031819";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/mr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/mr/firefox-161.0.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "3c3b3f5492785a6c9747bdcc101f66cd417c5a02c9a11d2846030a5e0a2490a8";
+      sha256 = "36b6a0446c0800985d2f4725db1191d57ea5997557e843d47ebf667ea1e12b49";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ms/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ms/firefox-161.0.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "864ec0e07425f9003f4011059597d785166b78939cba285e6137c8b2b08aa081";
+      sha256 = "1c0116a87e11290bee9b2bd0e8b58873f5d5d33bbaed7a3a1aa212b74f99378d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/my/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/my/firefox-161.0.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "927b51b4d40aef1852a59f39d7c8622d015ffed2c3f693601831d35216123608";
+      sha256 = "5a7e3a614b08c440f8635dda053a253cc20ef2331580497180ddc92e91a5f06f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/nb-NO/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/nb-NO/firefox-161.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "4d868f27b6fcdf7651d142b4f479a9256ce5999222fb38feb8b1ce5ebd5f73d5";
+      sha256 = "f47886b2900ae683425abd21b7d8aeb15d8930061384b4ee8ef9cb07f54d8b17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ne-NP/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ne-NP/firefox-161.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "1e890d8ac90f5650faed992ebee1e2d71832b36ed173fea583426d6128780e5a";
+      sha256 = "4fd025ed554be68f8371d49ee410b187fc78208e8d62390a93472b2ec72ef866";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/nl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/nl/firefox-161.0.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "a64deff92489296bc3567e17f17dcbb20cd4c2902a53854ce343c380295afd0a";
+      sha256 = "1460322d3c6faaf6e046a998d54e5c10b0f42220d001137892fa222f697df0bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/nn-NO/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/nn-NO/firefox-161.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "cabc9959e876a5a055df5f65c2270b0d33013c4952d18237095c531f9e99ac98";
+      sha256 = "e0f8f4cbeea4445a91b0c4596f932b9d5719afa5887b537252657427588e49cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/oc/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/oc/firefox-161.0.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "dfb41b3ea5b4d5629e62cdd93be3825f81778791ea6128c0279eca1781086862";
+      sha256 = "deeb1117d3b3addf6e62d0e2c30fa3217e5c2c8f0c270a631cbd9ce782538a64";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pa-IN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pa-IN/firefox-161.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "238398f2fcaeef8a634b3cc73cdb5a20736f9f053646b337d65fa9c26c52f85c";
+      sha256 = "9d4f829f5ad91704c09281ca58c68e7e5ecfda045582ef0ff11b34152d279e17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pl/firefox-161.0.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "f77a7e5fc839ae6a05a6ae95156b9501f1a31665b512f4a86519b80dcee87c37";
+      sha256 = "87f37e96f35f89410eccea750e88970e1bd491beb596b76421c8949890129922";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pt-BR/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pt-BR/firefox-161.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "36de14965487abd27c7d712d379af3cdf86a8f267c0d2a7159a341dadf88557f";
+      sha256 = "7528f61610a70f3c47a3337da7b95138e7d2d9dc03cf37e4bb7cf47d09bfc439";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pt-PT/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/pt-PT/firefox-161.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "707edc6b670ed63b25023e4c99f4f238c8657dba8d9fdc6228a08f0571f0dd12";
+      sha256 = "580b0fe99d918126fa9dd7416837c28800054c21757b80816b5d0ce1811f8e2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/rm/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/rm/firefox-161.0.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "83cf55c49da11c70798b2bed9b7ed636713ccbcca63241b16762c789ccccf871";
+      sha256 = "5d5365cc25cc5f706a32465b0fb79bd8ee8cce8550c8996a5afb415b36815705";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ro/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ro/firefox-161.0.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "d9e8c5c5081bdd2b46749a3edf1b18e380c7ae1f128df5a44628850c139c7911";
+      sha256 = "622d7f6096f9557a07027de38f9a2442293c4d4aaf9ed550926a2489648b7ed4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ru/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ru/firefox-161.0.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "c2becf64c0d2a4916dbb9348e33e7c01f865d3dbbcd813268025383aadb0c3e0";
+      sha256 = "798c670864e32488de2c3c05b002a76b1d55d01c3a3676fe9a91ea5371c6ea30";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sat/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sat/firefox-161.0.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "aa77f3b68be7d19a4ddf9d07654e9fac556a063b063c5d8933177ef40182478c";
+      sha256 = "4718bc7d585d5dff2688b2e60ed5f2f8c6d513ed952cb526c8599da2489294d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sc/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sc/firefox-161.0.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "46a96ebe2420f3e4ae6c26fea170fd60c0f6bd3aa4d9fd3d8e67b8d51bbd2e9f";
+      sha256 = "fe4e6fa262a5902f16fefe618932b6cc6a6fd6a4d22b487dd1645b5a8c0ff401";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sco/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sco/firefox-161.0.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "03dabd40036a4ba114670d9b40c07dc7d1e1f0ced01b61d2f4f6ccb6dbbd5682";
+      sha256 = "bfaabcf0fbcbe5d1e1b501c6cb967c4d7d67b315a2d652f86f21192f1f82f81c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/si/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/si/firefox-161.0.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "e0ee8b79627fd0bd3425e04d65907abcbf5365dfed98f0c24452c1fa8e89cdbd";
+      sha256 = "307cdb5bbd510dd583253364db1bbdc8bd504e5eb7e0e85126fda476099e7cd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sk/firefox-161.0.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "f57fd7916333477e6343f7c87ef70286745a1f0e2d55d3c6de369fb163ab6e64";
+      sha256 = "55872deebc07f7417f8880d2e43e46111844332843f2a49255358c7c90989be7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/skr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/skr/firefox-161.0.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "b0211466cbea31ecb09dcb70c5ebabb87db6ac6d6c3c5bdd0e7246ab0918db78";
+      sha256 = "4cbd076e9f8b6af08d332ebf1a23f6a036c319198fe2c58118e0c5523671e66d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sl/firefox-161.0.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "5904fcc3c296625c7ce98b6c81444c386cce0fd1368d0f4417ebf7825e139d58";
+      sha256 = "aa6b5972168b8ca46c3d788667b477beaa74d943399d0e271fa40b7726fbd0b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/son/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/son/firefox-161.0.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "61426faabece2f1c9d4419b43419075a9ec56482325896132abe74750f546a0b";
+      sha256 = "87bdc0fd58cc24c739efd34aa46d1aca9455efc4434d54ab7367ea677be6e7f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sq/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sq/firefox-161.0.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "03120f95f432e7d793bb7a3c972c7b68ad3633c2c2e113a8ecde0aa9cba7d67a";
+      sha256 = "d7d0fb34ff81898eb3bbcf967a59a47d6cd1be1544310786e0afafe8dc833db3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sr/firefox-161.0.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "216eb6710fa9d899151e511405c7a0045f4b6c48a793984d45b667f8d7aba489";
+      sha256 = "59c984c630bc49ca75634f6cbc917af31203a4129cf0de7eedc54a7e7fe113aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sv-SE/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/sv-SE/firefox-161.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "05f97a9bc29eb52052bfbc206305ed8918bef36e56b3086a6ef4c00df2ed8708";
+      sha256 = "5d2a9c805a29c2d88fa623b2d544fb0caf08fc41a8cd59a3f64b4c7ca96b329b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/szl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/szl/firefox-161.0.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "e1c14b315bfd20ce8b24cb24f2e60e212e0bfb5a9083bb9dfd4db530a4f7f480";
+      sha256 = "08d1b35406c1a890095c30100ead51cfe1d7e527a69b8d9a9d89310c2013008d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ta/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ta/firefox-161.0.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "793a1e943181c10dd4ca007bd143fb555340eb37b86e54ac52f36c5f03d563ba";
+      sha256 = "b138f3ebe4f52744b10446914bfe101c2337dbf515a97a60be1ea37c2cce31bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/te/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/te/firefox-161.0.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "d52cba953adb3096db67c3186965502efd65c31fa36c89c23382edbb0484ed35";
+      sha256 = "3feb2d9f53596e09f6f690876848ffff8422f39132889819fab06168b3fca853";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/tg/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/tg/firefox-161.0.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "0aaaa91630221f5183497fb1ab3a9d59eecb702eaf1bea40b89349af603da664";
+      sha256 = "1f27695558f3f6744a129d32f639047693ce5634bf1e8033c20fe10167d17fb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/th/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/th/firefox-161.0.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "f789d67951ccd45ff8b1ae71a8cbc451d370bf245433fc9b061546359f06ded1";
+      sha256 = "79a22eebbff4fc66c00a06875e1156522a3581ce57cfa4f00f6a4502ea97adcc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/tl/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/tl/firefox-161.0.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "a8ed066b7a51df2eb90e1077ce64aab152e7312e07462daf9407f3f6d46cc192";
+      sha256 = "35726ff63fb86ed9f1ba3ff988d90c783727e4a7eee057990e8704779ded55cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/tr/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/tr/firefox-161.0.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "e568cfdc2038d5945c190d2ad59af00186be018b932f9285a7ba7a4e2d8cabd1";
+      sha256 = "b5ee82b37422343ed13d13c137c3024d76d7e5ffb52e966fecadac8463961422";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/trs/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/trs/firefox-161.0.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "84783d152371fc68e6d9cf196c3644713cffe9bc63d8a5188cff6730ce814b81";
+      sha256 = "dbf1e972764ceda1cc6980a90c2c1d07ef1482a6e5ba856c6fd7f25fab124de7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/uk/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/uk/firefox-161.0.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "7cc61e6d3888f791f7314c095b485f8a94ed7c322ef229f50a257daec22704a6";
+      sha256 = "1854003cb0b83b2344a009996120843b624fe4bb5346545146bcf806fafd7873";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ur/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/ur/firefox-161.0.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "ecb7afde942ebcfc48524d6cbe7788ce4335930e886805ba683ac50ece93dc14";
+      sha256 = "555bd7b6e7fe8805a8bbf047625e339dea06b0d63e479dccb086ef55120480fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/uz/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/uz/firefox-161.0.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "17881a835d2803ba31c36bcb9945fd57e7f08e2a8c468868f8667736c22e110a";
+      sha256 = "9a446884104743c1da62ae39d38644aad2637289ea5c81f583793b4191bd15ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/vi/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/vi/firefox-161.0.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "91d2dac2959b807b4feb800a06ff0cc753c6b9178a519b9783c67789c8c7bb4e";
+      sha256 = "c38296b960acbaa71b597d7f0eb9cfbc1a555aa08c3ee24c29b9cb283fe21ed4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/xh/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/xh/firefox-161.0.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "a0d6408d5a7f5b6dbf6e9acab157cd4d4aa15bfc9b7e2700c7e0219d99bc84b4";
+      sha256 = "a29421a07a4f2e8eb8ab3ec73f4f75325b935cf974a16e8a2c5c07573d4a0924";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/zh-CN/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/zh-CN/firefox-161.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "03e0ea5d0e8b5f172850663b0d01e92766b533fb858cabeced7f9e5c7251f76f";
+      sha256 = "5fe65ed24bf02d0a46a78a814548da8e7f6340eecf410ff4607bbd3f0e4a5096";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/zh-TW/firefox-160.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/linux-aarch64/zh-TW/firefox-161.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "113aec9800fe72104c1fd67b79504cc2bff8379e0586f9a371da7850b912b6a1";
+      sha256 = "6c6f2ef70b534eb1b91c7efd9a43d63a06b8b9d2d005d6aa499ef834df2f2627";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ach/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ach/Firefox%20161.0.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "86d97243c68d881bc80192821261973db6ae08076d4afaa25c459b42aa20646f";
+      sha256 = "16c70460e9d7467455937ff0366c4972ae5c51859f00252c0cc62f80ecd5b02a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/af/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/af/Firefox%20161.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "207d82b05455a56f425c9ff17ae4e07c9dc95d9754dff7844ddfcbf5c1605e77";
+      sha256 = "da44afc18dee256496b0b21a40cadb588463bd4d405691a3bc5817afc59a1422";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/an/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/an/Firefox%20161.0.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "49bd3775ab75f15d3a0584ae7acea2b6d6c7adea4b74e6e0732bd49222db0d56";
+      sha256 = "39aa70db974c07a4d1ad5b12692eb0e958740c47aa858b0f6d3a51b6b2692128";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ar/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ar/Firefox%20161.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "613c79cbdba3d3929b735fcdadacfc25d2681d0d383df81ce0d3b6f4cde6303d";
+      sha256 = "5091131bd5f1c90d1ac55ff965229d98905934c435032888442c4f9eaf5525e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ast/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ast/Firefox%20161.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "2bd83e36b8f165e0ffe35b713039ef611898c50baa1397f9e88a6803e6646ce4";
+      sha256 = "9526a7ab5e970cae9c995927a3c141636acb7d13de16a52f1f2915c34188baa5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/az/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/az/Firefox%20161.0.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "6cec9db5755fa7f16768d597d221fcdfa509f7f3f530e2c3e84d9ca5cd4aa22e";
+      sha256 = "a5bdadb3db8d39595da24b96aa9ef092db37220673682faa770c7cd9ae2eec06";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/be/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/be/Firefox%20161.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "55181e65ed1812aceaa94a752864119b14d762a2b152aff062fd282f8eceebb3";
+      sha256 = "f045141005bc720bf17542c42d90391b07fe7d75d9740b3ac7c5b6b196b44bb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/bg/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/bg/Firefox%20161.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "d96291c93ba4b948a112d2bdc0fe89e87136642e35ab3e359cd665754df7b8ba";
+      sha256 = "8ed77e4287781b14288317b4bb726e0381da2ed09ac92d8e450f5efebeab9cbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/bn/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/bn/Firefox%20161.0.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "f121062a6659059464ae036386374c4377d177c8519c3c2265ac69adc32df6e2";
+      sha256 = "1fd6c693ca6354f8b5f6902d362dd88b2d5807c3232495262553d69e261a66b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/br/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/br/Firefox%20161.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "ca9cb4dbd5ca70e98b6f30f984cb55e9866941c234411f2a42c4860441dd9e57";
+      sha256 = "74d523b6f65aba31d771b856d2e8e1af63fff0b13d6a4ce87079f79961c79ee4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/bs/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/bs/Firefox%20161.0.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "40c6af799c8e3a54d78eef565d13ce6ce442bb6c5d0d3649393ea79e9c4e924f";
+      sha256 = "bf2ba30144f1678aeb6952501addd080f77d799c35985c9ce7a74b89be309955";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ca-valencia/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ca-valencia/Firefox%20161.0.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "19e701afd8a8e9c6705a90678cdcf8df9654c00b7be7decb732f2926bd57a719";
+      sha256 = "2b01e85c369de31d312827c9df0f8f15598cb2ab485c84465f5c96070605051e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ca/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ca/Firefox%20161.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "f87839865725f6c766500f0b0bc5f8c7b2f034e588a8960fc0aceb117557652e";
+      sha256 = "a3a8423dc2b6bea9fbb4b6a77a76d506598e3f869246847bf73a60871fc42509";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/cak/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/cak/Firefox%20161.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "5725ceb3fb867ee11f5892c9b066b7803b76889dcadac43059abdbc14fabb0e1";
+      sha256 = "71d1e39af4f8a986599765ebe65df5d95b79cd98c6d7a37d230ecb3004bd0824";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/cs/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/cs/Firefox%20161.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "39bb76a1f0c995e356b286ef2ebf00ce966b977a46e062a0bd0ac736559f2739";
+      sha256 = "bb7c7b43b76d4fcd2fce7ae2a3ccca7281d55bec37f0a31ba9ae09a0207325dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/cy/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/cy/Firefox%20161.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "014af17e2fdc40b93304376ecbcc25077b938e22b5143badcab1bd03a1e1bce2";
+      sha256 = "e62bc8ed96a94f919a3a240ffa211eb96bd3595b6ae95a7c7a0bd769f98f9380";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/da/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/da/Firefox%20161.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "f8bda2b549c413fe870be6e70866d2ba450645f7378d8f14adeddfcda34d3fe1";
+      sha256 = "0c7e333fef7f73c84a4466b7560bac58191803d8cddaefb3b0889a21e3af4566";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/de/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/de/Firefox%20161.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "4118c7c8f12bad5eb4fd84334e36837d9948515c62e9064133d345177967e681";
+      sha256 = "36be8bb8286be408021a233c50895be2478f33258fe28c2bb31b95a89c10044f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/dsb/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/dsb/Firefox%20161.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "6b2564f3c6a9e81c1766b9a541aea1551fbb3344bcdf9fa779794d02fa1256cb";
+      sha256 = "038c8ac968c132ab49accfaef76d9339038f9a0588d09906cff0c1e3e3355b90";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/el/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/el/Firefox%20161.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "8929310f58f9b7fdae9e8b7a004547dd2c7f8f8677c21d5d1afb112514f5cdb9";
+      sha256 = "79e9f7c45ac3c6f764308852a848296f4ec12ff1682656f88ef6b331f36a4dce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/en-CA/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/en-CA/Firefox%20161.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "aa7da12327b8ad534c292989b30cab08f199dde04068d775c2136742c9792773";
+      sha256 = "c609ca5cb4d4cfbcf11127b659a06754510714737083ec049df5bc2e04fd531d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/en-GB/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/en-GB/Firefox%20161.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "061429235e2a003791941a8eb8546f268539d24f216e39662bdf1aef72c85d35";
+      sha256 = "64278076de466c7cbb4bad138dde96cb005cb382e38e602c7948d2f1201263da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/en-US/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/en-US/Firefox%20161.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "db9a522291d82cbe9a2b2922822def4db0a79d4fa3e614979039d705b13b1c25";
+      sha256 = "18f398ada9ba9faa5458dc01c2a68fc7df35517283be2e7a421a0867c5f47f83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/eo/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/eo/Firefox%20161.0.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "8cfaa38bdb7a960245e94f8f3da90b6477abedaa8fa32fdc0a1239dc1ba135f1";
+      sha256 = "bc08e6995f79ee02508efd83c9bb3aba549e92558bdc960451182e707a3ed641";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-AR/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-AR/Firefox%20161.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "9543921ee7e46ccf85f1db92eaccf579cd2162fbe5515bd1a4b5e2f870ecd218";
+      sha256 = "afc5f8601076975f28f39628f63c6d8e6a1a0f36d7112cef3a80f17f44ed5ee5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-CL/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-CL/Firefox%20161.0.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "215780516ac2f8a0e36df6b8b1b704271a677d3d9e8bfe85f8f37c93d1ea81a4";
+      sha256 = "bf360da061c073f4acb88702e9383a2f9b939a0eafba10d221a44c215ccb9b9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-ES/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-ES/Firefox%20161.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "494f5ba34039a7abc0a5e55edd2e7ed73f215fbe0d098207c129dc49873adc4e";
+      sha256 = "45aad7758d22954df112138d276fe85e083e19f5f2e495dbd86dfd6d5d53ed20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-MX/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/es-MX/Firefox%20161.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "14679bc72dc0bf155257bbdbf0afc2c69331577ed3b7694792f4d7c0bdeb7989";
+      sha256 = "03bc9ea3b6fd13855e464bf298eb6214e6525f53d1e072dcc66447acdc9f1e58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/et/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/et/Firefox%20161.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "8819b2abc0b3db10c332052da7a30dfb29e8b7a68c9a574a49f233336661ff0d";
+      sha256 = "4eab9a1300808743194103314fdef5ccae343fb8fae583ccdb12639a50a8dcd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/eu/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/eu/Firefox%20161.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "4042a6cceed2634f8718a0837bd40a15b3390c3c08aa610210100435326843fb";
+      sha256 = "6edcced52936cb3b05e9f518e6cfa49ba329e9aa1e96456b7fac9044af618047";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fa/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fa/Firefox%20161.0.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "8deddd52aea3f95c183a7406fbda5cc226be9aaefcfedb3b6e5f2156adb564b7";
+      sha256 = "a825766173cae7ec02bc3ff21a24a50899f699650b93ad6bdcbb1271993b570c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ff/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ff/Firefox%20161.0.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "2aad0e1bac321215d69a7276f14a91c37e9744a79390992ef4f302a7ad474055";
+      sha256 = "d129a8b0671ed5ec4863a3b9423c592235545e1a45df11498de0f42cfa64321b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fi/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fi/Firefox%20161.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "2588ac3daf724262f029e37e513eb524da9348cb5dde4d72d6bbbd505e00c7cc";
+      sha256 = "fa34330091e226f51bd74cb60463020397d9b4696fdd5a3169616f2ab880ae05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fr/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fr/Firefox%20161.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "efeec7784fc37f91eebdf8c371fb0ca3b7fd79c14e6b9574efa2e6173c8ced93";
+      sha256 = "21eb6462a695bd1d81e1c69e11c513061da6fe12a706ec288b3798116eb3eac2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fur/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fur/Firefox%20161.0.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "2f87908f326ca9c3e99c75886029ac705d338bf27a5afc8721ffb3ef96078c90";
+      sha256 = "2574d5f57ba1bfa2b0cf168705c59a1bcc39bf323de9f090ce15313d16f73c48";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fy-NL/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/fy-NL/Firefox%20161.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "cca8ca2e9ce4f5f8c8de8e26209494401d0d0c0f6b134422319ad86a2f185fd6";
+      sha256 = "fc698dc1c4207e3d3cba5fc1fc112209501d3c051179093addb3a3bfc953a4c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ga-IE/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ga-IE/Firefox%20161.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "855aa6e23e771d2a5d8afcd3678b8a9a31290a1e4da88b2b18ec8e156befd159";
+      sha256 = "8cf684261e2384d138ff850b38e29ea343f6f8fcb54535885ccd1ef4256c676d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gd/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gd/Firefox%20161.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "87063fcecef6eb04c7de732b14bef64c138445b9537f2e03d85ffaf0f4926e11";
+      sha256 = "fb957b2e464344586256d306d4d8bc4e32845523024f3b8d2d1bd897321e5f58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gl/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gl/Firefox%20161.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "88565903027c74725e530dc5aaeec8324db8564f4e09a2c2d7fb5bb539b66b21";
+      sha256 = "32859e3b94ffb1fff827349356564d17c3e04b0c3ce46bee8fcc7f262f44ac9a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gn/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gn/Firefox%20161.0.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "599f70d265645352f8ff8bcef9afafdbfc9004007b86cd5255fc3863febe7573";
+      sha256 = "034e7cb76fcaad1d5f3553e895eaffbdcf08ca97626e16442256fe491529200d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gu-IN/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/gu-IN/Firefox%20161.0.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "0a0d203de83068dc1e4cef3fcd1537b7755a5bcd5a1680d83b00cd11dbb48b03";
+      sha256 = "3d01f1f033c9f8dc16ffe7689dd8eb4e16199d854c743e859ff9858a9691b6da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/he/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/he/Firefox%20161.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "042b12bbde0abd2b2088b77c288b383026352b72c6c35422760949c87133ab15";
+      sha256 = "4da69637d5836eae1cf318433138fd13536c3d66d0fb43d3a20bc08be6ff97c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hi-IN/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hi-IN/Firefox%20161.0.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "9c042564a49a5a191ce74f2c209f01c20ee1763e7118c69c66f8086fa03109dc";
+      sha256 = "6b1e216bf6a8f97bcae8407a4da17f5cd5b733ee0883bb9c749c25d11130bc22";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hr/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hr/Firefox%20161.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "91c6a9854bb137d3d6b763bbe5832a7f1d984016ab521618fe30cc6f75750dca";
+      sha256 = "18ba0afc2da0ed0a70e1aa3419f21021db943e1fab224f887dc0f935cb22ada5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hsb/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hsb/Firefox%20161.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "72ba1cdfd71d147933531469d04af77e2442d199f3a95879eb276b61d924714d";
+      sha256 = "9f32a5c9a7f3a6ed99bf553021a0e3dd13b2040ddf4c1a1f072dae5bdd2260d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hu/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hu/Firefox%20161.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "edeb216471bc1aa7381f7d2a24f262ff7accade1932a17a40aed58928ee5244e";
+      sha256 = "2a44e8295b60a0e509b27d30668677da760b743ab2c3d1d346c6b7c5f281f986";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hy-AM/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/hy-AM/Firefox%20161.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "6df7cfd2f71c5c3e562b88e11116c22a9f3f71a7f0527e0f5cf9ca6eacc3a122";
+      sha256 = "e4599af26a61d9bbfdf7e3e0953124086cdcb91d60ed114c63aed047c4dc8375";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ia/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ia/Firefox%20161.0.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "026d64fb9c516d270a481473b7a3c7a69a59fab52565262fa2a3634d36c24f96";
+      sha256 = "68f32fb302ddccd90649ea8177daffbe9c9ec1fa00883f0acabf83a9a3042136";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/id/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/id/Firefox%20161.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "b788c9c8744f308acef1f3f022ea0c565e35be5ed6e9e3270bb7354827623408";
+      sha256 = "8e14b151acfb86b731ef5023246a68afe2b9cfe4540f04ee5c049599adc00fc2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/is/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/is/Firefox%20161.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "8cc9a1e50e6a6601599ec707a98c004d7843c698346df540a75e2cccd9529b5d";
+      sha256 = "e1ed84af54e04b640de9e207e646c221874f46aa48244e0ff80c2f65cdab698f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/it/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/it/Firefox%20161.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "18e89951fc77049896e83c31186d48da31cd8e9fbc6b0e51a4f469bb00467db3";
+      sha256 = "d20ce84960e3051b44e196a71b3101b81ac9287ae4105985eb9c0eb3193630b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ja-JP-mac/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ja-JP-mac/Firefox%20161.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "8d1da50294583a654f6b44af70936b6f058c862040956f76cd93588531bb61da";
+      sha256 = "b746bc3b72ae5b9af286c32ef8dc694cd093316c877f12dfeabe611bb6c8656e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ka/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ka/Firefox%20161.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "3d83e630352a29db17308cd3713ea8b324bbd21c9eb6d6242e571657cf6ca747";
+      sha256 = "28ac3ffbf96a73de13da16afa37e5552abc261ed2c781b53ec51e0dd51083434";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/kab/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/kab/Firefox%20161.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "aa7918de610a22c5a2b959df3b77080967b3a3f73d7bf0ff7801cedb11c6f39f";
+      sha256 = "91b2913c7ba9a1a4c172c8effa3f15fef2c5076149f41d94f2d69f6507a078a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/kk/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/kk/Firefox%20161.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "d289cbfd973ccb526103854a0cf311a65cf878ae2d4071a3e8b10d06a33544a7";
+      sha256 = "1cbbc36fe02cdc46442d435cb505ed5bb60f37cb77c5c84f9f5fb4bf15be4454";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/km/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/km/Firefox%20161.0.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "a4a64ce91ee2c1d2913e28bf34fd1d6a9edb39655dbc5023fff23b7f6366d9e2";
+      sha256 = "a036c3345f656beebcbdddd5ad4f026b91c5bcfecfebdd03f786119ff87b15ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/kn/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/kn/Firefox%20161.0.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "40678fc6986215544feddd98faf08c665e13d184d7763e2dddd8fd521b22ae74";
+      sha256 = "95bac82616ebd086c1c375535386e971a98a7529d126be776deb2c3803c9a9a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ko/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ko/Firefox%20161.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "04c1f194e5c0eb4fe435285ce7a5afba1c3f126c7c0145859b74b6bda9220c59";
+      sha256 = "ba64d28e8c781c2ad2c2de94ab5b2fd151987ccd464bc0f5d5bf3792c6abcf3a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/lij/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/lij/Firefox%20161.0.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "a7e1afefc9ff95529ef9497d14051d447ba69d454858ff9af17adbdb95db3afd";
+      sha256 = "136240ba8ac253e6eb365c02e17ceeef817edf6e45e8b50dc122219402d3556f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/lt/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/lt/Firefox%20161.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "2f6e3aa2757255d83f03617194e9e6f12879ea0b5fbe16f6a513e0066a0c1dd8";
+      sha256 = "2508046795a50ea80fa0d51cc31e99f95dddf98de9f7fea30a8061ad4824f6f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/lv/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/lv/Firefox%20161.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "092d649b510786ac22765bbaa67df53e4378063930ddbfd71c517a6d8dd1c10b";
+      sha256 = "38a009c360f9979de24a7a356508a59bdfb74c7716a942aeee2d2ee6e64580b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/mk/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/mk/Firefox%20161.0.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "6b8cc0415ac37584cc508f49c478f458a85c86f66c372d2609e41761f7a9d2fa";
+      sha256 = "e4144406b309fdb631459115fb61979ee2f8605191c3c69864ac8695d1e8af40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/mr/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/mr/Firefox%20161.0.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "9be6efc95a5e7b25950cb4abea431bb45bae91e45ffbd627b9134baf8b19b36f";
+      sha256 = "7ec37f1e66fc47b97eb16e3e6dbd92a576aa919e101759bebc67e78ad7ee264f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ms/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ms/Firefox%20161.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "c1e2fde190255956a48a3a5698ba63ae0ebb730112d498eb47657ec91fb42751";
+      sha256 = "af503ffb57a687f8022b365f05d391b4709c84939ec09b6329244481abcb39dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/my/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/my/Firefox%20161.0.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "141d32dd4138cf03601bef9ce2bca058c7f1893e1ebfc72488cdd0f03ed7d9c1";
+      sha256 = "5fd6926a781d37ba9d39fd7fadbc48dc23c44506e34df245134701100e623c78";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/nb-NO/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/nb-NO/Firefox%20161.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "c7b43a347e69bbffe28f77edea38f209a9b2e48508a9cc51e578804316d638b3";
+      sha256 = "49662a13bb6cfd16014f85b736b261608d701760ceb3ad19ad1369d068275f7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ne-NP/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ne-NP/Firefox%20161.0.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "0bf056bc5723e4fff3b3bd99a664964e16a3ce5ddacf9cdb9d8e24c094138944";
+      sha256 = "6ffd733f1c39e5a4e356d1d09d644c479a3f3ccd2d5f5531add9f980034ef497";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/nl/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/nl/Firefox%20161.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "31041845bf5b25367bb7a7f74b40965856a033d4063ed693297721d1b75eb8ab";
+      sha256 = "e470a9ff500635f74caedf1d5e55442ef81ab5fe1ec4d4dfeb1969497b721fbe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/nn-NO/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/nn-NO/Firefox%20161.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "a5dd7f94a923f76566cf98ca6e31c5bcff22a394853ef93b17e0eaaa3dee2a5b";
+      sha256 = "8e8dd636f74aae8e70bc1966467344a05442aeedf8e52cd3627ac3ec2ee9fe95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/oc/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/oc/Firefox%20161.0.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "687cc8d86ca12713c8fbf38715dd6cb66482fc8cf26ab6ac24a22763d961f111";
+      sha256 = "3d8f56932b0b6a1ba4b324cd8fcfbe9b62f915dead41baceb0d502735c2599cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pa-IN/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pa-IN/Firefox%20161.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "06d107a88cad89e2018105099ee539a4a4617d3ccc4414de63b704698afd9642";
+      sha256 = "ebd9ef93e6da4398635ffd26bc3090edd61b57f285fa83c0b23e704f57ebe2f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pl/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pl/Firefox%20161.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "89ff37bb2184b08369eeb0af1da4c9cf7cde0a14f8d306f81772aec32d887cee";
+      sha256 = "1c5424ca44b238eb8535c42961fdc393119f0f63772d596a829f18a27944ff36";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pt-BR/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pt-BR/Firefox%20161.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "9e591d23c5e99569d89380c4707531e01c18fd539a3e521baa94c96f11e1d108";
+      sha256 = "212c32215d2609c59b1ee566979e669f8b709bcebebf8814ba717119fcfb3c50";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pt-PT/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/pt-PT/Firefox%20161.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "60c4d8771c6b6985f5c3c3772e6f081b0966108b7a47b6c60a5945b90ab5322b";
+      sha256 = "32c2b895652bed20996d5ef2a4805712b0d12c4865263bb6edf2131518e648b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/rm/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/rm/Firefox%20161.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "b9b9914a288f36951df26c806ec62becdaf7a42e3091fe03093fd92f20290bf7";
+      sha256 = "4e6dc37c40d02f9e6ed0b3207a34223736f82ce233c3cbb09d3dcc71445fe87a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ro/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ro/Firefox%20161.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "24007f5b016522159e10cb962291c37fdc9ee586a64c48905b9f2b0f0fe88fa8";
+      sha256 = "bf6e97e35361038f5faf231ace9bb3c99b5790a6ae294e8d5370cff04c0a2c8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ru/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ru/Firefox%20161.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "cadac498687fd78a21d92767dccaba9a486b25c77c67510b52e87f926b6ebe87";
+      sha256 = "ba672ffd1c7fdf1e23ce44a91896f4d2972dbc736ade08972653d3a996294554";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sat/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sat/Firefox%20161.0.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "58ed14e0933fd6e2fe0ccb976d6553d3c11c9c105e6ba7fd8f986532e0ddb042";
+      sha256 = "1c27e17ee2f8d32aaea1e07bddce6ab15ef12501f3cb57fa7c1d5f7d037b9112";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sc/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sc/Firefox%20161.0.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "d1a919b40eb05b0e5a097207d678e15583325dd8656d288b315b1207a9175d97";
+      sha256 = "4c18c6e49e45ecd04dbb46ec57afbbca0eb7c25c9c0ebb4def2029573400105d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sco/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sco/Firefox%20161.0.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "68f331ddebc30db0db479d69bb4a3bb180c4ad3c026a4d75111dd521f9810731";
+      sha256 = "b3c8d5c5ff4db78634cac3de19ec9b792464c01335316c96cb5e246a6c424f10";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/si/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/si/Firefox%20161.0.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "cb67e2fa40c23ea764d3524add656739cd1ff0af66a1f5ea476ed6b96dd061c9";
+      sha256 = "0bbc72873048f225b67139c21029964458e9e7eb863b0bbaac30e4230e188afe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sk/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sk/Firefox%20161.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "d97403c646e247e0b898ec6ddc3b154fb659947e32a66619c8023961bb66bbbc";
+      sha256 = "10e6768ba68c284475609a6368278e766272b9374c4fd13e7b2c8c92ff367716";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/skr/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/skr/Firefox%20161.0.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "011896ced3a44ed8120090222f328ca80ee4605d7150606dcfbc7bde95d59e3e";
+      sha256 = "69b997a9c4eef9d31112dd385b434ee39d7b52aa684226f831a1013eb8e72270";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sl/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sl/Firefox%20161.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "62d4a8996a2bb9b8c40cb850ab6b5ef1a98d103ee49ac539f406fb534a58dca0";
+      sha256 = "512ec6f9a062779e0ba03e3bc7b8f86c0f8d2e3fee7e505fbc4238a479f63025";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/son/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/son/Firefox%20161.0.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "b8104a018cbab738b54ab4042e6e3cafada3ab29ada32c62b81e1c1d7ec673f2";
+      sha256 = "599ea429e0c7f0307606a34fe88a3e9b2691eafdd53dbf075201fd70fa8d2c81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sq/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sq/Firefox%20161.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "cc1d1f059131bef8bf611b00f15f5fcb507c1d224a0e5e1deb696eeaa8e1f2ff";
+      sha256 = "7c25b2032569e27e037255087298dcbb16738b899e3eae2588758d308a2ae02d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sr/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sr/Firefox%20161.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "0a7bdf4bb9504ab51b86eeaff9282f77eac764c2c5a8da395dd5f0429e8dfac0";
+      sha256 = "b2cdd2e8d06c1798177b1011a30669793fb023624e7a9e8b94f7a6de0e7f0c30";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sv-SE/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/sv-SE/Firefox%20161.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "9554bc3ae90eb11a4f914153fafc7001da21cf25c5913acadd6535be52bed1f4";
+      sha256 = "566afcae540c672687d550f87590ca296e1f4b926b0ac2ebc399b58b6a1afcf4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/szl/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/szl/Firefox%20161.0.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "9a3c45a1dd8708037c6bbf0221b5288206d375764489f162dd079ee70f235d68";
+      sha256 = "8d21d0596df8d6b5d7cace764ea624847b964addd3031a2c514124145af12b86";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ta/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ta/Firefox%20161.0.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "a85783a5e2bc8bac5e5ec90e0c22bd9b0e6af1d8fbff75cf4801e14c997f820c";
+      sha256 = "197acc9d20b3a71eb45d50a7ec56aaad01d60adccfbe75574c844bc16f899fb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/te/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/te/Firefox%20161.0.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "46911cb62075f8f381d378cf3d4802a694b3aadf7024d457212ab9a4732d4046";
+      sha256 = "ab0985d0b29a8ab8530b27379dd148fb17483d251370dda464db01399fd58a26";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/tg/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/tg/Firefox%20161.0.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "483885e0dae3bfbefd900da6f97fdc0028229b1d8b31bae7701ca5ba3c251995";
+      sha256 = "47e38ae31b4a3b606c4a02d5bff9dee5b2be1dd1e36242bcd166cfbfbea0fcb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/th/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/th/Firefox%20161.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "db0f380ac3bedf619468c987299e02437cee5ed7663d7643aa84821650866ebb";
+      sha256 = "9ba1972ed146592c378e7ef46708a843957d2114fb27740ea4a4f330b3f889fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/tl/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/tl/Firefox%20161.0.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "f18c8bb4c4ca82e11aa9f894bafeb0ef0e668976c2447aadf9605917ee7586f2";
+      sha256 = "2833c872b621bf2c9c60d6486ff8c0c28922692cc88dee1234efe790fe3a17b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/tr/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/tr/Firefox%20161.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "48198af6edaa38c67f5cd97637917aeba48f080a3f3c77ae42e7aa7ac0fc5abc";
+      sha256 = "2332139656b8a539106b0f7e4ffc0213d53220e90a113d4c3b3ab1b41f200439";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/trs/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/trs/Firefox%20161.0.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "d2cac190b6bfbdf7172ec4eee517b944c3343e127f9cbc32d4900cf0ddf99327";
+      sha256 = "d058c5e51390debaf5389c7ac87a1c56f53a26a652b15f415fc4cf9f68bd2d87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/uk/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/uk/Firefox%20161.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "5d4c4360900ef6f4acc667c529f4308afbd57135fbf501f707790af263d93ffb";
+      sha256 = "fa27668ebd1f1770d63ce64918fd9c58c990765006b657c2fb5ca4a3f585f675";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ur/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/ur/Firefox%20161.0.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "6a62d3168bb69b9da86137500de9faf4a7440546150cdc23b9030a4249330779";
+      sha256 = "b060dd64ade0aa0440cbd7c0271b5d54d0f0252bbce466dc220bd89d80b7cdde";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/uz/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/uz/Firefox%20161.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "ccf83a8ae894f8bc7aff379c84ba29c00177cf00c50571a7fc73d1b081b9b37b";
+      sha256 = "74ea803e9353b19809181cbbd99c67d66ef3eec0538eb0715dadda29e09148e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/vi/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/vi/Firefox%20161.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "1855821dd90d3ff92b013b9254c32a350ce35667118299f5b953b27bb60ad908";
+      sha256 = "0f80a6f5931dacdb2521849e16214cac01a20609183feb291819733ee23af502";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/xh/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/xh/Firefox%20161.0.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "e77a64cabc0fd0538328e924911cad83da952954b54fe534912130e276b94d05";
+      sha256 = "3bef1f546746e12b745a73758e828cba8fc2153236ab235d2a22e0a90020f2fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/zh-CN/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/zh-CN/Firefox%20161.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "b11def29e27c792bcdaed85b43dce55384c0f67045c5674b76619bf6d139e9f6";
+      sha256 = "281677036be102dd3dcf86722f371b84be26ddf88afe8f3e51ad6de0d22c7703";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/zh-TW/Firefox%20160.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/161.0/mac/zh-TW/Firefox%20161.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "acdee899ce1723431c8e5020491dd602c10b0abd305f7ed2ddc1cd7547fea8b6";
+      sha256 = "83201fc24c7346896bcb79d68a488774aa940e5f27e8b40d4475c368f0016c9c";
     }
   ];
 }
