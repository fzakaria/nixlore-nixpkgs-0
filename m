From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] firefox-bin-unwrapped: 159.0.1 -> 160.0
Date: Tue, 10 Nov 2026 12:38:40 +0000
Message-ID: <586074.patch.aadd2b9e648b@nixpkgs.nixlore.dev>
In-Reply-To: <586074@nixpkgs.nixlore.dev>
References: <586074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586074/commits/aadd2b9e648b3a0e28b7e0dddcd63599cc7fac19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/160.0/releasenotes/

(cherry picked from commit b074c2a29cf8176ea87c8f178c674c482c144a95)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 732146c4677f..d308ad461016 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "159.0.1";
+  version = "160.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ach/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ach/firefox-160.0.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "9cda98f137dcbca22b19aea511a5c965eeca4c7190604b38b8fd459eda34e364";
+      sha256 = "a053e78969a6d009e5cbe369dbb9e046bd4657341196ee056f3eb47d167a879f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/af/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/af/firefox-160.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "4ebde664a4046c99a9c68ebac821519ece9ef4c1ed8c5e6d2a58e0eae020fda6";
+      sha256 = "4400897d1aed775d675246b04552fcd3cb7f162f079147018a690169e283f337";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/an/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/an/firefox-160.0.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "d70efdbede57e697d276c86bab546fd78d847b884b116b83a0bf912850dcc04e";
+      sha256 = "5d43108bfbb24ffdade16e336848e57b55586c0a81b7ee2b55b17b3590a07dfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ar/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ar/firefox-160.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "2c7d40cb526202d96e96c67bdfce489632b78f786f6f72c396288c2fcee6fe8f";
+      sha256 = "972478344a0ce0926df6e88a31f7b626e5854f401f71f47d4f687123717d9145";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ast/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ast/firefox-160.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "56845b3a57e1e46eac1588df0cb3a3bec002c6b693295b5644d251fbb0f51302";
+      sha256 = "c685f3f96ca6e1ee6417774c25a8ed2d42496fc4a57f4a8f47385a04d00df32e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/az/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/az/firefox-160.0.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "0e4227eacca08c738f31d88b17d932dd726f7f68218d60b8492690c3afc8a379";
+      sha256 = "532e05933aa4665bf2dacf3224a8b06cab576900aa889f9ac7588cc3cb1326dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/be/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/be/firefox-160.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "0b1c928065dc1a731f9fa71f9570d2e2759308113ffa20ef9249ba5a913946a6";
+      sha256 = "34f990a9bc834dfaa1d45f9f6cb246c8a1927d77a67c9d1b86b0aec60388f08f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/bg/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/bg/firefox-160.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "4bbf035ce38948abfc63cbea6a119b1b4a8949354da2ef2f9a20c10879a479a1";
+      sha256 = "298af5de6322ce9347a84d1adaf54ce8cccabac552bf2500b426632635ff8099";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/bn/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/bn/firefox-160.0.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "8612c08465219fb075298c4ae7eb2df917b35f2923a24d2f92128496a218e3f3";
+      sha256 = "2844adf60dad281790f6be1c5526673412e3d72171792a983c78b212754801ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/br/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/br/firefox-160.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "7921bc5ff9864fc3e7679585c634b7a64e0e18be3eb291de49b354c6509d7c87";
+      sha256 = "9589bea5d632d27108f450a192241827ddab5bb408a530e4586720b96eee058b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/bs/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/bs/firefox-160.0.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "a1729915d4deb7faa6bfaf5d3ab5cf936e269e6b5933dbebfa5ae5f39740f359";
+      sha256 = "b575b2b4ffe54ff2feb9e29eae57db9daeae9a0e5820ddc348b3a976ef9ed568";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ca-valencia/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ca-valencia/firefox-160.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "d7bdd3c5fd8588c4d2f429af987217f699e8d333aca09c2fce20a5aa3723fe7f";
+      sha256 = "964f83aab0ad8074f1cb701a5ca26a6bf050e858abf2eea9a52061d2126d631a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ca/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ca/firefox-160.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "588f49faf73b7613a51755de7e9698fc45c0f4e7db3b450aac97b09bc29f2712";
+      sha256 = "ee5220c5545592ee1c10b666db061485ef70c1e9ccbdbf660493e7688b30e432";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/cak/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/cak/firefox-160.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "cc4ed8bd91266289d6313ab4a666d85a36d6c3d9b6b0b9ff8b87eacac3916e3e";
+      sha256 = "48cbf14800c4c5df32650c213e356ed17a5da903af2765f6a3b35c63b28fdc3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/cs/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/cs/firefox-160.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "94d09e1352062714efc62906c6032211aa7e5a1cf81a2e557b8606586c5536fb";
+      sha256 = "c48927f0b72d7d44099e23dbae00ba31a73966f8b8c6dbe3a4d0dee57d158b9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/cy/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/cy/firefox-160.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "1b436f0e234f3998bd7eefa09abe70517ebee668c313e17dae2e2db56fd03c4e";
+      sha256 = "ca482aa2fa86c3a5989a9dfc33ac8b3106deccc48f20927c876494391bdf449d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/da/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/da/firefox-160.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "70136c9829e7f864c6084e330b6866c8c0ab22311360792935d66c8aa8b2e21e";
+      sha256 = "8107fe68346bd719877a241d64d4956adb198f21f1434e553aef18629d088094";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/de/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/de/firefox-160.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "9b8582e946f24792df7416119fee7da6bb8a535fdda4eb529478efd3209919e9";
+      sha256 = "5a5610c122516d2259642815182d1a8d3063f4126f21119b886fbf0f9599714e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/dsb/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/dsb/firefox-160.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "aedcca9f1149301c4a450e53bb930ccf942a95709857309b744e04ff1e0a206b";
+      sha256 = "3ab019e3eb26df3847e926a5a51f8b4beb59a54e39350515d4fcff1273c37811";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/el/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/el/firefox-160.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "2b989d255ac89dc158107eb0c53fa64957c06ad07001ba15c8e08006b87f8f37";
+      sha256 = "cb8afca1ca12adde595ee38c5a15509d4a812fb694265c45a89eff407f634887";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/en-CA/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/en-CA/firefox-160.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "75b58867535570e7de6825a4caaf32fea2f203a4f057ee828ab2fe4b88e49a93";
+      sha256 = "d94cbc66a8a8d2cfa0e57e58e9af1447d33a3965143d30e05491109cb8754c7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/en-GB/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/en-GB/firefox-160.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "746e63f57971c17702686ed8a0a0bd0cf0140051449449a0e63d03c5ab62b3ec";
+      sha256 = "3eee365478b2735f453e91c5576627251ac9456e9b4ea00bb77bc04cfeafee43";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/en-US/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/en-US/firefox-160.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "469ce17120018e1c95411d254cf3c5f8db2dd1768a7acde5a2a089b00072ac65";
+      sha256 = "fde774e9757c8878534c05ec210db592bf6a1b244c57941ffb2e364c04f35fcd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/eo/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/eo/firefox-160.0.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "10b48233066dffc8221f2fd9366d11c6fe2d54672da6d8249717140754d49d6a";
+      sha256 = "8aa40b15505e21455a1d76ec535ad06b6335d3e01f3c7180e03a84ac067198ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/es-AR/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-AR/firefox-160.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "10a717152a97930bb18f55e7dc97f8c9a2ab882ed00aad6f0962d580d105365e";
+      sha256 = "270d56d980f7d92d645e3039eed0d6a248f0b2a158fdf43ca6f54de8a2fbe8e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/es-CL/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-CL/firefox-160.0.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "58dfdf359d051cbf682ae91e5b9f821343c6e6ea95fc8402dae997e8aed66dfa";
+      sha256 = "ad60060a8423b76d62dd487a026a22f0f4f7bbb349d47beaad564cdd86249dc4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/es-ES/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-ES/firefox-160.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "b582930063c95c2248341a9d949c4687ac94552f727029d67209e96203ade759";
+      sha256 = "4e154181cddba54ac6cb1b67c7a369170c53bbf9d58db68233c43d12bd4fd8a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/es-MX/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/es-MX/firefox-160.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "c8616641b706794a06e099a35c155b75568bf8333478ffa3ad7d6278af764295";
+      sha256 = "4b6a60329c5f1a4fffb93b0b9f7d0417e9c4861e84c2df1b539b7bd797cfcbce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/et/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/et/firefox-160.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "bb7326e672a8118b0472df2194f8fe06b0d807c72a985fbfd1afdf58ecf2a923";
+      sha256 = "1668dbb423ec81148df6b2b10816362d66dbaf07da915c371e9114b2c8dd336f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/eu/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/eu/firefox-160.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "c052da10044757c1721cd185fd0e198f146d8c5442b03b3d672030b01d66ee6a";
+      sha256 = "67d3f7c05944a2321de8141a149f55ac13413c0f3c17e981a94b7acd75fe138f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/fa/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fa/firefox-160.0.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "f6967077fbfb4a0074f36d16708425e870a8e9f91b7c9bf3f98d59ecf8724e75";
+      sha256 = "74a99836f1404a9f08eaf76df55d63c96a0668dd35753d51e4fb60d970fa64ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ff/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ff/firefox-160.0.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "2d15ccf9ffa6bc4b78fb679f98e0f466bb8fda56d82c779da9f679cc9d452621";
+      sha256 = "5a17f0c47c9f320ac4c9a9f2e19f87e8ceb7767231ce03993d7411c9aa71f24a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/fi/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fi/firefox-160.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "ef493509956b34d87212e3774e2f4cca8938413f89ab5b6a63fd875adc26f9e4";
+      sha256 = "c6412e0cd06c23de4000d1bdfa682c0b635216f1644e5f67ef09a45575dcb9de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/fr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fr/firefox-160.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "2e201e72c6aa67728a46a97b4f46e43c04cdbaef6a657f683721ff57486aab6b";
+      sha256 = "760634cecbe2fffa2867a7ef749efbebbf749f606c1ad9818acbd65d0b6ca9d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/fur/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fur/firefox-160.0.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "c84fb85bf776f43147197c21aad98ba2d2893b437694c42b6e8ea3d9e2ae1c4e";
+      sha256 = "51e47ad87ab874b47ecd4e2bd107f95cab8c9675745fe0ba6ba330404c7c3ee0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/fy-NL/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/fy-NL/firefox-160.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "84959e0a8ec5378d5ca8dc40d2f52705c5636b27356cad119448389a39adc90e";
+      sha256 = "42e3beeff97547ce98f52b228e43ecbb1e4e6753ca23ceb1dd929eb1a24d4065";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ga-IE/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ga-IE/firefox-160.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "415d89dbfa4637caa9b77ab728d9d4c46eee7a10c6307d32e93f8b8bc2e91388";
+      sha256 = "15e765895c67a1fd41e28ebea8ea8aaf07a30289539c54901838b0780186c40e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/gd/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gd/firefox-160.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "74c1691ffeb15fe0cfb64f2c8593767dd80bf03396a3af70bf7ab9ee871789d8";
+      sha256 = "b1d855c5525c99f92bec34713356f70fc59d75bd03a09f106165e5e030ac275c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/gl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gl/firefox-160.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "f88bbf0ec735338edb436fded19b760ee2a4abc6be07fd4adf13aceeabf39dde";
+      sha256 = "47f9d05b3870896ae56f736f5b7836fca2b5c0c90a922584afbf38db5ee13f80";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/gn/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gn/firefox-160.0.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "042033c150e902eb1e94efa108d2829d0b7f30b72f2acb73b622d0fcb81f3564";
+      sha256 = "b521c370cb3933081dfbb971c666d152a9ccb55bc7b6d72f8c3251349850e834";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/gu-IN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/gu-IN/firefox-160.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "3dfebe8fc352e6af0cbfddf1a9c945a21e17ee531de8bd1c6a7b4def019d6446";
+      sha256 = "fae0b23622a784e628eeca09331cf92324cfa6e531810d1fb0ec181747b64d6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/he/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/he/firefox-160.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "a0dc462a358d975f9c3dc594adbab23f601a736d0bb85970a3b9c60b0a7f394d";
+      sha256 = "dfa3a6c3af522e5242655f8e931af43b3f9ba9a432b41b492b22420465cb4c2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/hi-IN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hi-IN/firefox-160.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "766a78505315d69229ac1a0c1fe668047803da93dd3790f082136c5dfe44b175";
+      sha256 = "3317ee8b26fe9d306a0aaaa757f7053a5717b28d7bdfec9717c5b22d753b539a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/hr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hr/firefox-160.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "a63f757f3c4f1db142571e998a1405bc922591f6f825a5e6c922eaf6e83c0337";
+      sha256 = "ab8d111435782091ba37664d21ec910ce85233333900a2654a2e966e5247b2ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/hsb/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hsb/firefox-160.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "708d8a2e57bf92b80c006dbc2231e65eabf762126384b6b279d1a2a363b712eb";
+      sha256 = "65cecce8081ec78902d713eda5004fd36d0435140e795097be8b9930ae0cde52";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/hu/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hu/firefox-160.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "1e973c019f712bcd95f22b1519f4a0f6c1abbe0ea4cb4975eca7367205e85a0b";
+      sha256 = "559d182f6f57473076ccf0b83f44fae91580a23a5d835fdd8fa779ce624785d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/hy-AM/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/hy-AM/firefox-160.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "ea54abceaf2f87074e9bb33b1aed9acfeb8e96cfc580e59aebda393282f01b29";
+      sha256 = "919b209959386378dbeba7fb42bb785fa0ba0e5314e41ce0e75e0734da46b795";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ia/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ia/firefox-160.0.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "c32bb080e9c14bb69c7e7716ae0d6f2857d32ba998ef99686d87d1cc894d89a8";
+      sha256 = "db812369a5c68bcfd8c29c05030b90aa3f4fcbc634438091df264757e6838c3f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/id/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/id/firefox-160.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "8809a9602a0c21b3cb9b2fa9eabde289d9db22ef4f53ee51cf3d3228a74f9d3a";
+      sha256 = "6bee843705d96f3bae50b67546308a4ada89cc6e3211ad75fd7c0f5a9e64d713";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/is/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/is/firefox-160.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "a6fbdac2260e5bbf6cba58f767bf4c12970c9b5174f38baf9ab19005f1552f60";
+      sha256 = "dac0606e5c0c77c36fdd5f20fdf3eae3a727c74026bbbfef1f69b44b12188243";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/it/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/it/firefox-160.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "3a63a34f9cbd30137d6c9d096e019597fa4c5aa515beb2caa9fd2185ac0aaea8";
+      sha256 = "7bdbbe3ee0cea12040921110986bc8ed4eae39dfed58bc1bc41638d9f9abab91";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ja/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ja/firefox-160.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "6626ea9dc8e8e838bc3434768eb62272e24b9bcf18c71abb53bd6bd315a3c5f7";
+      sha256 = "8da46645b6203d6075fd42fa507018bb77bfeaf3ccd019cded9037d1c6f0b08c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ka/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ka/firefox-160.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "7b5219029352fbf0407f9d5cbc675c7c9152a4c237517af5e53f617893625904";
+      sha256 = "40cfec2e1ac166d7b72a9fdfdbdbf5d7d006c2c64951aa0513d92bededec8e0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/kab/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/kab/firefox-160.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "528f1d8d8c2498d469643cb659707747eff1a77dce9e8fe6176d2043a6505e12";
+      sha256 = "6644db1ed9a1cb315119af856d7d5beadd0684b2546c7ec8bcde0f4a555d8be9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/kk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/kk/firefox-160.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "370b4c7fcaab7adc2ac22ff68436e90dcef3162bd7359c51635c99add1301df4";
+      sha256 = "04a65508408375d67b62652256fe1742880698abd4bc65bf0dbb74989f50ec91";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/km/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/km/firefox-160.0.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "0a3d711588161755d47f7c23531d7bbd273b0954ae76adfc947aac7afa59d875";
+      sha256 = "6c1d01091b1badcff545465f0ab1aa8df7d304f2a4f9d799ab27b13fc0c6ff05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/kn/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/kn/firefox-160.0.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "5efd0a034ab6d814e9c1d9cb83b3b7e0ab2d6cf66d630a39ef3f82efa8c72dcf";
+      sha256 = "b5282016febbc08039e821924ef1fc840b998960250fb00dfba315f8d4362816";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ko/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ko/firefox-160.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "99620dcc12abbd129c75c424faa6092f9269112d55505a1b99d20fd4f76f94c7";
+      sha256 = "6ce2e4b241c23b64c6fc1efd9026a880ca341388e18f62407b12a7512dad28e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/lij/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/lij/firefox-160.0.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "9f1f4bcf0d65ade7d5ae4804989d6d2bb188ab427eb90b16f5061cb88c5671bd";
+      sha256 = "691856dce6820e6b1df4a946236d81aa2076d3eecf24dd71f078f40c6fa2d02b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/lt/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/lt/firefox-160.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "71c24ae372005a4f29c33ac26540264c5b38196ef14a288852285e68ed45eb6f";
+      sha256 = "1f72ef6b6a1484b7f60830cdee3ad53d26392440937ba1132a80509cddf23d5c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/lv/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/lv/firefox-160.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "fb6b24e82f31870c876b406fc7fb678f5e2a7d46bf86010b8feedd3c605bf56c";
+      sha256 = "156e2d48d0acb25e6a9d7026d95a70198ecf41927a2ff45b1a6d73b0a8ad6c5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/mk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/mk/firefox-160.0.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "cf8a8360023db27263840de04a54fc822a3eac8d5e334960b0e55ec7644f004b";
+      sha256 = "10deaa7aaccb66f70868fdb52df82a6605b1747ff2d732305d1fb8b059ede250";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/mr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/mr/firefox-160.0.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "f620dde306bca1bec93fcc305e420c6dae52088324b7ae4bd12907f7460bdcfd";
+      sha256 = "9db91a8f545751f107b768dd1225c930860ac198d32513d7ee1ed0539c98a4ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ms/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ms/firefox-160.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "58a4222448f4fae05a760b86e23c31be6fc2a4e6bc43108e2e7623eec982df6a";
+      sha256 = "9b31b2b090e0f8604aa3bacb833a6b8903a9e11cc70f513a31818aad063561fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/my/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/my/firefox-160.0.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "7d4810d9514855abe3a21a83e2197478bf55b7827eb035312dd30f4375545056";
+      sha256 = "27af95823d54f2f1f18d29d1dee34a31fb57977aba3c1f4aec714714ae01b8e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/nb-NO/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/nb-NO/firefox-160.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "77848b6ead6705c791633c72de3aae327fe2ec63a87c0a5d09f322cca018b568";
+      sha256 = "3ef9f10a071f9d6fc8bd83480b0da87a89d5e62be2b53487afb9bbda6e740e8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ne-NP/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ne-NP/firefox-160.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "02dc09cc5720a8cc381c360193775e38cc3847acc57fd7e1a16ae6bf9ebc57a2";
+      sha256 = "efa0c68f7c660faee7b108a08f2351032d3a19fcfd66b72d13d0fad9355dd694";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/nl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/nl/firefox-160.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "5b0bcf43f4f8ec337e8fc53df1be9b9311a4ccb2fe86d7ab68a9d36d77b29a1f";
+      sha256 = "e67b9064498a7c410939d8c42ab4cfa40ffe6505b3b0830cb0795c544351f51d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/nn-NO/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/nn-NO/firefox-160.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "d4011e2f830102a454d4b018d6682cb71231bdd3264630f03d9331ac839b614d";
+      sha256 = "5d29011d1731c5d1170c99deefbbf511f3397b9df15c282fcc550d59e7f1e4be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/oc/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/oc/firefox-160.0.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "f8f9416fa84c77e6e2ac21b6a9279e22463dda816ccfa1dd940a19e77391df98";
+      sha256 = "87f76ccbc99f08ed31ba0b9387a5316723448f7e8ba975f79a689d89f16766a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/pa-IN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pa-IN/firefox-160.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "448afb406031e636fc3f236a482c0643ef8322fca639411cde03f6f6c6c7332a";
+      sha256 = "b57ddc504cc40c7186b6782e4acf84fbbb63563721fcff4bc8d35962c5ea414d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/pl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pl/firefox-160.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "cef61c291e4d07b57839ccca6b213e154fd7367e181e7e326c0274a721045f3f";
+      sha256 = "80bba8b1e05836229b107f98bd48a0900a5092fd59758d173676fce42e82e733";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/pt-BR/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pt-BR/firefox-160.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "f010a0d63de88ee098d4603c0d1f03ae22012e603ef6eb13510887177e2a32b0";
+      sha256 = "d3b8dbf65e3b02fffaafe7e62adc9060a4c4e0294656d37aaac46f5eba442c8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/pt-PT/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/pt-PT/firefox-160.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "f11bdb2021fa20394819aa5fa99342d12b0cf28f36480807b9d616b2a66e3e36";
+      sha256 = "6c16585e04bb4e6be6a5d239af86cab583b162fa8adc40fb3f9b423de84614fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/rm/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/rm/firefox-160.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "05acf16dc52298679d7b7f4dfdbfa1dbbbafdc04aca5fe747a7216d124f84b58";
+      sha256 = "fed53b163460150575fc1eb1ef7a569afb421555bd2500d28c0904fcceb3c372";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ro/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ro/firefox-160.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "aa58c5be340d9c9cc80692c855b08ec55f54814c4f0955c3d54874cb7b1ce554";
+      sha256 = "f7a65c243ee32dfa55f91a25c699e320d74254320073b8e75319b035bf45f574";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ru/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ru/firefox-160.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "72982234e8eba6ab6299449bd028ba996e404dd186f4eb26f643e5e61320ab74";
+      sha256 = "74a4ddecb25c1240a048b5ddb63d826a2502f35601ee2af48804c153d02eddd9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sat/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sat/firefox-160.0.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "aec5f8c3144306dab9a16e1dacd4ed9b5129631f12e157ff3d39fb19e0603e67";
+      sha256 = "86c52c588f7fcc401ef801283805e1e54bc7d24685948315b6862160f1bfd8b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sc/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sc/firefox-160.0.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "c32314392655f8077ec14dd6945e4c1fe6dc9fe4d2f0f289991aef7bab71404f";
+      sha256 = "ba12c22deb4bbd7686aa375ae4f429229c3831b2ed2b74e6078a9713f529f7d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sco/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sco/firefox-160.0.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "850b105885e43804af987479bcf405c997b49f6faf2f8ddd21572d72c4ac4f97";
+      sha256 = "c2007547ee4b400be20d534827abedc761d6cf0d7a317651471365930dc3abda";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/si/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/si/firefox-160.0.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "a761c0352db356ddb2cd54b5abecceac8f59b7b48bd6dc785d077afb4891ab5a";
+      sha256 = "7650ac6717ca7aee2b2c6ce596f0209b947c3a21c029a3f1e01f4cebdf07186c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sk/firefox-160.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "9454b1418c8f33128189e30163c21a1eee3148ab0f4deddb339f4c6738539700";
+      sha256 = "91469c2df79444374afca482e180186e6e9b6f09d7504feddab94164aa45e9b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/skr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/skr/firefox-160.0.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "7af8f29e2e83bf4b626ced49e0152cc259663574563320b1e369b151ef7d83e4";
+      sha256 = "9cab8fe67cfd5e75ba7146a14e8c70b5371114869451ae3a31fa31d9f6044b44";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sl/firefox-160.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "fa69e0d06973ba27e4018ec2ff6a3ef5e6cc513cc28fb2ab9744fd07f32c2296";
+      sha256 = "50815fed4f3a7d263bb4a39a9ea081c4ee6b3aa4bf1eeaecd13c37bc47a2b86e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/son/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/son/firefox-160.0.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "f1a2b275590969defe6ab70c62c6f8ffa7773e51fd3e6ff3a9d477353a5c49cb";
+      sha256 = "200ccadb86e0cbb1dc09419a1daf856a74dcb1aedcf249e877908fd4e17f0e4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sq/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sq/firefox-160.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "2e86eedde293e5d034b95b3bccd9edb41967a518cc32e937c21079db320af02a";
+      sha256 = "7758092ec6d251105644430b152443be8745a586652fdefb7ef02354b848db02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sr/firefox-160.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "cea0c2e6ae0c5e78b60b98d9f0cead4e315336ba3bc6943d2bc29845cec9ffb4";
+      sha256 = "29215715ba838f27780da730666582e494885712f8b34bdeb81f8983549d4e85";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/sv-SE/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/sv-SE/firefox-160.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "a7d1c01f1a5a652b134d6bcbc6621e0feac95fde8a204fadb020d30fabe61ac6";
+      sha256 = "cd681052578b874ea94cb5bec714adffbddcd8b2ef44f04e3c233b6cbc12f6cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/szl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/szl/firefox-160.0.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "874b6f695e214d54d871ef1398a5a82a5f0eda0ca6dec5aaca31e670e2079143";
+      sha256 = "ace791b6efcb3858dcbd92abf4bc4c29a47f9a45bbf2920fa3708b01b375aa31";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ta/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ta/firefox-160.0.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "be79a529da2c14e0ff632c5ac9ee5ccddb56dffd08b748dae9f36744b6b784cd";
+      sha256 = "33ee32702f8530a4786930cbe913e685d3338e0724fbae7ab8a2ae6c20537b20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/te/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/te/firefox-160.0.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "3600c9fc62eb3fa3145c341019cc6b3d4c8abef5a5af7aa40914c2c5f574f2cf";
+      sha256 = "b75f793db6f1aee1a4f2148753a6e84d07f75daf509bb2f1bdee3e445e5fca13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/tg/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/tg/firefox-160.0.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "2e543c097630b00fd21db7d929aa846674199fbb16be13a43d98bee936640a5d";
+      sha256 = "42f7076f18f0fdb038b83e5d9541786384e0ce1d409d8f67ae5ec8f2caf87cc1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/th/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/th/firefox-160.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "0a2e7386c97a2e2aa101d031f020b90f88312684988d839c4d97f2e8156da923";
+      sha256 = "9a269f1c1d1d2c1521268a7663be28e0331a154469fc2ab71c5689d530e436c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/tl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/tl/firefox-160.0.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "201729731d1270e1463c8b25e11f740c1485c7d590eaf2d9aaedc86c56f12f67";
+      sha256 = "178664b19ec7fd6e384d6b20bcb498cbbb094fa337185b475f8b549073e2ced7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/tr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/tr/firefox-160.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "8717b7f3ad202e19de9a7e05575cabcc9706dc6e7c2dfcac7ee0b3a299adfbfc";
+      sha256 = "08e9b3e1253b984ff29457c80f9a11155ff64cd1702cfa793b10c5b8578e98a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/trs/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/trs/firefox-160.0.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "3367f961279ebf0019628c24585738fd740d5a9b9c4498b1d97cdf19a829c8aa";
+      sha256 = "310d0a91f04d1bd89d72b12f3d4806587cb800eaf421f696931e212deb48bd1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/uk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/uk/firefox-160.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "06025210f13eb56d4bc0fcb8e624cfa65fbf5da55bdfb4b0d30eef4fadabc503";
+      sha256 = "7fc70866e5fbd89a829c7b95811d8ed81c6e9e123564038ad5ca03e997291c66";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/ur/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/ur/firefox-160.0.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "01bf8e53cf84be81da7b00fad5d6c6cc31b329e377c7c56a2c3667c5fad37248";
+      sha256 = "09635e79cbfbf5f288747ae4eb517cadad7204063b18cecd5cfde43e7ff5b686";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/uz/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/uz/firefox-160.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "5b0eb224e114ddd62130c43eb45521baba90d10966660b8f7e676acc2e6a1515";
+      sha256 = "979ad76d5154bf2e09f79b5a76a750f18e491b385c6b186fa0747c563a2cf740";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/vi/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/vi/firefox-160.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "7696133603ade1dd206c1b38920bd0607a930069a1b150c1efabf7defc5c6075";
+      sha256 = "1a615cec3e46416aa3b0ac2d33957479ebace70899304328ec1769d89a0ef0d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/xh/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/xh/firefox-160.0.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "a8c48d731249f1348f55a44e0a5edabd3a7d7405fb1822f6cbc171ea764e0980";
+      sha256 = "73335af9d6f59cd7247de8029356ec1fa34f155433f1de37dc0e44adf4e7e214";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/zh-CN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/zh-CN/firefox-160.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "70afd80d0eb6998ea3f97979460685049d6130b0181943db48423a9da297ab83";
+      sha256 = "bdd76204b05deb0670fc43983bc208444e69f2bcd17562d336929fc0328e1c62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-x86_64/zh-TW/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-x86_64/zh-TW/firefox-160.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "ae03977be6b639aaafd29bb4720b9171b0bf509096ac383a5598e4a59064619e";
+      sha256 = "d4003864bd0a649e2ac7d3576a55ed7aed3d3517df0b680330030b776a63e962";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ach/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ach/firefox-160.0.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "8669d515516801dd03bfd6cc002262f790099c35cf683b19113b8b066999a8cb";
+      sha256 = "58d0b27155fbd4b776eddff0b0dd0a127e3a45d45da4fd342d01e933060e76e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/af/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/af/firefox-160.0.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "11d7448a085ae58a74a3e3bacfae029cee9d459198963441d2ffb70d5cc295ee";
+      sha256 = "a2c9bf5db6b4d668477dc3862c0776a24b00c5c5a71fc5a4d6bff262b3fc741d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/an/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/an/firefox-160.0.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "c009284ef54357bd133b011ccf04b430eed64875d4b1ba4c819aa5e37157482a";
+      sha256 = "32d928be5284f5d67b335e42743239593a18b57a2ccf8d091e3cb1954879b30a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ar/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ar/firefox-160.0.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "0f7d0946697608d2a67f260c9407a431579a2514ffcf5be1c6db51d14d13ec4e";
+      sha256 = "2e92c0ce528908550c9b6d35e946175c20db62669e515e3a3a0cddbee6749a83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ast/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ast/firefox-160.0.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "bd5dc03d7706acf2eabfbc33718bd5a67e99c4fc4ad4db8c6ebe623bc09729d9";
+      sha256 = "60b92100870d009b164f75995bfc05cc1063122cbe0e10569f0e1a333c1592a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/az/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/az/firefox-160.0.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "6b970ab74098d2ac3d2cdb4de1a0fa09cfc74fa6abebd5da00adc2d69e8f9fde";
+      sha256 = "7cba1a72b90f0a0515aa91798f1e3854348e72df43728d44602c72c0b5e87b4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/be/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/be/firefox-160.0.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "2f76147677680841ef6c4d9fe15478a70bd8446a0beda751b6a70d4a636036aa";
+      sha256 = "dc20f725e153d73463fa16eb1cf3943b913363712154fb614e277b38e5332541";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/bg/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/bg/firefox-160.0.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "37389c57f822cd5f4c4f08c6e906460e152e8e4831c2622257865a65b33b6e6c";
+      sha256 = "48ebb087d9df21313d07c5ce4f38c9092f9f47d1f17805b1fabc18855a1b9187";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/bn/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/bn/firefox-160.0.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "6457b1b4807a83aa21d8c67518231089f006422125ceba8f85f29fefb99c6dd4";
+      sha256 = "628b85970e544c3abd71aeafdf53eb63e09a6d82b2e0d39297a0951df50fcdcb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/br/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/br/firefox-160.0.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "3abcc7a16ffa4dda0c6172df85cccd0c0a59528e180c87ff1516d70cc7845787";
+      sha256 = "4cbdc009657089d006eea7ee01c49864f87a0a9394f436e723512c862bf29543";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/bs/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/bs/firefox-160.0.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "fbeef560843c816b02251bcef53f76a1a1b68390cd62e7e881d6181741917bcf";
+      sha256 = "20d4ae3dac2960634a1c610fb928c8036f5dbc1069e45e7ed7dd247dab793634";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ca-valencia/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ca-valencia/firefox-160.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "8bcd77de110aaa807a04c553d00fb3658f1fbad13655c324cc7419bd11695d85";
+      sha256 = "96aba9b6a5ca33824958ecfe671fd400987a7f00babe333e06c3440dd871f25e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ca/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ca/firefox-160.0.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "3e1ef566cf96f415fbc3b81704db55fe3be05be825735db9eac491c427a8ea89";
+      sha256 = "f0d2930db252b0cd19cb1469ba022dcb31d4402572e950b9531cfcc1251daa5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/cak/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/cak/firefox-160.0.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "e0cafca4ecec74892cbc05d9fb39e90cb8e90804de9e0a1406441cce7f6a800d";
+      sha256 = "b1a916964f9538d63eb3f34048daf2def8d9aa68e962d91a3eb31c69cbe007f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/cs/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/cs/firefox-160.0.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "9cbafee4301736f11235e4bc4b0ae19ecb3b45ffa6f9edfee1d8393bf867468a";
+      sha256 = "2503e494234c52bb9f34e26a9095be4475209842344ae06d18bbdce58492fa8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/cy/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/cy/firefox-160.0.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "37798bfe94dffae5190803ea92cff24de0b039696709d24e407970a33ae655fd";
+      sha256 = "c8a033545aa0a16a924a917ae69a7809237f75b4dfbe0fe55767aad30a787c81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/da/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/da/firefox-160.0.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "a431abfb937d976450b97877e415f2157c3785f28d088dee60dddab533e3cbd9";
+      sha256 = "95eeef88e3707cae48be2de6b36bb3a61c5fb84db0b4eb365db3d905f4fcf9c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/de/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/de/firefox-160.0.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "0751f8888c1e700c83088bd86d4d7fae418ce298c8783784fd3c7d29bf612309";
+      sha256 = "db598e051816fc75a9a3fa999583d9c4f2a27821451a94caafe296569cc85d7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/dsb/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/dsb/firefox-160.0.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "c99c761eed8b72660ea99aca96a36e8dc3b7f2ba5178ef66fa6e94d24b7c3d5e";
+      sha256 = "24eb6872ba78b535c60f2e0a26426cb7718ea07a7aa86820b9a1c438fb5518c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/el/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/el/firefox-160.0.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "77d45978c793af380ebceedbb670a30d314ccbef642469a41a25b7311411a72b";
+      sha256 = "d0e0a9bd768d2a943a43737169981763b735c811e4535065319565e7fb245008";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/en-CA/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/en-CA/firefox-160.0.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "0a82c7f7eb00ecee51b91932068791f45dc615e95c1217cb8860f0766c8c9aca";
+      sha256 = "d3f122d6fabe70b872ae85b6c2822c13455ad3cbeeec91eb3e5d60cc7a9dc754";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/en-GB/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/en-GB/firefox-160.0.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "8a974eea6d1b0e63ec9e6ef20261c208cf15dde68eefc4ace02ca083f79b03f9";
+      sha256 = "5ef0188c7444e56f8494732bb9c166ef0ff8c9a29291f2945a95407f883fe752";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/en-US/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/en-US/firefox-160.0.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "847651efd44351972a281afa54845708faffb358692f551af391dd77736bbd6b";
+      sha256 = "0fd9e4fd7ab97f7b1eec42f70e809080679498ebabd78fd692f0b94f9b6bf92f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/eo/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/eo/firefox-160.0.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "783b73107949ef170acc22fd7b72b73e75c101cb210053445d5890553ae5c5bc";
+      sha256 = "9ea640112c812e2d331e1c230aa1931de6320b2f8aedbafe379cc0fdd788a36f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/es-AR/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-AR/firefox-160.0.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "fa16fcdd6e2873dacdb4ed81d88c0d5c789bd816b8c31dedc07cf1d63c1fddc4";
+      sha256 = "8086fb5dd7f478703ede8c87fb87d9ddcc1ba58e944b37f26149e815829feec7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/es-CL/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-CL/firefox-160.0.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "7b79ffbb51630fd3086ffd58e218e169baedc36b4529a6539c7e476da39307ba";
+      sha256 = "526a2bd79b5ef3009866408081f1c884b88de70a87df4ec41b5586b8627f9ea5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/es-ES/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-ES/firefox-160.0.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "30784490dc52a82d4a4d08cd4afc966df0383341dec28cd9a20f834e3e02573e";
+      sha256 = "78033ceb9967483977f616c05e3f26567dd7296ec0477d40a68cdeadd6c46ac0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/es-MX/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/es-MX/firefox-160.0.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "202fb5361b672c48be595258206433709843b807b7ed3f6d0ba9b31131767a75";
+      sha256 = "76c3bd24d237f6bdf3ed3c16d2e8026a8c09bbcb85a265dc2cc9004730d0c5c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/et/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/et/firefox-160.0.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "a93dd5cd03c63f527044f53521224bab5321d43005c9f431710c9311d5b0a91e";
+      sha256 = "5fcbec8fa02e3f1fe8e1af415f37b4537a80648d53d0c8fcee077324696a44b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/eu/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/eu/firefox-160.0.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "2f033a5f6bfaa332c61d6c83347d94c815e362ee49bdc21f1c8110c9b5ca1bb4";
+      sha256 = "ed55672423a76fa82d1cfe868ce976d1e573c183f61178777c7c22606518aae0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/fa/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fa/firefox-160.0.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "19426bec3be0b5b66bdbe55af2ea883f49683dfae488e7b9285ac922db65a522";
+      sha256 = "ad1d56c20885dad4b07ec429aa55b94aa755bf5fd94eeb2dd776392ab72c7308";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ff/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ff/firefox-160.0.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "3118c8008832e83239b97e69cfd9e9508bb27550302262410db53a1aaaab70e1";
+      sha256 = "b6d69a29e08ff98c0f8c576b37d3db636ea17307cb236de05bbcd1b250a4a7f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/fi/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fi/firefox-160.0.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "ef58e461079ea499780c3c4365bb34be88f4c0fe1fb8c8e229db920c94ad83e1";
+      sha256 = "ac05045e0426a1cb8a40f8e16ce8bf1b11bcb73c8085f17c7ecf05437563b66c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/fr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fr/firefox-160.0.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "55a7827174a49b0adc2ecf9d37bb8d708ccd11b6c2998322bef820044e11d2ae";
+      sha256 = "34ac0b465a29bacac188951bce4e1dbb08288eff237a02a0d5e48da9de42e398";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/fur/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fur/firefox-160.0.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "f7b15b854f7d6f2194e08c56239424b7431ff01a61a94c18743ef4804140c735";
+      sha256 = "ef40187e17048701156f90e24f9114895a3b44aa01728460d0302f62924b9235";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/fy-NL/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/fy-NL/firefox-160.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "5daa4cee8848e8a1fbb4ff175bc0f8734e37367e0ca1ee261a37f93d9579dd68";
+      sha256 = "fd1c2e2235ddb8cd42c5167d84c5ec1932867c6c31f8e3b6a49c68d2073c5b88";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ga-IE/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ga-IE/firefox-160.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "8477c286b1a3bda501015ff656f499ecd0828cfb49f6bfa66655bba9f32ce30e";
+      sha256 = "808a2d5b53102b612ffe33bb109edafe56d9d54912e9962bc2ecfc6c9883602c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/gd/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gd/firefox-160.0.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "80b0f8c5dca17bf910eb9b88e525ce91687fb78de91310ab88de636fe877a8da";
+      sha256 = "9eef7df8e4cf02ec7bfc9911b1866a51ca6e09dea569cce14dbb5a3dc6f1f563";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/gl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gl/firefox-160.0.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "1c597f61a281f201b0da53bb19abf2ab64cf118beb9de92b440c549b7f3081c3";
+      sha256 = "2faabd24e53afcda6f4001affeb9b1a349fd5b6c10f9985cbf81f04d345b693c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/gn/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gn/firefox-160.0.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "36915ec4e3faac20085223f0577b29084d7c7e9186ed94681b7381dffdb3b61f";
+      sha256 = "cb232022ad4bfbf8ba40e6390c344402896e322ac3e244985c51f6d2ab54103f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/gu-IN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/gu-IN/firefox-160.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "29436bc7a6ab966dcd8bdc911a1e1827a89ccd3f742161d3b33bdb532a612f30";
+      sha256 = "39ee262262ccaa45dd3ceff65c97311aa887a8a8f08efceb7d11d956fdde7f53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/he/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/he/firefox-160.0.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "1d19c49b81eb0743fe87e3bcf9ef3cd1b326bbc742222fe6b3e75eb95ba211cc";
+      sha256 = "caac865c5a75b6a9a0361eb7af57fd6ee2fa3146cf030a6d0be8d29e09a2fc7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/hi-IN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hi-IN/firefox-160.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "d142c01770ff7c2276339e1df85334c6b038c0fc88bec365d19b490884ae57b1";
+      sha256 = "6bbeb3f8a9e00359c8a8c61e30b88173a522dbf1dda0da2ad393c6e075daa063";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/hr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hr/firefox-160.0.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "08b65db25fd67bb495828610d1856b0e1d76d5cabd5cdf07d429f88b249e8868";
+      sha256 = "e2a536dea1482e395c220e18c1cc3597a0eb0375d51fd72e00211125886e6e83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/hsb/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hsb/firefox-160.0.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "e01c83e5fd4511cbd4ec388152e47e8462a470d91a5e365da388f541ecaa80d8";
+      sha256 = "e461f63ec84e54c2702e6ddaee851394918839df0969afca25d06a476ffd1aa1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/hu/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hu/firefox-160.0.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "cc6a7f80f8f1a23568be4a49a9c5d0134ae18fd845030743b19b07b95a9be4c5";
+      sha256 = "cdc4a9e9e0c5e32ac268f4eeb93e96c10f48a0f8c05db121484a769a7afe64c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/hy-AM/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/hy-AM/firefox-160.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "93871dd2ef24f138e83666bb3f4e248e74cc8dd8ac863cb374d7b9ba18a21b38";
+      sha256 = "e9b7b03ac69bc888945254780656112f5941ba3bc08e0e0c8a12757653900c99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ia/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ia/firefox-160.0.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "d222f7fc16e5e231c1759c013825896d579b330996cf69785fd120f5e86a8462";
+      sha256 = "4901e0f329838c9ad91928eb0a74364917df99b2f53c1ad2d7bab1f1342bc211";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/id/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/id/firefox-160.0.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "25e3add956e3da7476df36dd5bd34c34952f9a819c2a0bb2e551000bdbdc5a48";
+      sha256 = "95241ee4c6768049a73005f48d26e16e37d8b7182f9b3be2032f143677b898df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/is/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/is/firefox-160.0.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "9a60ca3b97b4204de6dddfbeab07294e70f446a6648502ae0691b638c00cd40b";
+      sha256 = "b5288f9765a7d90e2eefc1d7fa944a20a7df91fed43c00dc060264664b7d0c68";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/it/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/it/firefox-160.0.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "77031188293c707e3a76103d9f4fd838ee7159a2a1e100fc60ce142690425790";
+      sha256 = "bde4fc764a335f0cbf3776bcae6070758eb95c49bbf85d44c831e4576f093ea6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ja/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ja/firefox-160.0.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "2b60d76112cccafcf2840b1e342001ae00e9e09168a96d9afc749f9d72516799";
+      sha256 = "64dc53d80990e19f3328b14bb419051d0b06cb0e6ac8f6c19e1356c1e87ffb96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ka/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ka/firefox-160.0.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "0eb0816015a16cd9a851311e713ea0c48df7fe3d06332754fc3747e6f22cdb17";
+      sha256 = "dd4fc01d721ebe8a0bbc9f53f2ae75ea50ff2db33899fe19192e88b5ff6de5d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/kab/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/kab/firefox-160.0.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "67b2f76d6f893eb1dd40e06fb6f7945a127f9e9994a9a2317d60c6d19d45f2b4";
+      sha256 = "bf172bee2aedc1a830591ad6e1a538fedcab607ca0c294308b5a3ea31a8f6739";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/kk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/kk/firefox-160.0.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "1a9c14082d11841fb1d6bb0d6134a7734e824c16eae1be5dd9f38b3ee63a8387";
+      sha256 = "0174b711628681c99847931a4bdb54a645558532714a73dc9a30bfc0d73ad9e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/km/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/km/firefox-160.0.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "3b6efad5e3a3a05c1b09647f75e980453b84597997e800787bcd85d20cb5a3cb";
+      sha256 = "ba12c418ba137554d44405e21f095723246ed141748a28ab7213a0933ee7e297";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/kn/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/kn/firefox-160.0.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "817885d46126a2c7a571d9f145e7c4268be0fe3a1e6ad8f54c2ba12ed790329a";
+      sha256 = "a801b225bd51dd9c8bd11d0c8a314f92ee1f715b685f2337da9db663a82958f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ko/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ko/firefox-160.0.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "412f0b6603d3816709768a834496314a03ed4a79623ede3c0fd09db0af3ed98f";
+      sha256 = "4630d9387f18200e6525b9ae037516461f98b93c0a6952479150e1bad35d0a85";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/lij/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/lij/firefox-160.0.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "58493bcb5d66d9214799370da29a3ec6310a3fc8eb566c8541d4635ed5b3dfe3";
+      sha256 = "d05fa824a8cea4c50fd798b027db5f97cf5e296471ba0e7eef2bcd6f391ee64a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/lt/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/lt/firefox-160.0.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "198d73079661b73625e6e496e16074df39042cd83e656feae090688395c56ce2";
+      sha256 = "cf2ec8612ad976d3214cdd7fbc5264c561bd98f2ac3e8d5c6641602ea9b2e260";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/lv/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/lv/firefox-160.0.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "a07cb5000f0ca448d934d02a5cd1962b4dab8b7e09633dd4752864fd671fea87";
+      sha256 = "691626cebb1f64b7a22d082d00f5aae8dc73030767e38ba6bf52bb0a5eeac3c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/mk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/mk/firefox-160.0.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "80c2e46aac2b8584c3d16ea95c7305537707a379cdf36b7bedf8d4578fe5af2e";
+      sha256 = "35e80a1096f032fbfc64d0fe68de1de0b56e125747928f6ec2e31c4a50ca0074";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/mr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/mr/firefox-160.0.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "9491f16669e847cb5a3c2447c03fa94f17349eb58bd929e30d254a81708c02d9";
+      sha256 = "db3bb3d992f611eaee8a59b92288552b0d69a19d641244f28fe42c03f37e39d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ms/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ms/firefox-160.0.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "b34b35621ec338d41da22b913e5db1ae4c80635a76b5d77ab6f8f58a7d5199b0";
+      sha256 = "29649d44c60a4beb8b7ef09f9254ce8fbe750ecc54a69ec46d9d1bf52909b670";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/my/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/my/firefox-160.0.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "7f667d2679801a0a2a01d268815d26d6dba79011eb9d562d2aae4e9b0d860b55";
+      sha256 = "3672d371059ead965160342e3e6a58a26d775cb7576d5a7e8d7728f6b02878e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/nb-NO/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/nb-NO/firefox-160.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "66e7e45fa5126c2addc7ad810010bc8c521d03bc3d6485f4504c167a4eaac3ce";
+      sha256 = "20f8b1deed06d2be059841a88dc32bfc328da2063c87cfa9568c162f0597c1bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ne-NP/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ne-NP/firefox-160.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "22cd083a97749463bb29352fe3049c9a5e020a6504cab45ed2dcdf3a16862bd0";
+      sha256 = "2c180f75b6b37df25c9abcea1874e70ac7b9a0ee8bbb45e84cb71a6ebb5539a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/nl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/nl/firefox-160.0.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "76c0a23eb5f417c9a18081cbb7b8c7ed3e9649f45be4c6aa626fc57b8efacd67";
+      sha256 = "ceb71c3a247da711ce0a91a3847aed0e3e041323280cd2d202e8ed8cfde57868";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/nn-NO/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/nn-NO/firefox-160.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "c90cf3a3f99cf85a395806a0015c982a5cb4d1aaa8810bf79ca196eff604ae77";
+      sha256 = "6804a52bf39b24b003df7270ab5ef7dadb58acd494364ccee4e74ba9486f0780";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/oc/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/oc/firefox-160.0.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "f23f67743ed239589dbe34dd67e3fbcae7014398b5ef9a2123ee0851aed8a836";
+      sha256 = "28488b856aaced930214521feb4fd0f26098f6726b67b27df6d086499b4413c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/pa-IN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pa-IN/firefox-160.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "85575d2f5f5b8e937d51957d84556aee25e8627cc980ed805b97bd1221d8e90c";
+      sha256 = "b908c84ffb30303d7238c9abc100726c744070d07c906806812afefe3e143854";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/pl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pl/firefox-160.0.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "d505c15bc483e091c0656588218d526ffc2a07e50bd917f1c73af45c116872d8";
+      sha256 = "15313d3899b083c46081431d1c328525ee4600e9e2f2cc02c64bd72aee449b5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/pt-BR/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pt-BR/firefox-160.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "ffc7443385889d45dab4b7938203c215e209897e7d3517a7cf904a80e6579ffb";
+      sha256 = "f583c28e2e5125540197742749c29b8f1ddc96ac3e36b046272e63849c12f43e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/pt-PT/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/pt-PT/firefox-160.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "e2e6f3560f44f4149b67bd111ebc774a309dceead6072a1abca68c7002f02faf";
+      sha256 = "c8b6b02e0edc17b71bd50935c10f4105edfd0399177324ed7a0c9f3bfafffd1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/rm/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/rm/firefox-160.0.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "da489d6f843e3cd846b4f10a2b8e8e4f0900ea7f2b0de0ca1d3b5d9624c8d6bd";
+      sha256 = "2d89eb6d16cb33c84a7892843b3a9303dd18397a88737214a492816f93159d7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ro/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ro/firefox-160.0.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "0e6eef55569399ecfbcc43c341ddc23df95ddad8871879cb531051074317ebc3";
+      sha256 = "187cd1591dd4525e4f3ef9c0f9e586c59eaf377fb90f9f126ab8d8996e1aebd7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ru/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ru/firefox-160.0.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "921fca2dc59960f9a2fa183ba654f4f157dee60fa934def79e1a7d982bcfa741";
+      sha256 = "98a112168659aed2f5315aa5bcb24349a5c55b26336349ac25fb92777949bbb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sat/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sat/firefox-160.0.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "d2af1b17d7d29b34e8a936b9874c6956390973017348c90d0764572c4198cf54";
+      sha256 = "5f6a82538a866201c43427b1bfbd521c6ac46c8fd5e0112d66fc7eb1e09f34fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sc/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sc/firefox-160.0.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "b8951f28fd7f851681a1f012b360b104ec39ad13e2ccb271c11082d75b20bcde";
+      sha256 = "00c389427726123d9945698810cb6f004d1b2b09bca2ee03150e5e6c10963ed4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sco/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sco/firefox-160.0.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "189cdca156f83cf8057ae70de92fc2c6fa895e3b386ef610578fe4bd4b8c6828";
+      sha256 = "3a4f3597cc924deae0ee204522b49c72f14b8c7262247c10a547eb6aaab95ff2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/si/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/si/firefox-160.0.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "3fa12416a48a73a52f03759fc34a897dced4e2baa6133bcbfaa0d3d64ba6bfef";
+      sha256 = "59c2e04a69518de8207b2ae7fc49b700ec79c52967037f3fb2b8f31c85f0c10b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sk/firefox-160.0.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "93a107fcb1b0e817a78f7b8df202565730104c85dc9947599ee8f357dbdd9918";
+      sha256 = "c688be96fe7a0dc6c38e9466b8078f624d9308939acd7859c7d726da42e3291c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/skr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/skr/firefox-160.0.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "9f9ffc41002f7114f01ecb5ebec5ff41d2a48ee661923d75a6b5d2348ed25ce4";
+      sha256 = "60b63c1ff53411e224522e0b7436d31d390e4d731d4934fc92dcfa1854188abe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sl/firefox-160.0.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "d7e4b7e5b275f3af9a39a52fb61f2536c430e0981bfdb6d9ab1f989b9630dfe1";
+      sha256 = "c1cc921b0cbbdde6ba1c812230e662018b2e422d312a77922ee7a1b95c989d28";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/son/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/son/firefox-160.0.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "dc86844e0f1fddfddbb3bff70a56d539c307a7bdcc610d5de6b59706e6982606";
+      sha256 = "7e8ea1219665b33a3f0e2287041cde0ae3bca9764f93570292422711e8e4dafd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sq/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sq/firefox-160.0.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "9f48b46a2d0c06f0637e6cf084afd445d71e786486316a7d7591192886dbaf91";
+      sha256 = "bfa90197712c8c8dae3603383cad427d39d1970724b504aea14ba04df932ca43";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sr/firefox-160.0.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "6487789fef1b9194068edccb2ab0b5b8f4f3664202bec8e027902f02aabe4262";
+      sha256 = "a504a01073b884ed8f7d50cb9a29f4b2090db7b80debe765b75b41127a5967c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/sv-SE/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/sv-SE/firefox-160.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "2616d34391ff1538dd2aa250d302a714935192127889e27f6746f06d7c31d61e";
+      sha256 = "5fdc8e229a36014488408e8f7785050e77db4f4614b9eabcbd39137f4d0f3102";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/szl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/szl/firefox-160.0.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "18d469d3eb98d14bb3f02a7bd301d0653fc8829bb100fc3233b31e9bb78c7517";
+      sha256 = "724392ca317a607864633e1c429192d513ea6d1c41ee5ddf4ea560e1247bd0f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ta/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ta/firefox-160.0.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "e95b00ef65b794871b03d6b8110fedcdee69b65d01251d54adb44ec8e554cb56";
+      sha256 = "36468dba66f3cbf44b5d9ab7986561685fb10df431fba20e7d27552ca69749dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/te/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/te/firefox-160.0.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "229ecbb97684a61070877758c8ff5841d2cbca3f3dba5c018062c1c238a4f983";
+      sha256 = "eaf3866ae076ea63c7b0b647c06f6055e2504079728692bee10f86a66d5bb0e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/tg/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/tg/firefox-160.0.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "e20095a4af43b1b970a927c858a4d148b629184c6252aabcb106a009dee7005d";
+      sha256 = "510a68259ff0e55d0e31b8ee25d108c7f760554a857a3ef1ea349d979ded7bba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/th/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/th/firefox-160.0.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "98f1039ab0a487f2a6edbfe8fe52e4929e0823a2ed2c002a2af71509089efd85";
+      sha256 = "46a5779145f1e43ad4b1280ec722bba97c25f63baaa23839ff45d5d49032759e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/tl/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/tl/firefox-160.0.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "809fbbb6b238e96b46384796600b2daab80974b4275e79f12947efa05d62bc1d";
+      sha256 = "4f2e781215e49dedb26399b4b8fc1293861668127c317bd6f266db35b002a83d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/tr/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/tr/firefox-160.0.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "6cdefe8bca75caced1d4172d8a90cc430618c63ee53c8f604927e706c3eafde0";
+      sha256 = "f62234043be08418b06f8a9d99babedc2065f75d8f5cc3a05cd93a0bdc80e353";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/trs/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/trs/firefox-160.0.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "463a57192d6fc5fb72c6b4128a698697da7524d221efbee598a535a0d174ac05";
+      sha256 = "76e42f1dd5bcf6fadb6f40f16b78997ffd81931003ddfc6f5d9e49727e3094d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/uk/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/uk/firefox-160.0.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "1f8409fca40414982270be9e81fa771d5ce6c3ca09b1ac00667ccb299f9ba9b6";
+      sha256 = "30a7c65616cccafc554d47ba10fbf71f53be0cdf62eb630174d0b3bcc5504b04";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/ur/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/ur/firefox-160.0.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "979001d9f331fe3d3851541d07603c0c87bb1691dcf4ef702de81550d2b7856c";
+      sha256 = "5dc921c7883fd05842048628cbdfa93362654445ec54c7106cb7c297884df320";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/uz/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/uz/firefox-160.0.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "cd540da06754ad20a2d4f535da76dd1a9e70c6b5e2dcc3b4774f37a97eeec04b";
+      sha256 = "7f2143e5fd6f64ef43ee3b569f554f76deb05dcacbe3274ce03e1f8ba6fd266e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/vi/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/vi/firefox-160.0.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "b3b4453ec7a97b1c04b418f5b4121865d87069459e68afec2f626bc233caeb4a";
+      sha256 = "f81a3492fd84651029f04ffaf39a9f8cebaa89119a82f9329473f3c6ecf2421f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/xh/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/xh/firefox-160.0.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "a07e182605fe61c43c59628f077921aef6062b70442ef78be64c4f73088921ac";
+      sha256 = "90b178adc8dbb2533741d3f40afd97dec050332e813ddeeed17629c181c93b7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/zh-CN/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/zh-CN/firefox-160.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "3fe4a600dbf77c708fd8493b956d63462d8fc6f39eacc0b62d5b669b3043182a";
+      sha256 = "16e9060fd163cc57350fe7809e4b799e6820ad5ff5e3f402800175401465e8c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/linux-aarch64/zh-TW/firefox-159.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/linux-aarch64/zh-TW/firefox-160.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "9e8e5108ce9e6287e610e6d87c9edd7e67e80af2c89b9dfb528a7b1184cda540";
+      sha256 = "ec968119cb091ce3f6df666f1a478f48bd091884f16e2ac08b9f17acc17f582f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ach/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ach/Firefox%20160.0.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "c608bf3f1d0df855d48a5d38c14b084f029b77e83aa3fc9424be3acb369667c4";
+      sha256 = "d0bfd24b516061a577bff0ca5ad01342b471fa6dd260bc8ba7b1cb9ff1432065";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/af/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/af/Firefox%20160.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "b3815e4ccd6ec5d9b365f7b20275d1a90759801ac21e15e7d3ba3b22670c80d6";
+      sha256 = "eca823b32eb1665da3adda35ca2cfec172f39f421749f4513264fab1969fc163";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/an/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/an/Firefox%20160.0.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "ee622df684834ea673c3030f4c0d8c7e7a39aac4e5b6b5ef26424ad717fe876a";
+      sha256 = "ab736c2ab4c56d6ad639c9f57879e57940d3e9c4af31ff2eb4512cdc0e0f90b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ar/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ar/Firefox%20160.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "ecefce4683b82cf6fd67f60d1e4c80c7e42ae35654b83bd23c1eac18b01d0c7a";
+      sha256 = "d72534e7243fe45c4f32aef7c819d66c3022d02b4c07507d524c572f31393a33";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ast/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ast/Firefox%20160.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "c47d7341f3b59c345a91f032f0ed4cd7a2352b4cfd59c58341f33c4341be8496";
+      sha256 = "25d43d5165ee2e0ba55bfa43ddb1cf9e617e3954d1ae3afd9cfaa1e55cd24650";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/az/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/az/Firefox%20160.0.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "8799c3455180e6f983d0974a9e8a7273f1253caf2e1cc6de52e2bf64aa70a6d0";
+      sha256 = "a244cd9b43b672bf016a548e45f3cb862f199c96d45eaf768dd03c269954ed85";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/be/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/be/Firefox%20160.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "b03bf8eb6fd70de251ac1332d8d4e012c1252d04b3de7c6d24f9d9d04663006e";
+      sha256 = "b9473b905c6b2c2f3b377e53a4c4570678682d2496b4c8c02a9d86928490fdb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/bg/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/bg/Firefox%20160.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "aa44e9b1229d61d51067e77ab184171da524fde81fa13114216bed82073766dc";
+      sha256 = "b181880316035b1c9829eff6b163b6d917174c26d45ca1b6808d02a3f4c79d4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/bn/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/bn/Firefox%20160.0.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "07013e1f9f82365609ea1b1d7bd05b8c139d95112278c27024102c2f058639d6";
+      sha256 = "67293cbcec383209d9661a0a26bfac1ec42272c43b43eee630857531cd3cfe97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/br/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/br/Firefox%20160.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "0f84f0b8424608733c752b7c3a6ad4f987aabef9474643b48af9460dc5fde2a0";
+      sha256 = "be60920c0a3270ed0463dda6724e1ea2a96a9f8262f6302282dc8c08a4f671bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/bs/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/bs/Firefox%20160.0.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "d46b085b194921653e322c0f8e26db5be5fa0a9eb631b2825165547ea1e8f51c";
+      sha256 = "6db60827cb9285666b4503de4abeff91945ee371bdaab0df17dd2b8ee15b09ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ca-valencia/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ca-valencia/Firefox%20160.0.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "a572894103ef0ed354206d3ed1dbea5e93600d71c23d805a774461d35c99f085";
+      sha256 = "4ca53af40d374ce45ee21fa9078d4757cab31b5424434099afb9f529950f49ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ca/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ca/Firefox%20160.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "69759ab164a0f35f3fec4b234c7720ae820d515312aa94554e362e9fa7d927d2";
+      sha256 = "1627d5b3db601ec7b3372f0b6d37471a9b6d01a3e792625b31c2433cbaf3b8a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/cak/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/cak/Firefox%20160.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "d8222519f84ab7b375bb2f9c67620dfc69b64601a45f84159780225124754758";
+      sha256 = "32db43a6ebe8b2c5190333e724bb9234043fbfaaa12aa0b713d9f5caeb72d6a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/cs/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/cs/Firefox%20160.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "f614619bd06986f4f330dc4577e1d70cb0888c0c2dcf91908c19bd566817b971";
+      sha256 = "8c802fff5f37d4d449ceccc064bd0bfb37d46ef0f26a9bd0381af9e92ceb84cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/cy/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/cy/Firefox%20160.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "7cceb26cee86151ecb9f4653dde6bdb8d299d181262ec1958957205e68fa5ee7";
+      sha256 = "3824353ba9c36c27615f4421787fdee0a9d7dafd6e6d9fe195c5b35c17a7b94f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/da/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/da/Firefox%20160.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "4234fba1af34ede8de628c6d4c537c779b3854aba415ff2d7da97726fce20a42";
+      sha256 = "848d2a49f2c85f6bb2759331f9971198398288cf6e9ff4536bd5eb1bbb1c070d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/de/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/de/Firefox%20160.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "e0eb283a7e6300111808c5283c1d13bffe41919bdf12ed194ccb38b096d44233";
+      sha256 = "6ef64c279c28f69d2cd2763c4d35856842100f09a3dceb8797a39f21705d47d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/dsb/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/dsb/Firefox%20160.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "a82ef86ca224c4d715fae7a600f2fe9cc581c640b43ebc593ef63f3cd7ba6e09";
+      sha256 = "dbfb93fb509f1b6536460485e3a3039a0f5bcb90daf24254e8aefbb9c0cd6c95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/el/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/el/Firefox%20160.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "a9151597b99b3da94652b13981e7cb35ff311a688ff7ce31fad77d90aac448e0";
+      sha256 = "5552d20cc1d96c21165a98ba02fcdccdee797684ffb4dce5c6328c55de8dbd75";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/en-CA/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/en-CA/Firefox%20160.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "680d81f0ee719590197f6e670c164f745190ed73718bbcf44bcbdb1f63c49a5d";
+      sha256 = "0ba86fbb7a6279d245e91254ceed93a7f3ffb62e5f9196f5e8ad43ba09bada5f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/en-GB/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/en-GB/Firefox%20160.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "100210f8592eccd74be8e3231ebfebac7099e4d1541268d5fee8338c30648b25";
+      sha256 = "08e2a87f6eb4c33163e4d8ccb0cf3c0336dae99747683760d154dc7d409d3813";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/en-US/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/en-US/Firefox%20160.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "0c214da4439c1eb4cea28a3c141ff112d511aa32c67f9d12e91116569c8d8dda";
+      sha256 = "b270ccc60eb899bd0277bd078d7bd8690f5c4fc3e44b4fa9ee78ed2a3e89f0ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/eo/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/eo/Firefox%20160.0.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "b9410686d4f06d14da29319e97fb72eaa662144306942752ee03fada162341d8";
+      sha256 = "c51e24fa4022154cc3daefa3abab9e40013341e722eaa635d650bc45d13dcbce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/es-AR/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-AR/Firefox%20160.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "1a7543f68d8b9d2feb1b10e6adc4eea143c667ffdb0e776837140ecf8a588ed4";
+      sha256 = "fe99f374c83480c89b76835cec384ef3775cb4b5d89f99d487c7e048af300741";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/es-CL/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-CL/Firefox%20160.0.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "61fa7e3e854f992a6d6f2dbf08dbc88a61230f40889e3301526cdbad4876d8d4";
+      sha256 = "4b9027a9a11900d6ea6e220b2e5feeb7ec9f36b7b3b3b6fd7fb0c0597614c149";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/es-ES/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-ES/Firefox%20160.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "5ff000e5081f074ea2b1cbd6a0b6385ba23f6f138158146802b83343fc6fb044";
+      sha256 = "e2b5d047464d9596bad1c6c007d61e4917685c347e3e712727a400a80d50eeb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/es-MX/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/es-MX/Firefox%20160.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "3a7cff016b3b4d8eb251737df279a3ad4ea6d8fa30fded013f750c78019e7585";
+      sha256 = "6407b3fb0dbde6a1990cf4b02cf5700c9b17f3eff6bf41f38770fb7c1c5f9337";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/et/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/et/Firefox%20160.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "7d7990a00b3f6715eacc034c1aaf488622d026443d4fb569d428af43500eb0a7";
+      sha256 = "7d32379928bf135c8e6d182f2b379a2f8e415648f5ce57761ed6a3a9c9cedc4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/eu/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/eu/Firefox%20160.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "b55577ffbe945dedf9d1e22aff58f523a5110de9cfe647edc2f125795a2ae01f";
+      sha256 = "ab62e3005519a15e7963556008feb1cf0b198382b07e855a4e8d2626ca3dc811";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/fa/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fa/Firefox%20160.0.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "8762d98535600ecf39413cdfd616ff1faa8f4e4d4a8a09c745e3030b6dff2e24";
+      sha256 = "ebfde3f6013f150b887a9903d03ca69f2ca1f1f8e394120ee488bdd8006926fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ff/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ff/Firefox%20160.0.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "5e18f7411e284f41fcf78609b0bcb25cca32157d221f110ed4fa8b558806312d";
+      sha256 = "5ccc949064bf17b61b15a6a73f524d4156dee99f2eaaaa3d3c699407a7f87fe9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/fi/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fi/Firefox%20160.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "3485e108ae9e9c0c471f52260619fb3602a5515183bbd3722df3eb4c1a9d8088";
+      sha256 = "3ee8f3d7408c60c6408f7cfbd1a0488a720b6be0286b6780d3aa5bf2e1cdffee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/fr/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fr/Firefox%20160.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "d980c466553910bfa6106aa3357eabb00ddc7fceaddc1bf68bb6f1cf2b9aea3c";
+      sha256 = "1e5df73366b31ebdd21f474513175b202c678d24dd3b407d62a6b3ccd467431c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/fur/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fur/Firefox%20160.0.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "e0088e3c177800b7ff79e3932e62ea449121818d79d7483f232424bd090a8502";
+      sha256 = "ae06940888716b659559d3a707c95534f3fff0f50de843112edbb3643daab00c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/fy-NL/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/fy-NL/Firefox%20160.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "27d4014db089335b149efb21788faf17032d3924be7bec129a9d16b9ebc947f4";
+      sha256 = "e76541c1e862f10b0f3dbb52db6226011982edd9d5c8a02b3cfcdba3f6ab1b9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ga-IE/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ga-IE/Firefox%20160.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "d420522ef99154665d31907a3726e5b3848f59503e2f44d44a2a76741636b90d";
+      sha256 = "7adffa16bb9d74fa08defbda83efa95b2e3a2e456af61fa2ff646a1df2dca93a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/gd/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gd/Firefox%20160.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "e4939ff20a5bb1cc23034346f2f11c9cc703625c69ae37e958c8f1d0b5c2d235";
+      sha256 = "c91f7f6f8c9af22c7b84ba1c722166b989fbee3bb3ffb4e8c4837fe6356e0681";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/gl/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gl/Firefox%20160.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "37c6fec6f3dc121757c75318266712924e4d0fc2af85e39dd4ebf2ce78d72c8c";
+      sha256 = "4f4a0c4ad3f1efa7ab3febc0bf500135b9140e4798682bbb1d5a576b5fa9d421";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/gn/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gn/Firefox%20160.0.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "0c8d12605f720652c9fa2ee9a8151a3614d74c412d406360725d429800199c82";
+      sha256 = "19bce9758420188095a485335b722093ef0e92bcecd5a5bbdfad33396636c953";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/gu-IN/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/gu-IN/Firefox%20160.0.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "83f01964f704284523baaa22c8bbef84afd7d00ccd6b3f0be133c8598d654f7c";
+      sha256 = "6c5d0b435769b642f65997e88d8dbc7a6e89c3c36b68084402e3939f7292f225";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/he/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/he/Firefox%20160.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "dda1c7c91204d88c2203cc74a52b197c75ea239705c37cb6a54723b4d50f40a4";
+      sha256 = "bfc801f0e80b2cd66b6414491846e61639f5fd74394f67a0709e414852b96a0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/hi-IN/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hi-IN/Firefox%20160.0.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "e859d5b13b2e4453f71fbdd5f4838e8fa15da6fa32fcb6c3d8443c1e414445f3";
+      sha256 = "419fa7803a58d78e78f57023ab1bba7bcb76af10000dce1f54b7c432229f11bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/hr/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hr/Firefox%20160.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "c770ef82293fbce92f39a9dd278b99c427e50a02b868bb48e5af67e35a0dd623";
+      sha256 = "0e557e74bd7dba960c88b645be0966ae83e1684ac569262465863378ceea2221";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/hsb/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hsb/Firefox%20160.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "d9b00e6a5eb666b7e8b0bbbb6bdf9e19501fda14182558c71804274a0613f77f";
+      sha256 = "de2f083aa763b6c27a27d847c89f768670b2e5889790a2a5be968e53d4da4c17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/hu/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hu/Firefox%20160.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "e1114a960b48cc92438496e10a140c8c787df5a4c7cafe2b98be01919c9e742f";
+      sha256 = "f7bd09a32e07ea28227ef5069ee4ede3f2e97377e540007b64a1636954cba3c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/hy-AM/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/hy-AM/Firefox%20160.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "c77ed17997e46d95712126108c7f89ddd54406aae1e9b970703630611c0f12bb";
+      sha256 = "1b24893dd966fc85bf2e9fea96c686674f72bc5dc60e8d2e0cbd75390c53e43d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ia/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ia/Firefox%20160.0.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "61a036e9085e58034b30a22f6844dcb3a9f5e598cc73143e7e22ed3d61250621";
+      sha256 = "846e18c749cafc4b57c15d0b85f563c12ea0c6987086b0bbb90b8ad6cf6ff43d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/id/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/id/Firefox%20160.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "97368ad882a4b00ec4e15409bb7e79af34433265800f3bb3eb0835a00e5716d0";
+      sha256 = "092fc6baf5764a7172bffe5ec938f7f59cd7553bb2a29a3419ed998603654ca8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/is/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/is/Firefox%20160.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "a71c4a26ca6826c519a1bda790200635eeec2d5822a529279898b977d05ad75e";
+      sha256 = "2cf2cb005b46e26eca831d84b85cefd58aa4575b08d521f0505f72c41567df60";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/it/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/it/Firefox%20160.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "86a229f15d50a50136c2f8ae6b5f355c1e8d243b6140f9c0cfd33b70604f215f";
+      sha256 = "effd36a97bfe3def06e9f1ce1eba5239c2a646e6e63e141c5bc97feef124e739";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ja-JP-mac/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ja-JP-mac/Firefox%20160.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "7c250eda324a5c13e67a24cf982c2251cb1abfd4c622756fea78745a2fedb751";
+      sha256 = "d001bf55839131f238f4cf2307ba7bb9e084658087de90db21af6d76ebbb8d6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ka/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ka/Firefox%20160.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "95e019e68c9f68ea27faaba0a0058d249176fff8e39226d3325bf7ad0c97a7a5";
+      sha256 = "bd2f95bbbd9b0f0847c8dd0ea1b7c21881a348a8cc037f122832217280e853c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/kab/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/kab/Firefox%20160.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "b5656241ad5bbbc23b49a79c62d3a625d96ba6f293c0af91c10665e799f0017e";
+      sha256 = "17345d18fcfe82c1248414be9777034c7603ce593bc752187df4c136621251b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/kk/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/kk/Firefox%20160.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "421a5d9153f321456556242e71ddb79e0d5423c3757d76a125d48def316bafce";
+      sha256 = "75567c1da6e26c9c6e6720ca80cf99acac1a484561cfa0d268daae6e2676204b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/km/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/km/Firefox%20160.0.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "8bc2aca5500a2e89ad2873fca4465fe62825f89652cfb7f0b377c40605f6c731";
+      sha256 = "4b843b87a02197e6fdf60cd4ea4483de0275acf1799d227572735762cb7072e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/kn/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/kn/Firefox%20160.0.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "a917804a87dac1fab6d81d9b59ef3efc22c735ac8141f577691ec31a11a1a826";
+      sha256 = "efc828f7d79bb95445fa3873474796e7a02affe9f72724176e34111ed95ed687";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ko/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ko/Firefox%20160.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "e7cee60a576eb38eab632a3cc1b3564e23ac359ffe404f5953019ce156f9fa94";
+      sha256 = "dade4eeb7cbfa1bb1fbf19ccdc61247e4a6b83e8cb1bff386b67c2a9bc4d4630";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/lij/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/lij/Firefox%20160.0.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "bfdf2a54c85d98128bfdf6242087b5026e1533c9798e5c103ce3b2ef38c7737a";
+      sha256 = "2c03cce90a3ee7a22c6f3b347710b3cb7dd110a4b7b0b88cac73173ea040e612";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/lt/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/lt/Firefox%20160.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "a0fa9f4820c286c7221652d91623a8f9c2e0e35b03470d3479c5c1a59bc6fdf3";
+      sha256 = "8daf4c00535a7803998a1b63bcf79e1e13dde3024f2f5ad2106013f267f6c00b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/lv/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/lv/Firefox%20160.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "f3625e27efa5e41cebff3899d297faf9b30c5e5694a9a6eab4c4cc9a3eebe994";
+      sha256 = "5538b212a4ea965fc716f0ad9b612f56019b1e2b3c7ad91a9f0f2ac31e9915a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/mk/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/mk/Firefox%20160.0.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "5aee147f6278c4b2ca6d15a1e8f293680150da2849a70f64632b90b65c56e910";
+      sha256 = "a14b446633c7dd5f51e6fb05cfd28ac0182b4d9948340ba6bbf228ab73c47901";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/mr/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/mr/Firefox%20160.0.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "d51eef491ba8ffd31770c6adebb9c2fc075d6877a40a8767ad8de9ac607a5ab4";
+      sha256 = "a8d8449dde292bd0e2cad0801e98536f2216b7bddb1f6fde03df3c30100535fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ms/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ms/Firefox%20160.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "1e2141b771da8fbcb6724941dc262017ba9253e52f6aa48a2ac1b9e3ad552d31";
+      sha256 = "7c1cd2d7a8fe194e4f5db2b5362ce6d070f278515e7ef19880c134dd076f99e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/my/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/my/Firefox%20160.0.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "485c93ae8ac9ceb0482d9852becdfc93a1ecf8631967acb3fd11aa41edf6693b";
+      sha256 = "87813c8e4b657f0c0c0697e7a77f9f3ebbcdbec944599204f5b1952f3fa054ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/nb-NO/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/nb-NO/Firefox%20160.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "c7b2f024e82b63b8531a6d6045914f09b17bb6c77d9ad9a3c4a1f5a991490645";
+      sha256 = "843be8aa05f9fbf9afe82cd7874a7a90b8d1b154d919050d8fa4be1f6ec2f868";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ne-NP/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ne-NP/Firefox%20160.0.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "7c1c6e0ebe6df2531feaea1924f45a1aba4ff84411990a5230eaca03bfee2403";
+      sha256 = "f675e3001bd1e6343720ca7b6f107769f735d50ef817bf8c155dcfb70210f5cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/nl/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/nl/Firefox%20160.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "d7a30d2ef70d90e32b90d7b302bc72257f7015844f6a371e09ff890c079712d7";
+      sha256 = "1b94e42d2389590ceeb77c9b6f9585b9be407f5ec6cf2fdaf9a27f981db2eef1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/nn-NO/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/nn-NO/Firefox%20160.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "95dfd7812d04c282c95911bd02c77aa745345df7207433176171308b11675e9f";
+      sha256 = "bbee92f002c4f04af7e3e6e677b03cbff30297f6bc8c4b29ea4b8cbbca20c66e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/oc/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/oc/Firefox%20160.0.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "15cc8071fd4966a98274195f2996d2f4d3b007e009ef3d01df293f4c72a443a9";
+      sha256 = "2f8c29b87825339990fd20c8f4922cdb2507f29c5b20e120575cd61c103faaa6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/pa-IN/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pa-IN/Firefox%20160.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "de5bb58b409b87985953dad61e5f8598ab40b40fe53334eb7ed6cf362ee77d96";
+      sha256 = "3731476d48900fc4bff6b91405230694edf3ac14b41e99c06017e05c85c08af3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/pl/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pl/Firefox%20160.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "a4f73cbd11941ff2dc2bcab41afa099f33a7f43cc636c726fc49468fb2aab6ee";
+      sha256 = "f36019f8398a084dee807e2b5749b2d1a2b8796da8c236c249ec50083d8df43b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/pt-BR/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pt-BR/Firefox%20160.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "d8c946cf21184df30ae5e6ac1d29f36374b83bb7a3c4f46abe27f2cdd31f461e";
+      sha256 = "728054a2faa1e30ef5f2276dae5bf67aabf408a89b32e1a21662e30be8d650ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/pt-PT/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/pt-PT/Firefox%20160.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "68390e619f1aa5b30182294a01790e9e2f71690c7b6c342807bbf828a46071f8";
+      sha256 = "577ad676ed7aac76e14e4781e6786172228c134db2c7044d2e8391f8df2677f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/rm/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/rm/Firefox%20160.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "af84efe57f4ff85af845daff1ff7556ac04656ada317aafe94769e496b36b6fb";
+      sha256 = "8c0e9314a77b75f9eaa8baff2f7909325d1a9340dd63515471c0b578a986c925";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ro/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ro/Firefox%20160.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "be68e08076b4b1de075c3271b25dbdd9bad980e4fbaa89334487ab40576b3c93";
+      sha256 = "bc1f6404436eee79a6e8b11cfc1b4ad0634c669d9f87f15b9a3f433cc44fa54a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ru/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ru/Firefox%20160.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "477c2e26a30f20ce3a5b1c445b70c16343d9f10989ff66d0a933301ae5df81f4";
+      sha256 = "847afaeb50da7d07bf323ed5b16dd598ff8399a180041b3fc8b2cccb6b621045";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sat/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sat/Firefox%20160.0.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "e3a58ae8ef3c105d2f7ddb559783cc94828c9aa72ceec06987fb25596c4a0121";
+      sha256 = "8096787432e77680e512774353e99ef168c1ffc60c8efacb0a0ea76250291179";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sc/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sc/Firefox%20160.0.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "5cd7864d410b60a371456fd8f5a0869622eddcc755f7eaa881cf8d79d94f6be8";
+      sha256 = "a9b677edc3724cc1e344178d603cfefcdc68f6964074db8a0177ea74fd877157";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sco/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sco/Firefox%20160.0.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "d95adfd34a6c4fa0a9388902ddcac71fcd5b4f5b643309c4074555875491febd";
+      sha256 = "21720de60646a354013ed7f5870280c9666ac6221a46bc7e9ebc7e56d0aec191";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/si/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/si/Firefox%20160.0.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "0e3ba3d55c42c8b2e83da622a8004e32378109de5f6ac6b8cf22928f1a3ce828";
+      sha256 = "7098c36f0c1afe05383cc646d729e6329c4e2c7f01ca296e4f3410516cfe2780";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sk/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sk/Firefox%20160.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "9394628eb2f5fac00f6e2020bb80fe0ba849bbd558ff684f2582339992d05840";
+      sha256 = "140ebfc72323fc1ac39376a12886cc1c36386dae9f0d938ddb10057b30c5997a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/skr/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/skr/Firefox%20160.0.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "4a33823aecaa961d30b97c1674920c57965f0156f5a0073de7d571e8b99b1e92";
+      sha256 = "9d04fe77d11a36d6314635152b277d57267242912a648c34f4417d0195203b7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sl/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sl/Firefox%20160.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "0cb0458e36655a5f4e22765d0bdd77e310f7bb5fa4335984c8244f64eb430d2a";
+      sha256 = "a48a3cfbb46fc109d4f0961d714c48d8ae3dc0d9e0ffb3d6f953f46ba8fdb0f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/son/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/son/Firefox%20160.0.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "2b39b5dc8581a6e325f8116496251566b8c4f8baa560b4eae443dd11222eb0a5";
+      sha256 = "56110c4cc25701d49bbed891f7d40033985d879b5b6e7003940e18c5d23b4cd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sq/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sq/Firefox%20160.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "5b36766af777e863f5ce3e7faf5b235254cfd7f241a99a6ba75320eaef1022ff";
+      sha256 = "effc2b74e53ba58dd2f59e49c2585e0c02477f64ec1e3bdfd83f9c6422146a4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sr/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sr/Firefox%20160.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "52a7dac610f1a5b8877ba1b594d920031c91b987f5526b4dfe3de67ff21878ff";
+      sha256 = "5925dabfbabd502d83bd1db066e7ae6095229073312a0d75c0fb117ff52652cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/sv-SE/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/sv-SE/Firefox%20160.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "f3cb3650074eaf8a01be94cfb7b8fa2dcd800b625831fd3e68f4a315382a9fb2";
+      sha256 = "f3f2960a45b015c374344fda3f67b172f27c687705434ff198b1c6ee8eefb5f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/szl/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/szl/Firefox%20160.0.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "30100f923a1216c26b5a36eb80d0640abad09aaa329cde7426a7fec98beb314b";
+      sha256 = "78a9ba3810f68c3ae2f889799732419eef146b5ceb96c1b31b51d194ad08eb7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ta/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ta/Firefox%20160.0.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "82f08e2f4ca1efcbe93646a7378e88a05d918fca56caa2c0918bac15aecf055b";
+      sha256 = "d7a22ee89a562e52ca80ca9d3e35a4a79f22a70a47f6b82542c41d6ac31aef76";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/te/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/te/Firefox%20160.0.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "fb50bc818a9f15aab67694a3c61c499c075d03e84525b2f12418f566d7f60141";
+      sha256 = "43989cfbb86b15cd28e72e3f438776a87967c8d88614e92f5a4798b4f720a374";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/tg/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/tg/Firefox%20160.0.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "95771a37b044d1ece79ce9d358330c812e660d26f341352c9723de8742460829";
+      sha256 = "192f4a921a799715e3ddce6d780eab89039b4a639d59f9d9d2f9ed62589f7c0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/th/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/th/Firefox%20160.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "6ce6364ff099d2e488c1492240ea79ca06695c00dd1f42c3019e3b5c4f9fac98";
+      sha256 = "bc30ca4813dfe2082a9ff73ebfe7794824a39a908fbcd30f7f85f71cd3048bc2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/tl/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/tl/Firefox%20160.0.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "353ba2491d1f15375afb5515e69ef0fdfa5fd6dd74c33956b7591f386a825043";
+      sha256 = "ca2b9cf1fb1dc6f97a1a8fd09f124307997b06ab9ebdc23a340202fd73bc35c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/tr/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/tr/Firefox%20160.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "55b663f082ad5126497f3e56cddffd9c8199f11cbd530091b512fd50897c75d3";
+      sha256 = "ac28f890c7aa2f8d66ab30e54d9683bc500645eec94162c687728e9b054adc80";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/trs/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/trs/Firefox%20160.0.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "85a2a4c3e20cd2e5b9ebc24880b0b3ea1cc6c59c1b6f529e91357b282612a041";
+      sha256 = "ece1bb0f2a48c28838a9d0f515760407d32c082f3f29630c92fc49039b51fa77";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/uk/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/uk/Firefox%20160.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "d1aa66b29fa258198a1751760cf154896dc807f3770f5c6aa88c5d5e1464d7e3";
+      sha256 = "c28bfa39daee6bfebe833e46c769a097b1714c7b2d7a0e502eec94378add2866";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/ur/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/ur/Firefox%20160.0.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "5681b0a5745ba5f46c753214ecf3f0f021f10ac2e56b71d8bb85e7ef0de389bf";
+      sha256 = "029daa2b3d9e42776fd976a6c98c80d77e5be10e9413150a263861071741ba5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/uz/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/uz/Firefox%20160.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "c8958aebaca97ace413562ce088846bd71623a1c19a54279e5bd8b143a5df919";
+      sha256 = "81220186e94844a393c9ca97b21869f37b33084d071bc797261292c66bb2550d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/vi/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/vi/Firefox%20160.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "678102abb10c939de8706112e2896a38ecf47b9ce8093ae099852026d9be894a";
+      sha256 = "9728788e54a4b7f675347cfc0a75cbc3dee450e4a40985e6cad2fc08c3f81521";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/xh/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/xh/Firefox%20160.0.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "f2a7d0dfa8ac36a7fb9a1bd1cdfd4cccce7516d0b32988e68c126072d72ecf6d";
+      sha256 = "d70acd004529fb6fa124cc3ae5201bd9643a4c95885c53f0d5637f674c67494c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/zh-CN/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/zh-CN/Firefox%20160.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "c8f1ca6f551522cd81a9a59da7fa33febdaac94f4d20bfac26403aa5ae65af12";
+      sha256 = "067dd62cf7dd356776aa405a341f7e4fc3d5cab68f7fe4222c9cbb9d87b827bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/159.0.1/mac/zh-TW/Firefox%20159.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/160.0/mac/zh-TW/Firefox%20160.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "91e131c736b047b294859f41d5cc1c0a8dca31fdfa6d68baf91f8689d3ae658e";
+      sha256 = "06b07c397b76397c9c877f6c00b19a4f45ee8429abd86c05d511fb11376fede9";
     }
   ];
 }
