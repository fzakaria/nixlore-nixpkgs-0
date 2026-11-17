From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-bin-unwrapped: 160.0 -> 160.0.1
Date: Tue, 17 Nov 2026 09:12:42 +0000
Message-ID: <589414.patch.5039a756398a@nixpkgs.nixlore.dev>
In-Reply-To: <589414@nixpkgs.nixlore.dev>
References: <589414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589414/commits/5039a756398a9d7178d4b96f69f8ca78e467b8ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/160.0.1/releasenotes/

(cherry picked from commit 72ddca225640f56c42cbf277819fd1f540694a04)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index d308ad461016..74ee19c5d32c 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "160.0";
+  version = "160.0.1";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ach/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ach/firefox-160.0.1.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "a053e78969a6d009e5cbe369dbb9e046bd4657341196ee056f3eb47d167a879f";
+      sha256 = "9e56fa89155d53274159b0b185b9759fcf7fe229198bfc5b2be813fd31bf5416";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/af/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/af/firefox-160.0.1.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "4400897d1aed775d675246b04552fcd3cb7f162f079147018a690169e283f337";
+      sha256 = "1a504c2b44316c130062322ebbead1b2597086c739f21b2b50dccfae60ce150b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/an/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/an/firefox-160.0.1.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "5d43108bfbb24ffdade16e336848e57b55586c0a81b7ee2b55b17b3590a07dfd";
+      sha256 = "e7af57b44a823fcd758d632b09ee3daaa3299db679898588e0118819d208d338";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ar/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ar/firefox-160.0.1.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "972478344a0ce0926df6e88a31f7b626e5854f401f71f47d4f687123717d9145";
+      sha256 = "0b825318fbf4aef3ba70fa8766d95ffcef71f390adc5caa90ef56ad68be1f179";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ast/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ast/firefox-160.0.1.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "c685f3f96ca6e1ee6417774c25a8ed2d42496fc4a57f4a8f47385a04d00df32e";
+      sha256 = "eac7f6877d3f01383e3d23687f48f8242040278e76238a749783b4ef3e79824f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/az/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/az/firefox-160.0.1.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "532e05933aa4665bf2dacf3224a8b06cab576900aa889f9ac7588cc3cb1326dc";
+      sha256 = "f8b86fff3a650cd54ceb5be134e0f5ea6eed550a16a405d28be99ce1fcf02889";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/be/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/be/firefox-160.0.1.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "34f990a9bc834dfaa1d45f9f6cb246c8a1927d77a67c9d1b86b0aec60388f08f";
+      sha256 = "f2ffc8d2947aff801a3b758e6f01ec15c1fd4adb2e766ee0ec55ba93ca4d6bf0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/bg/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/bg/firefox-160.0.1.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "298af5de6322ce9347a84d1adaf54ce8cccabac552bf2500b426632635ff8099";
+      sha256 = "375c01191bbc9817c5814501c9103361eaed66ccd80d85761883b835ae2db1cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/bn/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/bn/firefox-160.0.1.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "2844adf60dad281790f6be1c5526673412e3d72171792a983c78b212754801ef";
+      sha256 = "428bf449a1607943a4439bcbb23b5c3c0a4ca5d52a35b6a7221f3dcecee7564c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/br/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/br/firefox-160.0.1.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "9589bea5d632d27108f450a192241827ddab5bb408a530e4586720b96eee058b";
+      sha256 = "078e0b3876b70b644e1fe01393a74302d9ce85e704d367d399797f9a91b5ee2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/bs/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/bs/firefox-160.0.1.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "b575b2b4ffe54ff2feb9e29eae57db9daeae9a0e5820ddc348b3a976ef9ed568";
+      sha256 = "6b1da928534076cc864d06f8963ca437947ad758a63a998e77a755e7b03cb601";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ca-valencia/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ca-valencia/firefox-160.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "964f83aab0ad8074f1cb701a5ca26a6bf050e858abf2eea9a52061d2126d631a";
+      sha256 = "2ad28f558cd0411b4a42439439bd55bee66cb5fc28e409eca245a311b9a09f43";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ca/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ca/firefox-160.0.1.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "ee5220c5545592ee1c10b666db061485ef70c1e9ccbdbf660493e7688b30e432";
+      sha256 = "851636509c9ddee316d3092ac116c150791b35e021718f0633f38309502b6344";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/cak/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/cak/firefox-160.0.1.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "48cbf14800c4c5df32650c213e356ed17a5da903af2765f6a3b35c63b28fdc3e";
+      sha256 = "678dd2f54be9bdaf25f73ca3e503dd2307ff34562a76a28a05f7891d1db04240";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/cs/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/cs/firefox-160.0.1.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "c48927f0b72d7d44099e23dbae00ba31a73966f8b8c6dbe3a4d0dee57d158b9f";
+      sha256 = "c03956292cae30cd9fb923ff921fc370dd48311ac6e4540be1c2677ddd6b6cb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/cy/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/cy/firefox-160.0.1.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "ca482aa2fa86c3a5989a9dfc33ac8b3106deccc48f20927c876494391bdf449d";
+      sha256 = "56c371ee7e3b389899e8980f8a372d9ac31ee36cc2331f12342e3b786e3b9671";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/da/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/da/firefox-160.0.1.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "8107fe68346bd719877a241d64d4956adb198f21f1434e553aef18629d088094";
+      sha256 = "19aa9cbc895da37996d1a905870a483fe78029b97f67624d03ba4bad72750dce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/de/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/de/firefox-160.0.1.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "5a5610c122516d2259642815182d1a8d3063f4126f21119b886fbf0f9599714e";
+      sha256 = "d0b5f07deec226621f6ffb08fbdf18faca4f7110117104537dc7d306efc2333e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/dsb/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/dsb/firefox-160.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "3ab019e3eb26df3847e926a5a51f8b4beb59a54e39350515d4fcff1273c37811";
+      sha256 = "108491879bcd38be088110418ed8c861a94fe8c19399b92459e3826a4ca63b42";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/el/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/el/firefox-160.0.1.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "cb8afca1ca12adde595ee38c5a15509d4a812fb694265c45a89eff407f634887";
+      sha256 = "41b355ad3fc1bd85ed527adb2fac1cb3218962fac53edfb6ee49b5e9fe3984d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/en-CA/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/en-CA/firefox-160.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "d94cbc66a8a8d2cfa0e57e58e9af1447d33a3965143d30e05491109cb8754c7c";
+      sha256 = "2414fe0547dfb17afcdf0d833cf6f1195518976ee746823c53ff26d0f9b9fbb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/en-GB/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/en-GB/firefox-160.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "3eee365478b2735f453e91c5576627251ac9456e9b4ea00bb77bc04cfeafee43";
+      sha256 = "3ff24c4f25ad44be04ab3d96bdf9dc263d9c6d26149d1391af48b0a73ed1afdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/en-US/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/en-US/firefox-160.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "fde774e9757c8878534c05ec210db592bf6a1b244c57941ffb2e364c04f35fcd";
+      sha256 = "844d8a77aa4672a08ded949b6206f84d91bb82f6637c090fd58c3126e9d44119";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/eo/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/eo/firefox-160.0.1.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "8aa40b15505e21455a1d76ec535ad06b6335d3e01f3c7180e03a84ac067198ac";
+      sha256 = "88c8a431553dd0bf714e3ca0bf437bcfa2e8435b6b50b1bb5fc3d57d714ca652";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-AR/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-AR/firefox-160.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "270d56d980f7d92d645e3039eed0d6a248f0b2a158fdf43ca6f54de8a2fbe8e1";
+      sha256 = "4ca09109c75b265ab6ce297940b970208833361e6ab26796f7661f17497ccc6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-CL/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-CL/firefox-160.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "ad60060a8423b76d62dd487a026a22f0f4f7bbb349d47beaad564cdd86249dc4";
+      sha256 = "1cc08d3a63c41f456a0f477bd302b38ab1004e0bb7eefe5e805b4e0b3be2b655";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-ES/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-ES/firefox-160.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "4e154181cddba54ac6cb1b67c7a369170c53bbf9d58db68233c43d12bd4fd8a9";
+      sha256 = "a127b193e1e6df98879e2f979cc790c331314881af6460602d841a02200ede98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-MX/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/es-MX/firefox-160.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "4b6a60329c5f1a4fffb93b0b9f7d0417e9c4861e84c2df1b539b7bd797cfcbce";
+      sha256 = "6a05ecd93fe57ad1a5c542175b87ca3891ba7d8ecd7df5897d78493837b68036";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/et/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/et/firefox-160.0.1.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "1668dbb423ec81148df6b2b10816362d66dbaf07da915c371e9114b2c8dd336f";
+      sha256 = "88353f96ac32bc3313486269e890279dfab7ad1657196ec66d545f7077de2f96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/eu/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/eu/firefox-160.0.1.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "67d3f7c05944a2321de8141a149f55ac13413c0f3c17e981a94b7acd75fe138f";
+      sha256 = "7c89e4da89b56d65367e256534f5f43b23cb471faea4fc18977b5f9c39286e4f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fa/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fa/firefox-160.0.1.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "74a99836f1404a9f08eaf76df55d63c96a0668dd35753d51e4fb60d970fa64ea";
+      sha256 = "5aa488fd2cc0994d37ab726ee64abb756d4794d1b6f58fae2ee45e1ac90d672a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ff/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ff/firefox-160.0.1.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "5a17f0c47c9f320ac4c9a9f2e19f87e8ceb7767231ce03993d7411c9aa71f24a";
+      sha256 = "f40e0b9516697fa5b7dc9fc192ab8602fe3bd9f5c254c35c77649ee21a7e6087";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fi/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fi/firefox-160.0.1.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "c6412e0cd06c23de4000d1bdfa682c0b635216f1644e5f67ef09a45575dcb9de";
+      sha256 = "2e652c0b6e6047d76e27df61847b57d1d5bb6aaf975ed97d061e92987ad48ca5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fr/firefox-160.0.1.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "760634cecbe2fffa2867a7ef749efbebbf749f606c1ad9818acbd65d0b6ca9d9";
+      sha256 = "4e921ab30355eda95774bc089f55a983e23dfbf0413e57d67a28d75176b73402";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fur/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fur/firefox-160.0.1.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "51e47ad87ab874b47ecd4e2bd107f95cab8c9675745fe0ba6ba330404c7c3ee0";
+      sha256 = "4ed5f4f490a69d212e7e5eeaa8b87de2602268f2499a557c6b7aa6a2cf58dc24";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fy-NL/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/fy-NL/firefox-160.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "42e3beeff97547ce98f52b228e43ecbb1e4e6753ca23ceb1dd929eb1a24d4065";
+      sha256 = "4480b3cf5615d4966268aec5844f636cb23609698dbebeba7aa13d3783a87953";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ga-IE/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ga-IE/firefox-160.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "15e765895c67a1fd41e28ebea8ea8aaf07a30289539c54901838b0780186c40e";
+      sha256 = "e44a87791b23c3a8ee62248e35a38b206307e50d08e75fe2096a00c2091d35f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gd/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gd/firefox-160.0.1.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "b1d855c5525c99f92bec34713356f70fc59d75bd03a09f106165e5e030ac275c";
+      sha256 = "bdacb83d61b00aa10a3fa0774bccc93775128a347986c9ef406c0ae791ec31be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gl/firefox-160.0.1.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "47f9d05b3870896ae56f736f5b7836fca2b5c0c90a922584afbf38db5ee13f80";
+      sha256 = "12040259d7db82879c4a85a61d09ad8ee886262c0b08db3128ddab2dbddb7567";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gn/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gn/firefox-160.0.1.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "b521c370cb3933081dfbb971c666d152a9ccb55bc7b6d72f8c3251349850e834";
+      sha256 = "8d90a063f17eb0bf3d40fd6d4f78116d14751f115f370a1f46f60233d071829e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gu-IN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/gu-IN/firefox-160.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "fae0b23622a784e628eeca09331cf92324cfa6e531810d1fb0ec181747b64d6f";
+      sha256 = "8bc4197eea4443d763fea8a38412f98a87df284b2536505850861e475cba7f4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/he/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/he/firefox-160.0.1.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "dfa3a6c3af522e5242655f8e931af43b3f9ba9a432b41b492b22420465cb4c2a";
+      sha256 = "4a32c187a382038b0c80c44f8535edefe8a0a87ca95b09adfa4e4d5d0d428be4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hi-IN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hi-IN/firefox-160.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "3317ee8b26fe9d306a0aaaa757f7053a5717b28d7bdfec9717c5b22d753b539a";
+      sha256 = "ea608f4163ffdfb490fcbce6e66775998c4c3d70c37b282fb3615eb0ee2fd590";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hr/firefox-160.0.1.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "ab8d111435782091ba37664d21ec910ce85233333900a2654a2e966e5247b2ce";
+      sha256 = "716d3d2623d0c30cc23a1caffb1dfed72fe38438ce6644e265b2ebf93acacfa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hsb/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hsb/firefox-160.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "65cecce8081ec78902d713eda5004fd36d0435140e795097be8b9930ae0cde52";
+      sha256 = "3e29aa422eb6953e4e984392ea22d0cae6940b85af2ae066d9dc0268f4400cc0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hu/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hu/firefox-160.0.1.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "559d182f6f57473076ccf0b83f44fae91580a23a5d835fdd8fa779ce624785d9";
+      sha256 = "e57a1a85e09e2f14dc41591b2b961f25cd2f068d8455287cb997ae448b35e7b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hy-AM/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/hy-AM/firefox-160.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "919b209959386378dbeba7fb42bb785fa0ba0e5314e41ce0e75e0734da46b795";
+      sha256 = "0e882625b9492a0f7ccf105670087e64e29ccb298880df1013999b8df8d062d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ia/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ia/firefox-160.0.1.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "db812369a5c68bcfd8c29c05030b90aa3f4fcbc634438091df264757e6838c3f";
+      sha256 = "7526ee892ac70db0227942f9194bd4f033bb80e8f3d966720148e007fea397c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/id/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/id/firefox-160.0.1.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "6bee843705d96f3bae50b67546308a4ada89cc6e3211ad75fd7c0f5a9e64d713";
+      sha256 = "61c0d7893b4f9b1be03b317bbee9fc1f7dd612a19b585bdf1c3c77b513a6dd13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/is/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/is/firefox-160.0.1.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "dac0606e5c0c77c36fdd5f20fdf3eae3a727c74026bbbfef1f69b44b12188243";
+      sha256 = "bb37ef53b6df72928e6c9ab30a16ca6232e66ecef8bf0c6374619101f7eb7388";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/it/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/it/firefox-160.0.1.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "7bdbbe3ee0cea12040921110986bc8ed4eae39dfed58bc1bc41638d9f9abab91";
+      sha256 = "6df213d75d11cdcb24c2d75f25e424426acd55498719c823a448a51f01f090cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ja/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ja/firefox-160.0.1.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "8da46645b6203d6075fd42fa507018bb77bfeaf3ccd019cded9037d1c6f0b08c";
+      sha256 = "23ada07d9e9b3d7f1b37915814b2368aaaf1d9f5a9bd5a5c2c3ba51f1cc821d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ka/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ka/firefox-160.0.1.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "40cfec2e1ac166d7b72a9fdfdbdbf5d7d006c2c64951aa0513d92bededec8e0f";
+      sha256 = "2c2797a141162d9b7abc551d7bea9a539939dfd1b0d7ce9064cdbf11326c3882";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/kab/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/kab/firefox-160.0.1.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "6644db1ed9a1cb315119af856d7d5beadd0684b2546c7ec8bcde0f4a555d8be9";
+      sha256 = "85d01031d8c48467bdd5438fe29f5df1abd40f780a3c33ca0aeaad1da3c54a7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/kk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/kk/firefox-160.0.1.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "04a65508408375d67b62652256fe1742880698abd4bc65bf0dbb74989f50ec91";
+      sha256 = "3fe53b2da0bc9d0319a18e8baa56a82eebaf52b6f5e97e6d3ce1d6162ce2eb8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/km/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/km/firefox-160.0.1.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "6c1d01091b1badcff545465f0ab1aa8df7d304f2a4f9d799ab27b13fc0c6ff05";
+      sha256 = "e4e5d358bb9503b7bf135345beb150f79ea7c660c710257b25218eb0a3dcbab9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/kn/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/kn/firefox-160.0.1.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "b5282016febbc08039e821924ef1fc840b998960250fb00dfba315f8d4362816";
+      sha256 = "8d6112d7cfc1a90b1079cba6ac80b63961fafd6cf40a6ff919bfd71023aead13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ko/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ko/firefox-160.0.1.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "6ce2e4b241c23b64c6fc1efd9026a880ca341388e18f62407b12a7512dad28e1";
+      sha256 = "9d6b393557f8ba7b0193fd14cb98bd48a0750b8c2d55868e52d2b35529ac84c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/lij/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/lij/firefox-160.0.1.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "691856dce6820e6b1df4a946236d81aa2076d3eecf24dd71f078f40c6fa2d02b";
+      sha256 = "cdf274fce229fad82753b61cea78c5bb930d6fa36bd3d5cd3b45ff4a6786c562";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/lt/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/lt/firefox-160.0.1.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "1f72ef6b6a1484b7f60830cdee3ad53d26392440937ba1132a80509cddf23d5c";
+      sha256 = "0be300b8ff1cc43459eb985945c200bfb4a995b6f2c66251e4033f79b34e6365";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/lv/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/lv/firefox-160.0.1.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "156e2d48d0acb25e6a9d7026d95a70198ecf41927a2ff45b1a6d73b0a8ad6c5b";
+      sha256 = "4fcf3ca7b61fa3a16e37370b830e6723ada6faae7d65668eb52fe2e738af8404";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/mk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/mk/firefox-160.0.1.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "10deaa7aaccb66f70868fdb52df82a6605b1747ff2d732305d1fb8b059ede250";
+      sha256 = "d4f5ec5ea5d728461b71ab41e4e7fba45d1c7b8585b71ecde6ad0fc5eec47bc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/mr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/mr/firefox-160.0.1.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "9db91a8f545751f107b768dd1225c930860ac198d32513d7ee1ed0539c98a4ed";
+      sha256 = "3e2359fa6dbbf91e1cb15e495f4154b8d8a2166f2d3c02d0a0caf189e5e93be6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ms/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ms/firefox-160.0.1.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "9b31b2b090e0f8604aa3bacb833a6b8903a9e11cc70f513a31818aad063561fb";
+      sha256 = "2383a5ecf1017c0f074a197b38c1ef19c41c7c5fa7a8f3de81436ab81bd4498b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/my/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/my/firefox-160.0.1.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "27af95823d54f2f1f18d29d1dee34a31fb57977aba3c1f4aec714714ae01b8e9";
+      sha256 = "b253de50ab20fcf9c9632b142caf8b593d75581ca5acfaa23044d594c7413202";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/nb-NO/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/nb-NO/firefox-160.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "3ef9f10a071f9d6fc8bd83480b0da87a89d5e62be2b53487afb9bbda6e740e8e";
+      sha256 = "4dcb954ac997c3464acccf374934fc4d16e52c3ce4830fedec550368413acebf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ne-NP/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ne-NP/firefox-160.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "efa0c68f7c660faee7b108a08f2351032d3a19fcfd66b72d13d0fad9355dd694";
+      sha256 = "16c08c6dd7f8fae587936f36750a91e23771809d8a0666b249818ad1927d0ba0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/nl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/nl/firefox-160.0.1.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "e67b9064498a7c410939d8c42ab4cfa40ffe6505b3b0830cb0795c544351f51d";
+      sha256 = "c1aa0877d09bb633b5de11885e2ce5fc3bcffec605ddcf4ff7aef2fd66fcde55";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/nn-NO/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/nn-NO/firefox-160.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "5d29011d1731c5d1170c99deefbbf511f3397b9df15c282fcc550d59e7f1e4be";
+      sha256 = "3b0c6903e43dd2d85cd229425f86d8e8cc448ef655d9815db289538d5fa4e3a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/oc/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/oc/firefox-160.0.1.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "87f76ccbc99f08ed31ba0b9387a5316723448f7e8ba975f79a689d89f16766a6";
+      sha256 = "9bfbe6b3df4a94aa51de762190446d6b373a6992a23f0d18d40e9965dee5cd4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pa-IN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pa-IN/firefox-160.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "b57ddc504cc40c7186b6782e4acf84fbbb63563721fcff4bc8d35962c5ea414d";
+      sha256 = "d787e430f6acfa6740878e8440d46885d7fb73786292c9a666df4c90aef8c737";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pl/firefox-160.0.1.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "80bba8b1e05836229b107f98bd48a0900a5092fd59758d173676fce42e82e733";
+      sha256 = "c29b6cfff78a64ae1a735caeb6529a006df4633ac9788199acdd6c704c5cf08e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pt-BR/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pt-BR/firefox-160.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "d3b8dbf65e3b02fffaafe7e62adc9060a4c4e0294656d37aaac46f5eba442c8c";
+      sha256 = "7cba08876cc090ebed3fbc75ace4702b5d7a6cc9c26512da245b9df1fe099113";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pt-PT/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/pt-PT/firefox-160.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "6c16585e04bb4e6be6a5d239af86cab583b162fa8adc40fb3f9b423de84614fe";
+      sha256 = "1a9061c65d6f97aaa02b9a9688b5efd4693201781a3351822ee494c0b696bee7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/rm/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/rm/firefox-160.0.1.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "fed53b163460150575fc1eb1ef7a569afb421555bd2500d28c0904fcceb3c372";
+      sha256 = "af6559b742d29bd5cccd8c070623fe9574d4fd3ffe51cd10e9cd8581a4fc170c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ro/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ro/firefox-160.0.1.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "f7a65c243ee32dfa55f91a25c699e320d74254320073b8e75319b035bf45f574";
+      sha256 = "d63abfb69cbf79a5232bd5aad54b9c15ab981c7727ef8fc0affd1e5ec9a36599";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ru/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ru/firefox-160.0.1.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "74a4ddecb25c1240a048b5ddb63d826a2502f35601ee2af48804c153d02eddd9";
+      sha256 = "c71ab93aab9a0af48243b2ef222eaee524618bc40042a3d880bc14d5eb1af811";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sat/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sat/firefox-160.0.1.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "86c52c588f7fcc401ef801283805e1e54bc7d24685948315b6862160f1bfd8b8";
+      sha256 = "4aad7e9ae3f763f0021e6da497b86d4150c2a22e2302e9b6422f9cacc8981f97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sc/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sc/firefox-160.0.1.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "ba12c22deb4bbd7686aa375ae4f429229c3831b2ed2b74e6078a9713f529f7d2";
+      sha256 = "b193a3d48ce7fcad95102c95d68057fd3ddd8ec2e134cd4cc28e92be86f62f39";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sco/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sco/firefox-160.0.1.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "c2007547ee4b400be20d534827abedc761d6cf0d7a317651471365930dc3abda";
+      sha256 = "8811a474ece3381be266281c022b36d3c888468f3b652616b0e819a02561dbfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/si/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/si/firefox-160.0.1.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "7650ac6717ca7aee2b2c6ce596f0209b947c3a21c029a3f1e01f4cebdf07186c";
+      sha256 = "3fdaf00f1cc37b96d6d316c7abd29c73f523c356d6c47232f2060179ea1e441f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sk/firefox-160.0.1.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "91469c2df79444374afca482e180186e6e9b6f09d7504feddab94164aa45e9b7";
+      sha256 = "0f346b5b6845618fd4d3561748ea672f84de98982315495de57ea49d7e2e1995";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/skr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/skr/firefox-160.0.1.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "9cab8fe67cfd5e75ba7146a14e8c70b5371114869451ae3a31fa31d9f6044b44";
+      sha256 = "63f7f66b56d494ad1ff0108d4dbe83f62574dca98e66495e2d92243a2b84eeaa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sl/firefox-160.0.1.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "50815fed4f3a7d263bb4a39a9ea081c4ee6b3aa4bf1eeaecd13c37bc47a2b86e";
+      sha256 = "0e9ff221e9033fecafda02f6413f9dbf89b55367cde2849c1ac45a57d1a7a54f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/son/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/son/firefox-160.0.1.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "200ccadb86e0cbb1dc09419a1daf856a74dcb1aedcf249e877908fd4e17f0e4c";
+      sha256 = "ab1da5c5df2bf3de3cea60bedf90f0329a40e318fdca54cd0e4ae63980dc433e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sq/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sq/firefox-160.0.1.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "7758092ec6d251105644430b152443be8745a586652fdefb7ef02354b848db02";
+      sha256 = "93059b33b08af68560024c58dd998a6c50a04a47d002f265c71652a852188bae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sr/firefox-160.0.1.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "29215715ba838f27780da730666582e494885712f8b34bdeb81f8983549d4e85";
+      sha256 = "791c5386ccbc420671ae1b9e3d50da4584799f4cc2ed8ea53c37bc0fd43109b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sv-SE/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/sv-SE/firefox-160.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "cd681052578b874ea94cb5bec714adffbddcd8b2ef44f04e3c233b6cbc12f6cd";
+      sha256 = "171ab5553b487dc0610cbb71b2277fc8dee4f2f268f76dbeb1f554354de1748d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/szl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/szl/firefox-160.0.1.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "ace791b6efcb3858dcbd92abf4bc4c29a47f9a45bbf2920fa3708b01b375aa31";
+      sha256 = "6db82e6b0db4fc4da1d4299678a9aa0d10afa63b16ed137d70ad1248d5c8660a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ta/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ta/firefox-160.0.1.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "33ee32702f8530a4786930cbe913e685d3338e0724fbae7ab8a2ae6c20537b20";
+      sha256 = "763456e8e0b9e81f1ca572627760be4fc0a416a4b66124120efb02b73b38022a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/te/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/te/firefox-160.0.1.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "b75f793db6f1aee1a4f2148753a6e84d07f75daf509bb2f1bdee3e445e5fca13";
+      sha256 = "36c1a95b9473e955ddcdc16072c2033b82e7dac28e3002a144d96642495f9b88";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/tg/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/tg/firefox-160.0.1.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "42f7076f18f0fdb038b83e5d9541786384e0ce1d409d8f67ae5ec8f2caf87cc1";
+      sha256 = "5ba8e40effc16f68e0875630ee410e6bfa97558962c5231045a0252d0baac4e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/th/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/th/firefox-160.0.1.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "9a269f1c1d1d2c1521268a7663be28e0331a154469fc2ab71c5689d530e436c9";
+      sha256 = "772cc9e23067a665aadbef4be866af3523d0c592f1ca6c5919ce3204e5418846";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/tl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/tl/firefox-160.0.1.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "178664b19ec7fd6e384d6b20bcb498cbbb094fa337185b475f8b549073e2ced7";
+      sha256 = "041decac83bf1ebc3f7a143c761bfc7d3f83a11e4237e354b746a1fd0b774d5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/tr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/tr/firefox-160.0.1.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "08e9b3e1253b984ff29457c80f9a11155ff64cd1702cfa793b10c5b8578e98a3";
+      sha256 = "500a809c1b65a524852733a88450a6cc2db98a94aa5a6781d2d7e1cd9d38aa00";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/trs/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/trs/firefox-160.0.1.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "310d0a91f04d1bd89d72b12f3d4806587cb800eaf421f696931e212deb48bd1b";
+      sha256 = "9f7c5cef9784ed31563fdbdf48b25ad1d5381f4d1afb32455370c2b03c5658de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/uk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/uk/firefox-160.0.1.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "7fc70866e5fbd89a829c7b95811d8ed81c6e9e123564038ad5ca03e997291c66";
+      sha256 = "843f050d68e1e900026c1b66a0b3e9fcf4caaaad7b3077180f03ee865d60c6d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ur/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/ur/firefox-160.0.1.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "09635e79cbfbf5f288747ae4eb517cadad7204063b18cecd5cfde43e7ff5b686";
+      sha256 = "2f663855e55cbecab624e5e9dd5de127b4fff64a42539ab4efd6e388f9784a62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/uz/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/uz/firefox-160.0.1.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "979ad76d5154bf2e09f79b5a76a750f18e491b385c6b186fa0747c563a2cf740";
+      sha256 = "40f63877c3c5687405111df2796be6ed5c412f92d44cf9678ddeb7dd378ff1e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/vi/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/vi/firefox-160.0.1.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "1a615cec3e46416aa3b0ac2d33957479ebace70899304328ec1769d89a0ef0d8";
+      sha256 = "1d3f1c178ece4f1fd54dc6f80e050f315b22059644894a0fc7ad86387c1f2b37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/xh/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/xh/firefox-160.0.1.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "73335af9d6f59cd7247de8029356ec1fa34f155433f1de37dc0e44adf4e7e214";
+      sha256 = "6cd591cfd11bc047b354201b65eb1e8134b0928d1ecb3adbfdf44393e346f33c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/zh-CN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/zh-CN/firefox-160.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "bdd76204b05deb0670fc43983bc208444e69f2bcd17562d336929fc0328e1c62";
+      sha256 = "e15cb40ea011925ac5d6b4ab376e174f62223997b30df1cf10796771c2cf34bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/zh-TW/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-x86_64/zh-TW/firefox-160.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "d4003864bd0a649e2ac7d3576a55ed7aed3d3517df0b680330030b776a63e962";
+      sha256 = "393f3ca807617c70533132c5c2aafa1c8af605d905ea4727f277bb6a50727af7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ach/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ach/firefox-160.0.1.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "58d0b27155fbd4b776eddff0b0dd0a127e3a45d45da4fd342d01e933060e76e6";
+      sha256 = "9462f7f5a3f66cd3a655ab6d1e7b4d05f9eaf8ac4eab9ad16c462ce5de86173a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/af/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/af/firefox-160.0.1.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "a2c9bf5db6b4d668477dc3862c0776a24b00c5c5a71fc5a4d6bff262b3fc741d";
+      sha256 = "7bcc3146aeb2411a48b90a710875da205d011cd2de9dbcdb2daa8d9ab46c5fff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/an/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/an/firefox-160.0.1.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "32d928be5284f5d67b335e42743239593a18b57a2ccf8d091e3cb1954879b30a";
+      sha256 = "8d282c2d54298bad847d5b1ce207994163f1be2d6d068154ae48bc8fc6aa34af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ar/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ar/firefox-160.0.1.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "2e92c0ce528908550c9b6d35e946175c20db62669e515e3a3a0cddbee6749a83";
+      sha256 = "af46b7193028fb21b514d5aa2b4e49a52517cde77c59d7218023e8fe0c0c9c57";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ast/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ast/firefox-160.0.1.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "60b92100870d009b164f75995bfc05cc1063122cbe0e10569f0e1a333c1592a2";
+      sha256 = "79c5671c789a0f9db0fe427a9a899fc5b2a9c115c49803e0771d1de096f8fc17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/az/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/az/firefox-160.0.1.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "7cba1a72b90f0a0515aa91798f1e3854348e72df43728d44602c72c0b5e87b4c";
+      sha256 = "c76718f0f8892e4e632082b52d5524e24d393d446fb23be92e713fc2290815e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/be/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/be/firefox-160.0.1.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "dc20f725e153d73463fa16eb1cf3943b913363712154fb614e277b38e5332541";
+      sha256 = "269daf7e03cb558da19dcbfe1c5b35121a2f920299edd1a99bd2b95db6da62ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/bg/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/bg/firefox-160.0.1.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "48ebb087d9df21313d07c5ce4f38c9092f9f47d1f17805b1fabc18855a1b9187";
+      sha256 = "c93afe56a31902626ca0c7defdb9a11587b4142b329ce95702141dafc77081e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/bn/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/bn/firefox-160.0.1.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "628b85970e544c3abd71aeafdf53eb63e09a6d82b2e0d39297a0951df50fcdcb";
+      sha256 = "8ea815c7b466c564a8bcd95c78788600da68926b1ca6b8072c179f175d2e0042";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/br/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/br/firefox-160.0.1.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "4cbdc009657089d006eea7ee01c49864f87a0a9394f436e723512c862bf29543";
+      sha256 = "bf0d8cc0834a2aa158034dd3d211090422c2143a6db1650e1d83d30063912d2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/bs/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/bs/firefox-160.0.1.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "20d4ae3dac2960634a1c610fb928c8036f5dbc1069e45e7ed7dd247dab793634";
+      sha256 = "dc3e9286e854793649ee4f93807c93091db8db96a8ebda3c7be8249505c2db8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ca-valencia/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ca-valencia/firefox-160.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "96aba9b6a5ca33824958ecfe671fd400987a7f00babe333e06c3440dd871f25e";
+      sha256 = "21f243de53c8b01a27e84c3c53349440bc57c861715b232a468ec57e6435cc82";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ca/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ca/firefox-160.0.1.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "f0d2930db252b0cd19cb1469ba022dcb31d4402572e950b9531cfcc1251daa5a";
+      sha256 = "e198f6f58960649330426e6f217cdd9abb3a477d281232d38305b7ccb660886d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/cak/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/cak/firefox-160.0.1.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "b1a916964f9538d63eb3f34048daf2def8d9aa68e962d91a3eb31c69cbe007f4";
+      sha256 = "9af50d4f84b0325bfae41c7b6a13a63a7e425a6a85a1166b8f2ba2f2ca8afe04";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/cs/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/cs/firefox-160.0.1.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "2503e494234c52bb9f34e26a9095be4475209842344ae06d18bbdce58492fa8c";
+      sha256 = "83643796d1d6aa9dd1f911e306aae2006ba6a2520d653410e174710205d43d0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/cy/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/cy/firefox-160.0.1.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "c8a033545aa0a16a924a917ae69a7809237f75b4dfbe0fe55767aad30a787c81";
+      sha256 = "23846415c2c6a152e0c4fa151aa236a4b8d5c2d68645ca1e38ac97af3c7fad37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/da/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/da/firefox-160.0.1.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "95eeef88e3707cae48be2de6b36bb3a61c5fb84db0b4eb365db3d905f4fcf9c3";
+      sha256 = "3fda35e48af89f88cfe39326502446c3433cad59c393eb90c3c4ca4d8b6ee396";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/de/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/de/firefox-160.0.1.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "db598e051816fc75a9a3fa999583d9c4f2a27821451a94caafe296569cc85d7b";
+      sha256 = "121146ec37272deafa198b1f687748cb988d1baad2d0b34034eec258239f37a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/dsb/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/dsb/firefox-160.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "24eb6872ba78b535c60f2e0a26426cb7718ea07a7aa86820b9a1c438fb5518c3";
+      sha256 = "c2fdb2e86e330c50c68628f97ea7d08b88ffdd1b28143fffa4a9863db5cddb5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/el/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/el/firefox-160.0.1.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "d0e0a9bd768d2a943a43737169981763b735c811e4535065319565e7fb245008";
+      sha256 = "fe8930829cb70eb94dbd4ccd6714e1e95dfaa15cae49ce1983443d91a868d30e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/en-CA/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/en-CA/firefox-160.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "d3f122d6fabe70b872ae85b6c2822c13455ad3cbeeec91eb3e5d60cc7a9dc754";
+      sha256 = "e89270a58172a487fba5e0da2e923aa3cd1840168b364422e2a00e9fef187e6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/en-GB/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/en-GB/firefox-160.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "5ef0188c7444e56f8494732bb9c166ef0ff8c9a29291f2945a95407f883fe752";
+      sha256 = "5a627439b5eaaeaf14e1541326dd0f269d3476e69577ddda2389baecc9966798";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/en-US/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/en-US/firefox-160.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "0fd9e4fd7ab97f7b1eec42f70e809080679498ebabd78fd692f0b94f9b6bf92f";
+      sha256 = "6cf6cac855472e9268ff611d897af1bea951ae9cdcd809e2ad1bcedce6459323";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/eo/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/eo/firefox-160.0.1.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "9ea640112c812e2d331e1c230aa1931de6320b2f8aedbafe379cc0fdd788a36f";
+      sha256 = "fb1af2535f48a083e39f97c6e3a4814eff579b23fcec56d9c19c575db62d34da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-AR/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-AR/firefox-160.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "8086fb5dd7f478703ede8c87fb87d9ddcc1ba58e944b37f26149e815829feec7";
+      sha256 = "3f79515266810c8fb7d0b32982924fef8c8be508b59fa92f73be8c1dff31f79a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-CL/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-CL/firefox-160.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "526a2bd79b5ef3009866408081f1c884b88de70a87df4ec41b5586b8627f9ea5";
+      sha256 = "5ed251bf86ffb152585016cec6cfd236c2a39660c94f0f3d7957eec0786c1a7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-ES/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-ES/firefox-160.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "78033ceb9967483977f616c05e3f26567dd7296ec0477d40a68cdeadd6c46ac0";
+      sha256 = "19eba0c4c392570ef2a840da5abad851f438df8cf8b1030a7794e3edf04956ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-MX/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/es-MX/firefox-160.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "76c3bd24d237f6bdf3ed3c16d2e8026a8c09bbcb85a265dc2cc9004730d0c5c3";
+      sha256 = "29c1e1bbeb980b5ae46f56612eb729d393d660201e0b18da5ea73e28972d30e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/et/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/et/firefox-160.0.1.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "5fcbec8fa02e3f1fe8e1af415f37b4537a80648d53d0c8fcee077324696a44b8";
+      sha256 = "ece3be51cb8a226efd083e6ad0737255b3e1c291ab79c9741cc9c88ff9934b2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/eu/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/eu/firefox-160.0.1.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "ed55672423a76fa82d1cfe868ce976d1e573c183f61178777c7c22606518aae0";
+      sha256 = "8ff7a295ebd6c548b9cff1d04a40468b557e6e1ac101122d8a7b520c437daa6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fa/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fa/firefox-160.0.1.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "ad1d56c20885dad4b07ec429aa55b94aa755bf5fd94eeb2dd776392ab72c7308";
+      sha256 = "ee7ee22d531b8985cf2d95393f49c0ef1ff6206a6146ba33d29ef211cc32b876";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ff/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ff/firefox-160.0.1.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "b6d69a29e08ff98c0f8c576b37d3db636ea17307cb236de05bbcd1b250a4a7f5";
+      sha256 = "a030ed6b7dd3322d619b3a234f57d3ee35fe7de0678be99f4835b400508028df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fi/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fi/firefox-160.0.1.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "ac05045e0426a1cb8a40f8e16ce8bf1b11bcb73c8085f17c7ecf05437563b66c";
+      sha256 = "2ac29533ece4676f96947123577fbfc81b0889a2b988a7923f057d14e89cb4b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fr/firefox-160.0.1.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "34ac0b465a29bacac188951bce4e1dbb08288eff237a02a0d5e48da9de42e398";
+      sha256 = "721762c42314e123e952588f7a9e3c6bc58d2b5dd398571d83645bcfce941107";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fur/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fur/firefox-160.0.1.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "ef40187e17048701156f90e24f9114895a3b44aa01728460d0302f62924b9235";
+      sha256 = "f1929b85cbed7724e32c396a9e9afe5716551173034d37125d79eb0e822f1cdf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fy-NL/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/fy-NL/firefox-160.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "fd1c2e2235ddb8cd42c5167d84c5ec1932867c6c31f8e3b6a49c68d2073c5b88";
+      sha256 = "aeca40f3323eecc30f21384e8361e837db8f06e26ce887c2098d0c0d61591de4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ga-IE/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ga-IE/firefox-160.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "808a2d5b53102b612ffe33bb109edafe56d9d54912e9962bc2ecfc6c9883602c";
+      sha256 = "41d9f88827f6cabebc0bc5d8909e93d96927fa87a73e3c6040d753f80d93e36f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gd/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gd/firefox-160.0.1.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "9eef7df8e4cf02ec7bfc9911b1866a51ca6e09dea569cce14dbb5a3dc6f1f563";
+      sha256 = "cbaa30c45d61bcb02a30abc4c969c892e32e5ca657b4115c04b9750920f4106c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gl/firefox-160.0.1.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "2faabd24e53afcda6f4001affeb9b1a349fd5b6c10f9985cbf81f04d345b693c";
+      sha256 = "fe8229b67ed374ddeb576d31e38a46609730ebe899a18481cf81ce3b2225e5e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gn/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gn/firefox-160.0.1.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "cb232022ad4bfbf8ba40e6390c344402896e322ac3e244985c51f6d2ab54103f";
+      sha256 = "1401d8d80643bc416d61eb9fce71b543d48eeec52182696a326e4f616f78bde9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gu-IN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/gu-IN/firefox-160.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "39ee262262ccaa45dd3ceff65c97311aa887a8a8f08efceb7d11d956fdde7f53";
+      sha256 = "c34832dc5046d26bdc0ffcd5aff5f4f46b1c22a26712840419c3c844fff1e5ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/he/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/he/firefox-160.0.1.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "caac865c5a75b6a9a0361eb7af57fd6ee2fa3146cf030a6d0be8d29e09a2fc7d";
+      sha256 = "63f23d4cb4798ed541434eea40a55cde02428fbf11f8b6a6888124147c93cf0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hi-IN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hi-IN/firefox-160.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "6bbeb3f8a9e00359c8a8c61e30b88173a522dbf1dda0da2ad393c6e075daa063";
+      sha256 = "738bf365ec354cbd976636d676463817e4fab95c2d0a8cd074b7335be2475d19";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hr/firefox-160.0.1.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "e2a536dea1482e395c220e18c1cc3597a0eb0375d51fd72e00211125886e6e83";
+      sha256 = "754096d2567bcea526eff751e387a5a44d7a38131b478972eff420569e8f3e15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hsb/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hsb/firefox-160.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "e461f63ec84e54c2702e6ddaee851394918839df0969afca25d06a476ffd1aa1";
+      sha256 = "3dd318b85ccef3b25363050c283b7305d9b8889222368595e2d2fa4d74fcb627";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hu/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hu/firefox-160.0.1.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "cdc4a9e9e0c5e32ac268f4eeb93e96c10f48a0f8c05db121484a769a7afe64c8";
+      sha256 = "8f46f21bdbab0710c59a8ac7dad1a1a5bcd482ff7bf4b8c1991a4b554cf88145";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hy-AM/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/hy-AM/firefox-160.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "e9b7b03ac69bc888945254780656112f5941ba3bc08e0e0c8a12757653900c99";
+      sha256 = "7ca34fea2d8683fa114ee4ae6d96f0fea2ed32e8f8751e934c4996d7af985320";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ia/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ia/firefox-160.0.1.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "4901e0f329838c9ad91928eb0a74364917df99b2f53c1ad2d7bab1f1342bc211";
+      sha256 = "9e162cd3aa123c7cb5a51283ef65102b03effc8c7b8c21a1050fc665896b4b23";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/id/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/id/firefox-160.0.1.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "95241ee4c6768049a73005f48d26e16e37d8b7182f9b3be2032f143677b898df";
+      sha256 = "2aaa355830a23c3055e51397585a26b9e46271a32c924993a63dd16a80548861";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/is/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/is/firefox-160.0.1.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "b5288f9765a7d90e2eefc1d7fa944a20a7df91fed43c00dc060264664b7d0c68";
+      sha256 = "33da7d3a42f2bae1acf37631e9c2303065138d6d2320001c030e5b8156de2e84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/it/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/it/firefox-160.0.1.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "bde4fc764a335f0cbf3776bcae6070758eb95c49bbf85d44c831e4576f093ea6";
+      sha256 = "47cf7af74b662d7e21514c55ff4af7d97a0ce482655eb480090888b5a05e597d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ja/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ja/firefox-160.0.1.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "64dc53d80990e19f3328b14bb419051d0b06cb0e6ac8f6c19e1356c1e87ffb96";
+      sha256 = "09bfa9c3600225cd36dd58e475a386496db4f958e18e80a4bcbded7340c47c70";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ka/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ka/firefox-160.0.1.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "dd4fc01d721ebe8a0bbc9f53f2ae75ea50ff2db33899fe19192e88b5ff6de5d7";
+      sha256 = "147cbf4d28f3755f62c1262a3c6f8ba843f6bcee4e6b86fb0e0f5a4c6c50a4c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/kab/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/kab/firefox-160.0.1.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "bf172bee2aedc1a830591ad6e1a538fedcab607ca0c294308b5a3ea31a8f6739";
+      sha256 = "e0848c9dcd2539126d9a79a9a68730302b6b3ad9702cabeb77ddce9ba4f6c37c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/kk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/kk/firefox-160.0.1.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "0174b711628681c99847931a4bdb54a645558532714a73dc9a30bfc0d73ad9e2";
+      sha256 = "b7fabdd85e8f80992fbdac22270b53c623d01197836597add0363d92ba3c0820";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/km/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/km/firefox-160.0.1.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "ba12c418ba137554d44405e21f095723246ed141748a28ab7213a0933ee7e297";
+      sha256 = "98ac41ca657359d02c6d73d21ebdc1eb1c4f08bd20f8c9f241d28f3e8c97dff7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/kn/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/kn/firefox-160.0.1.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "a801b225bd51dd9c8bd11d0c8a314f92ee1f715b685f2337da9db663a82958f8";
+      sha256 = "cac22d00b582739c4b6ca044034bba3597d42581ac4250c8e3c0f0e3503233c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ko/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ko/firefox-160.0.1.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "4630d9387f18200e6525b9ae037516461f98b93c0a6952479150e1bad35d0a85";
+      sha256 = "93edf98fb30a835768b924d836e6eb21f569612aed8f5976b138db479a44d5b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/lij/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/lij/firefox-160.0.1.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "d05fa824a8cea4c50fd798b027db5f97cf5e296471ba0e7eef2bcd6f391ee64a";
+      sha256 = "229fea270d118c68859dafc01830731d2209e42d6dfc440eede27d3b90afb469";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/lt/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/lt/firefox-160.0.1.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "cf2ec8612ad976d3214cdd7fbc5264c561bd98f2ac3e8d5c6641602ea9b2e260";
+      sha256 = "3107e8eb6f8616884436de7fd2406d2541cd8f061c7c050b299128c31494f98b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/lv/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/lv/firefox-160.0.1.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "691626cebb1f64b7a22d082d00f5aae8dc73030767e38ba6bf52bb0a5eeac3c7";
+      sha256 = "0f9f3ff083de9ebddfdd715d6742a80dcf6c46613c8c62a82fdf7a67016f2bcb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/mk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/mk/firefox-160.0.1.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "35e80a1096f032fbfc64d0fe68de1de0b56e125747928f6ec2e31c4a50ca0074";
+      sha256 = "955ddb808e9cfa7342f2697da2b40e0735d29b608729ce9acaad209ff52f1162";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/mr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/mr/firefox-160.0.1.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "db3bb3d992f611eaee8a59b92288552b0d69a19d641244f28fe42c03f37e39d6";
+      sha256 = "3c3b3f5492785a6c9747bdcc101f66cd417c5a02c9a11d2846030a5e0a2490a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ms/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ms/firefox-160.0.1.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "29649d44c60a4beb8b7ef09f9254ce8fbe750ecc54a69ec46d9d1bf52909b670";
+      sha256 = "864ec0e07425f9003f4011059597d785166b78939cba285e6137c8b2b08aa081";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/my/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/my/firefox-160.0.1.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "3672d371059ead965160342e3e6a58a26d775cb7576d5a7e8d7728f6b02878e2";
+      sha256 = "927b51b4d40aef1852a59f39d7c8622d015ffed2c3f693601831d35216123608";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/nb-NO/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/nb-NO/firefox-160.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "20f8b1deed06d2be059841a88dc32bfc328da2063c87cfa9568c162f0597c1bc";
+      sha256 = "4d868f27b6fcdf7651d142b4f479a9256ce5999222fb38feb8b1ce5ebd5f73d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ne-NP/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ne-NP/firefox-160.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "2c180f75b6b37df25c9abcea1874e70ac7b9a0ee8bbb45e84cb71a6ebb5539a7";
+      sha256 = "1e890d8ac90f5650faed992ebee1e2d71832b36ed173fea583426d6128780e5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/nl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/nl/firefox-160.0.1.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "ceb71c3a247da711ce0a91a3847aed0e3e041323280cd2d202e8ed8cfde57868";
+      sha256 = "a64deff92489296bc3567e17f17dcbb20cd4c2902a53854ce343c380295afd0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/nn-NO/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/nn-NO/firefox-160.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "6804a52bf39b24b003df7270ab5ef7dadb58acd494364ccee4e74ba9486f0780";
+      sha256 = "cabc9959e876a5a055df5f65c2270b0d33013c4952d18237095c531f9e99ac98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/oc/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/oc/firefox-160.0.1.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "28488b856aaced930214521feb4fd0f26098f6726b67b27df6d086499b4413c3";
+      sha256 = "dfb41b3ea5b4d5629e62cdd93be3825f81778791ea6128c0279eca1781086862";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pa-IN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pa-IN/firefox-160.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "b908c84ffb30303d7238c9abc100726c744070d07c906806812afefe3e143854";
+      sha256 = "238398f2fcaeef8a634b3cc73cdb5a20736f9f053646b337d65fa9c26c52f85c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pl/firefox-160.0.1.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "15313d3899b083c46081431d1c328525ee4600e9e2f2cc02c64bd72aee449b5b";
+      sha256 = "f77a7e5fc839ae6a05a6ae95156b9501f1a31665b512f4a86519b80dcee87c37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pt-BR/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pt-BR/firefox-160.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "f583c28e2e5125540197742749c29b8f1ddc96ac3e36b046272e63849c12f43e";
+      sha256 = "36de14965487abd27c7d712d379af3cdf86a8f267c0d2a7159a341dadf88557f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pt-PT/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/pt-PT/firefox-160.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "c8b6b02e0edc17b71bd50935c10f4105edfd0399177324ed7a0c9f3bfafffd1e";
+      sha256 = "707edc6b670ed63b25023e4c99f4f238c8657dba8d9fdc6228a08f0571f0dd12";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/rm/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/rm/firefox-160.0.1.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "2d89eb6d16cb33c84a7892843b3a9303dd18397a88737214a492816f93159d7a";
+      sha256 = "83cf55c49da11c70798b2bed9b7ed636713ccbcca63241b16762c789ccccf871";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ro/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ro/firefox-160.0.1.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "187cd1591dd4525e4f3ef9c0f9e586c59eaf377fb90f9f126ab8d8996e1aebd7";
+      sha256 = "d9e8c5c5081bdd2b46749a3edf1b18e380c7ae1f128df5a44628850c139c7911";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ru/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ru/firefox-160.0.1.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "98a112168659aed2f5315aa5bcb24349a5c55b26336349ac25fb92777949bbb6";
+      sha256 = "c2becf64c0d2a4916dbb9348e33e7c01f865d3dbbcd813268025383aadb0c3e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sat/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sat/firefox-160.0.1.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "5f6a82538a866201c43427b1bfbd521c6ac46c8fd5e0112d66fc7eb1e09f34fd";
+      sha256 = "aa77f3b68be7d19a4ddf9d07654e9fac556a063b063c5d8933177ef40182478c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sc/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sc/firefox-160.0.1.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "00c389427726123d9945698810cb6f004d1b2b09bca2ee03150e5e6c10963ed4";
+      sha256 = "46a96ebe2420f3e4ae6c26fea170fd60c0f6bd3aa4d9fd3d8e67b8d51bbd2e9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sco/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sco/firefox-160.0.1.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "3a4f3597cc924deae0ee204522b49c72f14b8c7262247c10a547eb6aaab95ff2";
+      sha256 = "03dabd40036a4ba114670d9b40c07dc7d1e1f0ced01b61d2f4f6ccb6dbbd5682";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/si/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/si/firefox-160.0.1.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "59c2e04a69518de8207b2ae7fc49b700ec79c52967037f3fb2b8f31c85f0c10b";
+      sha256 = "e0ee8b79627fd0bd3425e04d65907abcbf5365dfed98f0c24452c1fa8e89cdbd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sk/firefox-160.0.1.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "c688be96fe7a0dc6c38e9466b8078f624d9308939acd7859c7d726da42e3291c";
+      sha256 = "f57fd7916333477e6343f7c87ef70286745a1f0e2d55d3c6de369fb163ab6e64";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/skr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/skr/firefox-160.0.1.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "60b63c1ff53411e224522e0b7436d31d390e4d731d4934fc92dcfa1854188abe";
+      sha256 = "b0211466cbea31ecb09dcb70c5ebabb87db6ac6d6c3c5bdd0e7246ab0918db78";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sl/firefox-160.0.1.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "c1cc921b0cbbdde6ba1c812230e662018b2e422d312a77922ee7a1b95c989d28";
+      sha256 = "5904fcc3c296625c7ce98b6c81444c386cce0fd1368d0f4417ebf7825e139d58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/son/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/son/firefox-160.0.1.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "7e8ea1219665b33a3f0e2287041cde0ae3bca9764f93570292422711e8e4dafd";
+      sha256 = "61426faabece2f1c9d4419b43419075a9ec56482325896132abe74750f546a0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sq/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sq/firefox-160.0.1.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "bfa90197712c8c8dae3603383cad427d39d1970724b504aea14ba04df932ca43";
+      sha256 = "03120f95f432e7d793bb7a3c972c7b68ad3633c2c2e113a8ecde0aa9cba7d67a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sr/firefox-160.0.1.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "a504a01073b884ed8f7d50cb9a29f4b2090db7b80debe765b75b41127a5967c2";
+      sha256 = "216eb6710fa9d899151e511405c7a0045f4b6c48a793984d45b667f8d7aba489";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sv-SE/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/sv-SE/firefox-160.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "5fdc8e229a36014488408e8f7785050e77db4f4614b9eabcbd39137f4d0f3102";
+      sha256 = "05f97a9bc29eb52052bfbc206305ed8918bef36e56b3086a6ef4c00df2ed8708";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/szl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/szl/firefox-160.0.1.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "724392ca317a607864633e1c429192d513ea6d1c41ee5ddf4ea560e1247bd0f9";
+      sha256 = "e1c14b315bfd20ce8b24cb24f2e60e212e0bfb5a9083bb9dfd4db530a4f7f480";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ta/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ta/firefox-160.0.1.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "36468dba66f3cbf44b5d9ab7986561685fb10df431fba20e7d27552ca69749dd";
+      sha256 = "793a1e943181c10dd4ca007bd143fb555340eb37b86e54ac52f36c5f03d563ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/te/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/te/firefox-160.0.1.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "eaf3866ae076ea63c7b0b647c06f6055e2504079728692bee10f86a66d5bb0e4";
+      sha256 = "d52cba953adb3096db67c3186965502efd65c31fa36c89c23382edbb0484ed35";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/tg/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/tg/firefox-160.0.1.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "510a68259ff0e55d0e31b8ee25d108c7f760554a857a3ef1ea349d979ded7bba";
+      sha256 = "0aaaa91630221f5183497fb1ab3a9d59eecb702eaf1bea40b89349af603da664";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/th/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/th/firefox-160.0.1.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "46a5779145f1e43ad4b1280ec722bba97c25f63baaa23839ff45d5d49032759e";
+      sha256 = "f789d67951ccd45ff8b1ae71a8cbc451d370bf245433fc9b061546359f06ded1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/tl/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/tl/firefox-160.0.1.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "4f2e781215e49dedb26399b4b8fc1293861668127c317bd6f266db35b002a83d";
+      sha256 = "a8ed066b7a51df2eb90e1077ce64aab152e7312e07462daf9407f3f6d46cc192";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/tr/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/tr/firefox-160.0.1.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "f62234043be08418b06f8a9d99babedc2065f75d8f5cc3a05cd93a0bdc80e353";
+      sha256 = "e568cfdc2038d5945c190d2ad59af00186be018b932f9285a7ba7a4e2d8cabd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/trs/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/trs/firefox-160.0.1.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "76e42f1dd5bcf6fadb6f40f16b78997ffd81931003ddfc6f5d9e49727e3094d1";
+      sha256 = "84783d152371fc68e6d9cf196c3644713cffe9bc63d8a5188cff6730ce814b81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/uk/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/uk/firefox-160.0.1.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "30a7c65616cccafc554d47ba10fbf71f53be0cdf62eb630174d0b3bcc5504b04";
+      sha256 = "7cc61e6d3888f791f7314c095b485f8a94ed7c322ef229f50a257daec22704a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ur/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/ur/firefox-160.0.1.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "5dc921c7883fd05842048628cbdfa93362654445ec54c7106cb7c297884df320";
+      sha256 = "ecb7afde942ebcfc48524d6cbe7788ce4335930e886805ba683ac50ece93dc14";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/uz/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/uz/firefox-160.0.1.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "7f2143e5fd6f64ef43ee3b569f554f76deb05dcacbe3274ce03e1f8ba6fd266e";
+      sha256 = "17881a835d2803ba31c36bcb9945fd57e7f08e2a8c468868f8667736c22e110a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/vi/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/vi/firefox-160.0.1.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "f81a3492fd84651029f04ffaf39a9f8cebaa89119a82f9329473f3c6ecf2421f";
+      sha256 = "91d2dac2959b807b4feb800a06ff0cc753c6b9178a519b9783c67789c8c7bb4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/xh/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/xh/firefox-160.0.1.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "90b178adc8dbb2533741d3f40afd97dec050332e813ddeeed17629c181c93b7b";
+      sha256 = "a0d6408d5a7f5b6dbf6e9acab157cd4d4aa15bfc9b7e2700c7e0219d99bc84b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/zh-CN/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/zh-CN/firefox-160.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "16e9060fd163cc57350fe7809e4b799e6820ad5ff5e3f402800175401465e8c0";
+      sha256 = "03e0ea5d0e8b5f172850663b0d01e92766b533fb858cabeced7f9e5c7251f76f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/zh-TW/firefox-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/linux-aarch64/zh-TW/firefox-160.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "ec968119cb091ce3f6df666f1a478f48bd091884f16e2ac08b9f17acc17f582f";
+      sha256 = "113aec9800fe72104c1fd67b79504cc2bff8379e0586f9a371da7850b912b6a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ach/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ach/Firefox%20160.0.1.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "d0bfd24b516061a577bff0ca5ad01342b471fa6dd260bc8ba7b1cb9ff1432065";
+      sha256 = "86d97243c68d881bc80192821261973db6ae08076d4afaa25c459b42aa20646f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/af/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/af/Firefox%20160.0.1.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "eca823b32eb1665da3adda35ca2cfec172f39f421749f4513264fab1969fc163";
+      sha256 = "207d82b05455a56f425c9ff17ae4e07c9dc95d9754dff7844ddfcbf5c1605e77";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/an/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/an/Firefox%20160.0.1.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "ab736c2ab4c56d6ad639c9f57879e57940d3e9c4af31ff2eb4512cdc0e0f90b8";
+      sha256 = "49bd3775ab75f15d3a0584ae7acea2b6d6c7adea4b74e6e0732bd49222db0d56";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ar/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ar/Firefox%20160.0.1.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "d72534e7243fe45c4f32aef7c819d66c3022d02b4c07507d524c572f31393a33";
+      sha256 = "613c79cbdba3d3929b735fcdadacfc25d2681d0d383df81ce0d3b6f4cde6303d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ast/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ast/Firefox%20160.0.1.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "25d43d5165ee2e0ba55bfa43ddb1cf9e617e3954d1ae3afd9cfaa1e55cd24650";
+      sha256 = "2bd83e36b8f165e0ffe35b713039ef611898c50baa1397f9e88a6803e6646ce4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/az/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/az/Firefox%20160.0.1.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "a244cd9b43b672bf016a548e45f3cb862f199c96d45eaf768dd03c269954ed85";
+      sha256 = "6cec9db5755fa7f16768d597d221fcdfa509f7f3f530e2c3e84d9ca5cd4aa22e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/be/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/be/Firefox%20160.0.1.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "b9473b905c6b2c2f3b377e53a4c4570678682d2496b4c8c02a9d86928490fdb1";
+      sha256 = "55181e65ed1812aceaa94a752864119b14d762a2b152aff062fd282f8eceebb3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/bg/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/bg/Firefox%20160.0.1.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "b181880316035b1c9829eff6b163b6d917174c26d45ca1b6808d02a3f4c79d4b";
+      sha256 = "d96291c93ba4b948a112d2bdc0fe89e87136642e35ab3e359cd665754df7b8ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/bn/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/bn/Firefox%20160.0.1.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "67293cbcec383209d9661a0a26bfac1ec42272c43b43eee630857531cd3cfe97";
+      sha256 = "f121062a6659059464ae036386374c4377d177c8519c3c2265ac69adc32df6e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/br/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/br/Firefox%20160.0.1.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "be60920c0a3270ed0463dda6724e1ea2a96a9f8262f6302282dc8c08a4f671bd";
+      sha256 = "ca9cb4dbd5ca70e98b6f30f984cb55e9866941c234411f2a42c4860441dd9e57";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/bs/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/bs/Firefox%20160.0.1.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "6db60827cb9285666b4503de4abeff91945ee371bdaab0df17dd2b8ee15b09ea";
+      sha256 = "40c6af799c8e3a54d78eef565d13ce6ce442bb6c5d0d3649393ea79e9c4e924f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ca-valencia/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ca-valencia/Firefox%20160.0.1.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "4ca53af40d374ce45ee21fa9078d4757cab31b5424434099afb9f529950f49ff";
+      sha256 = "19e701afd8a8e9c6705a90678cdcf8df9654c00b7be7decb732f2926bd57a719";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ca/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ca/Firefox%20160.0.1.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "1627d5b3db601ec7b3372f0b6d37471a9b6d01a3e792625b31c2433cbaf3b8a2";
+      sha256 = "f87839865725f6c766500f0b0bc5f8c7b2f034e588a8960fc0aceb117557652e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/cak/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/cak/Firefox%20160.0.1.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "32db43a6ebe8b2c5190333e724bb9234043fbfaaa12aa0b713d9f5caeb72d6a7";
+      sha256 = "5725ceb3fb867ee11f5892c9b066b7803b76889dcadac43059abdbc14fabb0e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/cs/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/cs/Firefox%20160.0.1.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "8c802fff5f37d4d449ceccc064bd0bfb37d46ef0f26a9bd0381af9e92ceb84cc";
+      sha256 = "39bb76a1f0c995e356b286ef2ebf00ce966b977a46e062a0bd0ac736559f2739";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/cy/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/cy/Firefox%20160.0.1.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "3824353ba9c36c27615f4421787fdee0a9d7dafd6e6d9fe195c5b35c17a7b94f";
+      sha256 = "014af17e2fdc40b93304376ecbcc25077b938e22b5143badcab1bd03a1e1bce2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/da/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/da/Firefox%20160.0.1.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "848d2a49f2c85f6bb2759331f9971198398288cf6e9ff4536bd5eb1bbb1c070d";
+      sha256 = "f8bda2b549c413fe870be6e70866d2ba450645f7378d8f14adeddfcda34d3fe1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/de/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/de/Firefox%20160.0.1.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "6ef64c279c28f69d2cd2763c4d35856842100f09a3dceb8797a39f21705d47d7";
+      sha256 = "4118c7c8f12bad5eb4fd84334e36837d9948515c62e9064133d345177967e681";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/dsb/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/dsb/Firefox%20160.0.1.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "dbfb93fb509f1b6536460485e3a3039a0f5bcb90daf24254e8aefbb9c0cd6c95";
+      sha256 = "6b2564f3c6a9e81c1766b9a541aea1551fbb3344bcdf9fa779794d02fa1256cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/el/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/el/Firefox%20160.0.1.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "5552d20cc1d96c21165a98ba02fcdccdee797684ffb4dce5c6328c55de8dbd75";
+      sha256 = "8929310f58f9b7fdae9e8b7a004547dd2c7f8f8677c21d5d1afb112514f5cdb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/en-CA/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/en-CA/Firefox%20160.0.1.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "0ba86fbb7a6279d245e91254ceed93a7f3ffb62e5f9196f5e8ad43ba09bada5f";
+      sha256 = "aa7da12327b8ad534c292989b30cab08f199dde04068d775c2136742c9792773";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/en-GB/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/en-GB/Firefox%20160.0.1.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "08e2a87f6eb4c33163e4d8ccb0cf3c0336dae99747683760d154dc7d409d3813";
+      sha256 = "061429235e2a003791941a8eb8546f268539d24f216e39662bdf1aef72c85d35";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/en-US/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/en-US/Firefox%20160.0.1.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "b270ccc60eb899bd0277bd078d7bd8690f5c4fc3e44b4fa9ee78ed2a3e89f0ca";
+      sha256 = "db9a522291d82cbe9a2b2922822def4db0a79d4fa3e614979039d705b13b1c25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/eo/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/eo/Firefox%20160.0.1.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "c51e24fa4022154cc3daefa3abab9e40013341e722eaa635d650bc45d13dcbce";
+      sha256 = "8cfaa38bdb7a960245e94f8f3da90b6477abedaa8fa32fdc0a1239dc1ba135f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-AR/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-AR/Firefox%20160.0.1.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "fe99f374c83480c89b76835cec384ef3775cb4b5d89f99d487c7e048af300741";
+      sha256 = "9543921ee7e46ccf85f1db92eaccf579cd2162fbe5515bd1a4b5e2f870ecd218";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-CL/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-CL/Firefox%20160.0.1.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "4b9027a9a11900d6ea6e220b2e5feeb7ec9f36b7b3b3b6fd7fb0c0597614c149";
+      sha256 = "215780516ac2f8a0e36df6b8b1b704271a677d3d9e8bfe85f8f37c93d1ea81a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-ES/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-ES/Firefox%20160.0.1.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "e2b5d047464d9596bad1c6c007d61e4917685c347e3e712727a400a80d50eeb8";
+      sha256 = "494f5ba34039a7abc0a5e55edd2e7ed73f215fbe0d098207c129dc49873adc4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-MX/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/es-MX/Firefox%20160.0.1.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "6407b3fb0dbde6a1990cf4b02cf5700c9b17f3eff6bf41f38770fb7c1c5f9337";
+      sha256 = "14679bc72dc0bf155257bbdbf0afc2c69331577ed3b7694792f4d7c0bdeb7989";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/et/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/et/Firefox%20160.0.1.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "7d32379928bf135c8e6d182f2b379a2f8e415648f5ce57761ed6a3a9c9cedc4b";
+      sha256 = "8819b2abc0b3db10c332052da7a30dfb29e8b7a68c9a574a49f233336661ff0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/eu/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/eu/Firefox%20160.0.1.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "ab62e3005519a15e7963556008feb1cf0b198382b07e855a4e8d2626ca3dc811";
+      sha256 = "4042a6cceed2634f8718a0837bd40a15b3390c3c08aa610210100435326843fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fa/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fa/Firefox%20160.0.1.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "ebfde3f6013f150b887a9903d03ca69f2ca1f1f8e394120ee488bdd8006926fc";
+      sha256 = "8deddd52aea3f95c183a7406fbda5cc226be9aaefcfedb3b6e5f2156adb564b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ff/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ff/Firefox%20160.0.1.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "5ccc949064bf17b61b15a6a73f524d4156dee99f2eaaaa3d3c699407a7f87fe9";
+      sha256 = "2aad0e1bac321215d69a7276f14a91c37e9744a79390992ef4f302a7ad474055";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fi/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fi/Firefox%20160.0.1.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "3ee8f3d7408c60c6408f7cfbd1a0488a720b6be0286b6780d3aa5bf2e1cdffee";
+      sha256 = "2588ac3daf724262f029e37e513eb524da9348cb5dde4d72d6bbbd505e00c7cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fr/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fr/Firefox%20160.0.1.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "1e5df73366b31ebdd21f474513175b202c678d24dd3b407d62a6b3ccd467431c";
+      sha256 = "efeec7784fc37f91eebdf8c371fb0ca3b7fd79c14e6b9574efa2e6173c8ced93";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fur/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fur/Firefox%20160.0.1.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "ae06940888716b659559d3a707c95534f3fff0f50de843112edbb3643daab00c";
+      sha256 = "2f87908f326ca9c3e99c75886029ac705d338bf27a5afc8721ffb3ef96078c90";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fy-NL/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/fy-NL/Firefox%20160.0.1.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "e76541c1e862f10b0f3dbb52db6226011982edd9d5c8a02b3cfcdba3f6ab1b9b";
+      sha256 = "cca8ca2e9ce4f5f8c8de8e26209494401d0d0c0f6b134422319ad86a2f185fd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ga-IE/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ga-IE/Firefox%20160.0.1.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "7adffa16bb9d74fa08defbda83efa95b2e3a2e456af61fa2ff646a1df2dca93a";
+      sha256 = "855aa6e23e771d2a5d8afcd3678b8a9a31290a1e4da88b2b18ec8e156befd159";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gd/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gd/Firefox%20160.0.1.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "c91f7f6f8c9af22c7b84ba1c722166b989fbee3bb3ffb4e8c4837fe6356e0681";
+      sha256 = "87063fcecef6eb04c7de732b14bef64c138445b9537f2e03d85ffaf0f4926e11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gl/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gl/Firefox%20160.0.1.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "4f4a0c4ad3f1efa7ab3febc0bf500135b9140e4798682bbb1d5a576b5fa9d421";
+      sha256 = "88565903027c74725e530dc5aaeec8324db8564f4e09a2c2d7fb5bb539b66b21";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gn/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gn/Firefox%20160.0.1.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "19bce9758420188095a485335b722093ef0e92bcecd5a5bbdfad33396636c953";
+      sha256 = "599f70d265645352f8ff8bcef9afafdbfc9004007b86cd5255fc3863febe7573";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gu-IN/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/gu-IN/Firefox%20160.0.1.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "6c5d0b435769b642f65997e88d8dbc7a6e89c3c36b68084402e3939f7292f225";
+      sha256 = "0a0d203de83068dc1e4cef3fcd1537b7755a5bcd5a1680d83b00cd11dbb48b03";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/he/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/he/Firefox%20160.0.1.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "bfc801f0e80b2cd66b6414491846e61639f5fd74394f67a0709e414852b96a0a";
+      sha256 = "042b12bbde0abd2b2088b77c288b383026352b72c6c35422760949c87133ab15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hi-IN/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hi-IN/Firefox%20160.0.1.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "419fa7803a58d78e78f57023ab1bba7bcb76af10000dce1f54b7c432229f11bc";
+      sha256 = "9c042564a49a5a191ce74f2c209f01c20ee1763e7118c69c66f8086fa03109dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hr/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hr/Firefox%20160.0.1.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "0e557e74bd7dba960c88b645be0966ae83e1684ac569262465863378ceea2221";
+      sha256 = "91c6a9854bb137d3d6b763bbe5832a7f1d984016ab521618fe30cc6f75750dca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hsb/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hsb/Firefox%20160.0.1.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "de2f083aa763b6c27a27d847c89f768670b2e5889790a2a5be968e53d4da4c17";
+      sha256 = "72ba1cdfd71d147933531469d04af77e2442d199f3a95879eb276b61d924714d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hu/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hu/Firefox%20160.0.1.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "f7bd09a32e07ea28227ef5069ee4ede3f2e97377e540007b64a1636954cba3c8";
+      sha256 = "edeb216471bc1aa7381f7d2a24f262ff7accade1932a17a40aed58928ee5244e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hy-AM/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/hy-AM/Firefox%20160.0.1.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "1b24893dd966fc85bf2e9fea96c686674f72bc5dc60e8d2e0cbd75390c53e43d";
+      sha256 = "6df7cfd2f71c5c3e562b88e11116c22a9f3f71a7f0527e0f5cf9ca6eacc3a122";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ia/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ia/Firefox%20160.0.1.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "846e18c749cafc4b57c15d0b85f563c12ea0c6987086b0bbb90b8ad6cf6ff43d";
+      sha256 = "026d64fb9c516d270a481473b7a3c7a69a59fab52565262fa2a3634d36c24f96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/id/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/id/Firefox%20160.0.1.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "092fc6baf5764a7172bffe5ec938f7f59cd7553bb2a29a3419ed998603654ca8";
+      sha256 = "b788c9c8744f308acef1f3f022ea0c565e35be5ed6e9e3270bb7354827623408";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/is/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/is/Firefox%20160.0.1.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "2cf2cb005b46e26eca831d84b85cefd58aa4575b08d521f0505f72c41567df60";
+      sha256 = "8cc9a1e50e6a6601599ec707a98c004d7843c698346df540a75e2cccd9529b5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/it/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/it/Firefox%20160.0.1.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "effd36a97bfe3def06e9f1ce1eba5239c2a646e6e63e141c5bc97feef124e739";
+      sha256 = "18e89951fc77049896e83c31186d48da31cd8e9fbc6b0e51a4f469bb00467db3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ja-JP-mac/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ja-JP-mac/Firefox%20160.0.1.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "d001bf55839131f238f4cf2307ba7bb9e084658087de90db21af6d76ebbb8d6e";
+      sha256 = "8d1da50294583a654f6b44af70936b6f058c862040956f76cd93588531bb61da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ka/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ka/Firefox%20160.0.1.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "bd2f95bbbd9b0f0847c8dd0ea1b7c21881a348a8cc037f122832217280e853c1";
+      sha256 = "3d83e630352a29db17308cd3713ea8b324bbd21c9eb6d6242e571657cf6ca747";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/kab/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/kab/Firefox%20160.0.1.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "17345d18fcfe82c1248414be9777034c7603ce593bc752187df4c136621251b9";
+      sha256 = "aa7918de610a22c5a2b959df3b77080967b3a3f73d7bf0ff7801cedb11c6f39f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/kk/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/kk/Firefox%20160.0.1.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "75567c1da6e26c9c6e6720ca80cf99acac1a484561cfa0d268daae6e2676204b";
+      sha256 = "d289cbfd973ccb526103854a0cf311a65cf878ae2d4071a3e8b10d06a33544a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/km/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/km/Firefox%20160.0.1.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "4b843b87a02197e6fdf60cd4ea4483de0275acf1799d227572735762cb7072e3";
+      sha256 = "a4a64ce91ee2c1d2913e28bf34fd1d6a9edb39655dbc5023fff23b7f6366d9e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/kn/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/kn/Firefox%20160.0.1.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "efc828f7d79bb95445fa3873474796e7a02affe9f72724176e34111ed95ed687";
+      sha256 = "40678fc6986215544feddd98faf08c665e13d184d7763e2dddd8fd521b22ae74";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ko/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ko/Firefox%20160.0.1.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "dade4eeb7cbfa1bb1fbf19ccdc61247e4a6b83e8cb1bff386b67c2a9bc4d4630";
+      sha256 = "04c1f194e5c0eb4fe435285ce7a5afba1c3f126c7c0145859b74b6bda9220c59";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/lij/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/lij/Firefox%20160.0.1.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "2c03cce90a3ee7a22c6f3b347710b3cb7dd110a4b7b0b88cac73173ea040e612";
+      sha256 = "a7e1afefc9ff95529ef9497d14051d447ba69d454858ff9af17adbdb95db3afd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/lt/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/lt/Firefox%20160.0.1.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "8daf4c00535a7803998a1b63bcf79e1e13dde3024f2f5ad2106013f267f6c00b";
+      sha256 = "2f6e3aa2757255d83f03617194e9e6f12879ea0b5fbe16f6a513e0066a0c1dd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/lv/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/lv/Firefox%20160.0.1.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "5538b212a4ea965fc716f0ad9b612f56019b1e2b3c7ad91a9f0f2ac31e9915a3";
+      sha256 = "092d649b510786ac22765bbaa67df53e4378063930ddbfd71c517a6d8dd1c10b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/mk/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/mk/Firefox%20160.0.1.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "a14b446633c7dd5f51e6fb05cfd28ac0182b4d9948340ba6bbf228ab73c47901";
+      sha256 = "6b8cc0415ac37584cc508f49c478f458a85c86f66c372d2609e41761f7a9d2fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/mr/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/mr/Firefox%20160.0.1.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "a8d8449dde292bd0e2cad0801e98536f2216b7bddb1f6fde03df3c30100535fd";
+      sha256 = "9be6efc95a5e7b25950cb4abea431bb45bae91e45ffbd627b9134baf8b19b36f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ms/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ms/Firefox%20160.0.1.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "7c1cd2d7a8fe194e4f5db2b5362ce6d070f278515e7ef19880c134dd076f99e0";
+      sha256 = "c1e2fde190255956a48a3a5698ba63ae0ebb730112d498eb47657ec91fb42751";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/my/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/my/Firefox%20160.0.1.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "87813c8e4b657f0c0c0697e7a77f9f3ebbcdbec944599204f5b1952f3fa054ee";
+      sha256 = "141d32dd4138cf03601bef9ce2bca058c7f1893e1ebfc72488cdd0f03ed7d9c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/nb-NO/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/nb-NO/Firefox%20160.0.1.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "843be8aa05f9fbf9afe82cd7874a7a90b8d1b154d919050d8fa4be1f6ec2f868";
+      sha256 = "c7b43a347e69bbffe28f77edea38f209a9b2e48508a9cc51e578804316d638b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ne-NP/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ne-NP/Firefox%20160.0.1.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "f675e3001bd1e6343720ca7b6f107769f735d50ef817bf8c155dcfb70210f5cc";
+      sha256 = "0bf056bc5723e4fff3b3bd99a664964e16a3ce5ddacf9cdb9d8e24c094138944";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/nl/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/nl/Firefox%20160.0.1.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "1b94e42d2389590ceeb77c9b6f9585b9be407f5ec6cf2fdaf9a27f981db2eef1";
+      sha256 = "31041845bf5b25367bb7a7f74b40965856a033d4063ed693297721d1b75eb8ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/nn-NO/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/nn-NO/Firefox%20160.0.1.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "bbee92f002c4f04af7e3e6e677b03cbff30297f6bc8c4b29ea4b8cbbca20c66e";
+      sha256 = "a5dd7f94a923f76566cf98ca6e31c5bcff22a394853ef93b17e0eaaa3dee2a5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/oc/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/oc/Firefox%20160.0.1.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "2f8c29b87825339990fd20c8f4922cdb2507f29c5b20e120575cd61c103faaa6";
+      sha256 = "687cc8d86ca12713c8fbf38715dd6cb66482fc8cf26ab6ac24a22763d961f111";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pa-IN/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pa-IN/Firefox%20160.0.1.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "3731476d48900fc4bff6b91405230694edf3ac14b41e99c06017e05c85c08af3";
+      sha256 = "06d107a88cad89e2018105099ee539a4a4617d3ccc4414de63b704698afd9642";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pl/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pl/Firefox%20160.0.1.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "f36019f8398a084dee807e2b5749b2d1a2b8796da8c236c249ec50083d8df43b";
+      sha256 = "89ff37bb2184b08369eeb0af1da4c9cf7cde0a14f8d306f81772aec32d887cee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pt-BR/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pt-BR/Firefox%20160.0.1.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "728054a2faa1e30ef5f2276dae5bf67aabf408a89b32e1a21662e30be8d650ee";
+      sha256 = "9e591d23c5e99569d89380c4707531e01c18fd539a3e521baa94c96f11e1d108";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pt-PT/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/pt-PT/Firefox%20160.0.1.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "577ad676ed7aac76e14e4781e6786172228c134db2c7044d2e8391f8df2677f5";
+      sha256 = "60c4d8771c6b6985f5c3c3772e6f081b0966108b7a47b6c60a5945b90ab5322b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/rm/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/rm/Firefox%20160.0.1.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "8c0e9314a77b75f9eaa8baff2f7909325d1a9340dd63515471c0b578a986c925";
+      sha256 = "b9b9914a288f36951df26c806ec62becdaf7a42e3091fe03093fd92f20290bf7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ro/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ro/Firefox%20160.0.1.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "bc1f6404436eee79a6e8b11cfc1b4ad0634c669d9f87f15b9a3f433cc44fa54a";
+      sha256 = "24007f5b016522159e10cb962291c37fdc9ee586a64c48905b9f2b0f0fe88fa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ru/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ru/Firefox%20160.0.1.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "847afaeb50da7d07bf323ed5b16dd598ff8399a180041b3fc8b2cccb6b621045";
+      sha256 = "cadac498687fd78a21d92767dccaba9a486b25c77c67510b52e87f926b6ebe87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sat/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sat/Firefox%20160.0.1.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "8096787432e77680e512774353e99ef168c1ffc60c8efacb0a0ea76250291179";
+      sha256 = "58ed14e0933fd6e2fe0ccb976d6553d3c11c9c105e6ba7fd8f986532e0ddb042";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sc/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sc/Firefox%20160.0.1.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "a9b677edc3724cc1e344178d603cfefcdc68f6964074db8a0177ea74fd877157";
+      sha256 = "d1a919b40eb05b0e5a097207d678e15583325dd8656d288b315b1207a9175d97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sco/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sco/Firefox%20160.0.1.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "21720de60646a354013ed7f5870280c9666ac6221a46bc7e9ebc7e56d0aec191";
+      sha256 = "68f331ddebc30db0db479d69bb4a3bb180c4ad3c026a4d75111dd521f9810731";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/si/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/si/Firefox%20160.0.1.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "7098c36f0c1afe05383cc646d729e6329c4e2c7f01ca296e4f3410516cfe2780";
+      sha256 = "cb67e2fa40c23ea764d3524add656739cd1ff0af66a1f5ea476ed6b96dd061c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sk/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sk/Firefox%20160.0.1.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "140ebfc72323fc1ac39376a12886cc1c36386dae9f0d938ddb10057b30c5997a";
+      sha256 = "d97403c646e247e0b898ec6ddc3b154fb659947e32a66619c8023961bb66bbbc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/skr/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/skr/Firefox%20160.0.1.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "9d04fe77d11a36d6314635152b277d57267242912a648c34f4417d0195203b7b";
+      sha256 = "011896ced3a44ed8120090222f328ca80ee4605d7150606dcfbc7bde95d59e3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sl/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sl/Firefox%20160.0.1.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "a48a3cfbb46fc109d4f0961d714c48d8ae3dc0d9e0ffb3d6f953f46ba8fdb0f8";
+      sha256 = "62d4a8996a2bb9b8c40cb850ab6b5ef1a98d103ee49ac539f406fb534a58dca0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/son/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/son/Firefox%20160.0.1.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "56110c4cc25701d49bbed891f7d40033985d879b5b6e7003940e18c5d23b4cd1";
+      sha256 = "b8104a018cbab738b54ab4042e6e3cafada3ab29ada32c62b81e1c1d7ec673f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sq/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sq/Firefox%20160.0.1.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "effc2b74e53ba58dd2f59e49c2585e0c02477f64ec1e3bdfd83f9c6422146a4e";
+      sha256 = "cc1d1f059131bef8bf611b00f15f5fcb507c1d224a0e5e1deb696eeaa8e1f2ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sr/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sr/Firefox%20160.0.1.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "5925dabfbabd502d83bd1db066e7ae6095229073312a0d75c0fb117ff52652cb";
+      sha256 = "0a7bdf4bb9504ab51b86eeaff9282f77eac764c2c5a8da395dd5f0429e8dfac0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sv-SE/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/sv-SE/Firefox%20160.0.1.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "f3f2960a45b015c374344fda3f67b172f27c687705434ff198b1c6ee8eefb5f0";
+      sha256 = "9554bc3ae90eb11a4f914153fafc7001da21cf25c5913acadd6535be52bed1f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/szl/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/szl/Firefox%20160.0.1.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "78a9ba3810f68c3ae2f889799732419eef146b5ceb96c1b31b51d194ad08eb7f";
+      sha256 = "9a3c45a1dd8708037c6bbf0221b5288206d375764489f162dd079ee70f235d68";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ta/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ta/Firefox%20160.0.1.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "d7a22ee89a562e52ca80ca9d3e35a4a79f22a70a47f6b82542c41d6ac31aef76";
+      sha256 = "a85783a5e2bc8bac5e5ec90e0c22bd9b0e6af1d8fbff75cf4801e14c997f820c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/te/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/te/Firefox%20160.0.1.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "43989cfbb86b15cd28e72e3f438776a87967c8d88614e92f5a4798b4f720a374";
+      sha256 = "46911cb62075f8f381d378cf3d4802a694b3aadf7024d457212ab9a4732d4046";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/tg/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/tg/Firefox%20160.0.1.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "192f4a921a799715e3ddce6d780eab89039b4a639d59f9d9d2f9ed62589f7c0b";
+      sha256 = "483885e0dae3bfbefd900da6f97fdc0028229b1d8b31bae7701ca5ba3c251995";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/th/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/th/Firefox%20160.0.1.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "bc30ca4813dfe2082a9ff73ebfe7794824a39a908fbcd30f7f85f71cd3048bc2";
+      sha256 = "db0f380ac3bedf619468c987299e02437cee5ed7663d7643aa84821650866ebb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/tl/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/tl/Firefox%20160.0.1.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "ca2b9cf1fb1dc6f97a1a8fd09f124307997b06ab9ebdc23a340202fd73bc35c0";
+      sha256 = "f18c8bb4c4ca82e11aa9f894bafeb0ef0e668976c2447aadf9605917ee7586f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/tr/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/tr/Firefox%20160.0.1.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "ac28f890c7aa2f8d66ab30e54d9683bc500645eec94162c687728e9b054adc80";
+      sha256 = "48198af6edaa38c67f5cd97637917aeba48f080a3f3c77ae42e7aa7ac0fc5abc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/trs/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/trs/Firefox%20160.0.1.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "ece1bb0f2a48c28838a9d0f515760407d32c082f3f29630c92fc49039b51fa77";
+      sha256 = "d2cac190b6bfbdf7172ec4eee517b944c3343e127f9cbc32d4900cf0ddf99327";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/uk/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/uk/Firefox%20160.0.1.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "c28bfa39daee6bfebe833e46c769a097b1714c7b2d7a0e502eec94378add2866";
+      sha256 = "5d4c4360900ef6f4acc667c529f4308afbd57135fbf501f707790af263d93ffb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ur/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/ur/Firefox%20160.0.1.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "029daa2b3d9e42776fd976a6c98c80d77e5be10e9413150a263861071741ba5b";
+      sha256 = "6a62d3168bb69b9da86137500de9faf4a7440546150cdc23b9030a4249330779";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/uz/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/uz/Firefox%20160.0.1.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "81220186e94844a393c9ca97b21869f37b33084d071bc797261292c66bb2550d";
+      sha256 = "ccf83a8ae894f8bc7aff379c84ba29c00177cf00c50571a7fc73d1b081b9b37b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/vi/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/vi/Firefox%20160.0.1.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "9728788e54a4b7f675347cfc0a75cbc3dee450e4a40985e6cad2fc08c3f81521";
+      sha256 = "1855821dd90d3ff92b013b9254c32a350ce35667118299f5b953b27bb60ad908";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/xh/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/xh/Firefox%20160.0.1.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "d70acd004529fb6fa124cc3ae5201bd9643a4c95885c53f0d5637f674c67494c";
+      sha256 = "e77a64cabc0fd0538328e924911cad83da952954b54fe534912130e276b94d05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/zh-CN/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/zh-CN/Firefox%20160.0.1.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "067dd62cf7dd356776aa405a341f7e4fc3d5cab68f7fe4222c9cbb9d87b827bc";
+      sha256 = "b11def29e27c792bcdaed85b43dce55384c0f67045c5674b76619bf6d139e9f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/zh-TW/Firefox%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0.1/mac/zh-TW/Firefox%20160.0.1.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "06b07c397b76397c9c877f6c00b19a4f45ee8429abd86c05d511fb11376fede9";
+      sha256 = "acdee899ce1723431c8e5020491dd602c10b0abd305f7ed2ddc1cd7547fea8b6";
     }
   ];
 }
