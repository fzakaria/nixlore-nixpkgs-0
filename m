From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-bin-unwrapped: 156.0 -> 156.0.1
Date: Thu, 24 Sep 2026 20:11:43 +0000
Message-ID: <566616.patch.7b30fbf3b107@nixpkgs.nixlore.dev>
In-Reply-To: <566616@nixpkgs.nixlore.dev>
References: <566616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566616/commits/7b30fbf3b107608c123a77d3218b0d2655cff2b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/156.0.1/releasenotes/
(cherry picked from commit e1d3edc72bb14574dd71639fccbf37b7638763db)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index d7c5e0d4d6a5..eaeef3dc23a1 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "156.0";
+  version = "156.0.1";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ach/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ach/firefox-156.0.1.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "6776d58c6883263423a558ece82e5c5c1f508c9a0aaf60193f3498e5af2ff3c7";
+      sha256 = "bc28913fab1ba49817a572a2025377c035390686f7ad71a885129ed439ca67fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/af/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/af/firefox-156.0.1.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "872ea5ef974768bb65de878b8249bb1021dfd13cb974ec213f702d8f755360a0";
+      sha256 = "061523d1805586d9055948e2e66c00cc703217791d4d90e16130d56e550c9cd3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/an/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/an/firefox-156.0.1.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "76e82f61aa73910ba07546c950496d96a6f352a8c527eda384c8b4b3cefb884d";
+      sha256 = "6aaa0b4b0912f6d83422ddccf866ec4e2dff9af97ccc982db55ed7799ff617f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ar/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ar/firefox-156.0.1.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "8d846af060e4b8d49ed9a17d0e69c117e5816744df41354b7dbd05e2d713e058";
+      sha256 = "18d460324228e445b3a38af51b4f71c216d6bc688a660237b574f2b4e119482c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ast/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ast/firefox-156.0.1.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "fec69bdd48ac51b31ad427e495f8ea2c64dd4cddb047495a60bf761d2336b1e2";
+      sha256 = "09668a693a71bf2d00d420649f11c6eb46a5a61fc7670b20e8f235712df47065";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/az/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/az/firefox-156.0.1.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "8e637789e47ccd2f91cc2fb8955b1718734b3566f0fb834c6bf827294ee56971";
+      sha256 = "9b13ba3c82fda215e803d8bf5c1068960f63601af3f5e5d3c87846cd3218c2e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/be/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/be/firefox-156.0.1.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "2f2a50b6aa1647933d312f78a5c108ea87284d528b53c5ea7c12f68518f2ae0c";
+      sha256 = "d48611af2ff211207bd06db821c4859f48513db94f63ae0b9f39ae01638251f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/bg/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/bg/firefox-156.0.1.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "af5a558ba2dc460bf1c3e797a9da1db2449c8367899fef6070d9a87323b002fd";
+      sha256 = "8a7fa7ceba42e8ef21441dba87a33c13f37bcb34209cdab986971f6e4e5db7ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/bn/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/bn/firefox-156.0.1.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "3b308eea6a21ee23ae074b8ba897d4f47416b132253760453ec504aec9dfb370";
+      sha256 = "85a7fc72a99895401031ab5e9b1a09ec356179b0503c8caf0cbcbbe5f5050742";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/br/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/br/firefox-156.0.1.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "aaaf16a6a7b095de19b539e51ebee5737176be74e82b47f702c0d48da386edd0";
+      sha256 = "ec2b139cb880702b525740bb45785d528a0d5a735586991d720ee5a52519b034";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/bs/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/bs/firefox-156.0.1.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "1e8ab2f332cb9f8eaa45a8fb45adec2076253884423c628e727cb166cec6edc5";
+      sha256 = "ce3ea53be5f073b59803eb9ca21d8a7fec0193c63b71bcc3cb97f6c5876e12c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ca-valencia/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ca-valencia/firefox-156.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "fff249c2482869100d5b262c39c1a400589cf570c2db41f767e843a6f9fc9956";
+      sha256 = "704389fccaac0b582fa80a7ae580c66b41b8cf6ced66cde729f338bb1cd6dc2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ca/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ca/firefox-156.0.1.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "0e3923ba34e2cca1cc5615cbdeb1fa4c5a32a21f8fffde8728a7136d96ebfac0";
+      sha256 = "c685c6c5564f8e010a29990ce80b93611f4d5f51a481518aa076331e27237d90";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/cak/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/cak/firefox-156.0.1.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "a2b61749612750aff501c5c4190fe393036e35cf8e7bdc37eca894ea505bc4f9";
+      sha256 = "4f838a1901b7303407a5956dc35b56c2478e213d9592b4d62c7a73e35a223f30";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/cs/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/cs/firefox-156.0.1.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "74b9dd8d9d326ea0568beec3e8c57091adc34060650d4f98e92bbe15a9612608";
+      sha256 = "578609b54de98b512ea2b8a477ddbae32ae0bea0fd0c7d64e33e11afe34b19f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/cy/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/cy/firefox-156.0.1.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "b727ec948aa30b1a52738b01f1fa318df7d2f183228a44a8c1938d4d69b099e0";
+      sha256 = "86e959ae0e4b20101be726e97ad6cce9771379ce8549e16543db548ad06e9c74";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/da/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/da/firefox-156.0.1.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "19262cc68d58470a20fe83f4f74feb33f34c3e141f66c937d051b164927c4b03";
+      sha256 = "9922557736c0b71a9d883acf85c1ce60aae6e77f88f3f4aec0f6a21ae74f2360";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/de/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/de/firefox-156.0.1.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "dd372487c0ad7af7814eb0c3e76482cd73f79ee143f4282b624fdfe7fc2ff636";
+      sha256 = "8ec1ee4db26d63fdbd45523d6d5b76947be7a6df5c7d842955cbc67c575cc67b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/dsb/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/dsb/firefox-156.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "cb0a150140ae9c9ef4602de6aae444f19417dc7477fbd663e6d6bda8eb2c112e";
+      sha256 = "c69277b7f9fcd005d4cb1117e72ac42a73ec73b3c2ec71a757074c165dd370be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/el/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/el/firefox-156.0.1.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "05122dd341275aaabaeda9706abc75960af7e72fafa92135c8cd6640bc4816c4";
+      sha256 = "5b5787b810d75007f2692e6e56b8140dc98284c399f54dac67094c2d8cb90677";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/en-CA/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/en-CA/firefox-156.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "3398d0f4baf9c98b74800bebfedcfd5bf9a019fa0e43e7dd6328af52da9b18a8";
+      sha256 = "da40da4a037ecff973136c425a45b8e698c5768544ff4d059ac0c28d77000e3a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/en-GB/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/en-GB/firefox-156.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "1bd38b077c0e54ed26df78c5ef17b40d492217d652348250369074c68c738845";
+      sha256 = "b26ec28a12680867737156a640e7a0c2b40555a20624cec4a05805ec93f3f1a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/en-US/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/en-US/firefox-156.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "1d44cd02351c307c3e19061ea2a4d18a30f236e6be862b94f2282564afdb0167";
+      sha256 = "7405c0487fa3e517c1e20e5aec0ed14014185dad6357d99a59b53f65acb10ed6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/eo/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/eo/firefox-156.0.1.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "bbe36efaf899533a395a2cd5f48ee16061cf821d40c578216b30ccccaee1d054";
+      sha256 = "33939a598377ce820ade83bbdbadffb44f3b77df83dddf2a9b7ec16f614c7c7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/es-AR/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-AR/firefox-156.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "a81df795c52933ec7c89bb184c458aff934ff9984efe99701ed2efc1656dfff9";
+      sha256 = "ef44b41a1ab75c8a5e17932b1d57c524cc392e46f620e7d6647470cd7f096a99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/es-CL/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-CL/firefox-156.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "e82ceea01439e7f5c74042e05f7425db68dff4e9fcf3c6a5db87d82794d7023c";
+      sha256 = "3050003eb208b0f6bc4c81bda41f3f40a4295c2cdb61ada57fa13e297d1cd738";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/es-ES/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-ES/firefox-156.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "9912953a85808175bdab00e51b359bf3d30c9cba632308782a0b2c3995ff1cba";
+      sha256 = "c385799cf12199f9d46cdf3aa4a67745d15967e66b43b505ccade6bd9c0ff08c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/es-MX/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-MX/firefox-156.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "b225bcc091a42cf6691c877e3ca3a7fff5931e2449ca83b7b209a8a652bd5cc9";
+      sha256 = "4dbdda659a7f4f5d5b47218b1dd4b9bf1dba402d8a3a7c49d8c3483c5162150a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/et/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/et/firefox-156.0.1.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "39cc37a331672a30c6335315f3ec9ebb0e4f644c0112459d9d428ae91808add6";
+      sha256 = "765a117b6500c88843afd545707677e30de98ba61700d9b633c9587142dab992";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/eu/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/eu/firefox-156.0.1.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "3f6c8fb64b7ff6b2e2f9bf408013a7c4be45917347789018c72e7e4d6a1a29ec";
+      sha256 = "c9ef89d52026f2c4fff16d39da21289bb9262a2f3d5bcce55ff6a68250728dc7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/fa/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fa/firefox-156.0.1.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "9b1fa94d9bc25fac03cb894f33da30c9296284453a9a506b583fc253d67ef2d9";
+      sha256 = "2cb946e45ad2a8a9e26f9934f9cf679cb2a8e5a2cde56ffa341fa971906aad23";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ff/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ff/firefox-156.0.1.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "00de70c6ae95562e7f883b4488e9546202da731acb84271750d3fa76202f35b9";
+      sha256 = "cdd6fabfd3e5663225e5fec8f60ad1a45b8dc1c671d2921f4d53eb035644bf42";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/fi/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fi/firefox-156.0.1.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "10acb7e71d5236517127b577e501a06d96bc250ee965d5e70418383117216bb5";
+      sha256 = "97976b952322a5c28d6eb40d888233a3d76506b700fc7078c38ffb9c699dfa97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/fr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fr/firefox-156.0.1.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "a582d2d902edabe5cc2703d624a89e99143b4856cd8d6bd146db7bb2e1b68bab";
+      sha256 = "6730b064d411edb063d85eadf58edab4fa9682682f4f78aa59a2f74c8a671a98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/fur/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fur/firefox-156.0.1.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "7862245c08bf0ce682d0611b93495a6a2efa1c26d0082ff13c39f73f0aa6cbcf";
+      sha256 = "3722c2b725bd09e765fb7fd9787f53e8f180770f41993ce4ca90d5961a3f9b5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/fy-NL/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fy-NL/firefox-156.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "9cd7a372cb52c258a87dd98c4036f19f393f804a4748e1ab36ef5b157e933f67";
+      sha256 = "a50bb18a91790713e832c668775043eea83caaee8a411da4e6091851947e704c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ga-IE/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ga-IE/firefox-156.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "a0b6978e29f72454e39e9727ba36151658f68049582dab6ced724f007d9ac15b";
+      sha256 = "0d39e8de506b22eb0a4bb41920dd87c1d0707e939dbd70ac40ae7d3ed6f843b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/gd/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gd/firefox-156.0.1.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "3420349908dafe4cd98856ac7485af5d9e6c9f0cfc1f195d9cf4525ab626f5ae";
+      sha256 = "018ff7ed9584bae9630a6d01a84edf002851b644a50cea70278af47711d3c945";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/gl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gl/firefox-156.0.1.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "39ad7f1faac5f0957b12c27172c209a589751ceeab2b72048b3ccf8689252211";
+      sha256 = "56df8e22bfef460a0280d71153d3cca60069ac50dde3f6b8599c660e725ce5a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/gn/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gn/firefox-156.0.1.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "ccc3c4fc6ad5583f98d07cfbd5207865601884484513478bb1b65f130db912f1";
+      sha256 = "bc0179f44b640dbd3961c3017d6ad0659d642484a1c1504b1b54d259b2a02858";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/gu-IN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gu-IN/firefox-156.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "3b4209dbf9a4504988220888c3b2e5667eae1ee726ddaf277c241ed5726c878b";
+      sha256 = "42d66ba387189c853bd613e531a02645ac132af3b4e84f90f31c4846c1849e58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/he/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/he/firefox-156.0.1.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "787062a40bf60876b212d732dd7e5e38f28c7afc43cb94f09609f53edbf9d00c";
+      sha256 = "bd1954c565a8ff21c6a9ad5507a613f446f71d8caf9a0c33d54b0456a074f195";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/hi-IN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hi-IN/firefox-156.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "8038ac000a91d4bc75ac9cfff91a9b8fcf737dd78df7ddcff8ecd394abd81b4b";
+      sha256 = "52f068013ffc9c3deefdf95627948d3577a53dfa61eba740ed94fa93a0f36e20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/hr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hr/firefox-156.0.1.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "7be1fc8eaef0e96dc97b166e8c2cec6d01f8af5099cc648afd572114b8273262";
+      sha256 = "6cd9e438e10723f2654269b9b36922990e7a16b631ea75948df0601c704b2350";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/hsb/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hsb/firefox-156.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "db3a2fa4ded807cbd5b007efccd7c9003a9b7ed9bb7ee617a78df4c9ae3e7d34";
+      sha256 = "17284888b277121f5bba401859e64685caa56e206bf37446505a1fc63e561a6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/hu/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hu/firefox-156.0.1.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "635f6094b944223e77af76ca448ce3a92d5013f675f0375fde2e6bcea39a2189";
+      sha256 = "bb05a1e77f7b97d3cbebaec6457f121b0153a1813acbcbd1d712d920a0cea1da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/hy-AM/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hy-AM/firefox-156.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "363c464bc8432b3bcc2a1116cf19f121490242d1f8819e56a3e9cd506643f51b";
+      sha256 = "e648d9e5ff58ec341f741092951f26e364b5099e1635d2f9c93c8c9da24346a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ia/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ia/firefox-156.0.1.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "d6d5978ec14078ce3e75c688db571954e64ddbbe46e69ab8cdff10443a4cfdb9";
+      sha256 = "57d394ac63b25294e368c7af2455cdd5e9844c95e70ffa41b0c197e29c2d2708";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/id/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/id/firefox-156.0.1.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "653cf07424b6eb0592204d73893fb7d768d7f1fa8fd3a28893bc3ec317e86d9b";
+      sha256 = "299958cd298dd00477d1907aac7db569364c5420d8dc87fd4f414be44cb6cd87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/is/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/is/firefox-156.0.1.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "3fac8c10943a4d8b1c6ab2ff06687bcf6ab22159578f2ac0ea253c1aa17a7bf3";
+      sha256 = "e6ce6c8c1afa8fb153f5671462e7747ce412eb2bee105bea51c0e7eec84aaaa9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/it/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/it/firefox-156.0.1.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "12cfb04fc21e9f3e72941fe8ea1e17daf30a47232979bfbab1cb9240f89c4dbc";
+      sha256 = "fd4f8b9232b573d5320016d315dae4fd05f5698bc5b74889416d1a36e06909f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ja/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ja/firefox-156.0.1.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "3fd1b3840847d5ba37bd50390d5847a18ff34ac40ba34fcb646fcfcf175ed24e";
+      sha256 = "0009ce1678015a6c6bc8dd3377feb2d08e4a46e336b320b2c0616fbe12bbfde7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ka/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ka/firefox-156.0.1.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "655727b87ab6b0d074f072d9068c5feaf297bae7694f8f38a3cf86c8244697ea";
+      sha256 = "faed623c2bc36030666bbaa121501f0d57a06c5f350f6e03ad41fbc50c370f5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/kab/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/kab/firefox-156.0.1.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "8da6cc08d18d11bd080aa25ab4f8c535d2e62dcb1b81f32a8236c6ea4534d576";
+      sha256 = "991b733f58b7dd9215b761e70b52b2b887c19a93ebaef06877b9f9238e7597f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/kk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/kk/firefox-156.0.1.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "9a097901be4db0968a59f48dfc45d399399c08453d7b6606f17df921e7f54e27";
+      sha256 = "fb9fbaf3f2056046ad4567320134f34f25714a6811aec62661ebd9d019a84354";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/km/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/km/firefox-156.0.1.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "7418138dea060609858b3f0a876a548b2855731499478f100b2d817a6eb420de";
+      sha256 = "e41547e0ac0a5fbc988aeaf9d7b2cb9cd03ef25dd3c30d95da984aa2986580ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/kn/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/kn/firefox-156.0.1.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "4de95b992fd2f31ab27ce0a7c40b05f0a8175ad53c3f1174884d00dd4649fdd0";
+      sha256 = "3e4421ebc3600356781113cc7302e4d8367d3cef79ab71ead89bda6890f95547";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ko/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ko/firefox-156.0.1.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "f46f0c1cecebc65aa6b9533b7ef58871aa5e6e29cce8a90651ff154c08da6fd4";
+      sha256 = "847a650629955fb2b889be0f07ad8aad54b67622c8b2442e846eb71718881a3c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/lij/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/lij/firefox-156.0.1.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "7c74684ead85e7c4774ff08bf33b7614d5040d1f7f226174309bb472d30f6754";
+      sha256 = "48af33e96b9d80e050c4b948f349a974dfd4e65f43b9b318785a39db9d29bd8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/lt/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/lt/firefox-156.0.1.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "1c85c04fe4437f4efa8858d0263fc4b5cf7b87bdf2165f12a87009e5dd6c0a3a";
+      sha256 = "2ae8c7ab433965247f5c2cfcc7965bbf780348dd7f56a8caf0203dd32ff9afba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/lv/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/lv/firefox-156.0.1.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "28a0e159651a89bcad121dc68ff72a0a40dee330ee4ff9f3e2fc987a07685f41";
+      sha256 = "5ce969486f518bdb707fe793943dedc9b3e321eb998c212189b14ab41beec670";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/mk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/mk/firefox-156.0.1.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "b87005a9cb227f7b4c8e2de15dd887968428628625987ca18423903056670e6c";
+      sha256 = "1c62e41d5abbbf745368ba91304c93b312142cdafbc826c8e986e4219c635914";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/mr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/mr/firefox-156.0.1.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "f2b9c857fc6448bc968514e3b1ed168e2d2f6040222ca2547ffd8d7ef4558805";
+      sha256 = "b0c1185754669edf716fd2ecd960c4abbb2fdbc149629543b99e43a66c7360d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ms/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ms/firefox-156.0.1.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "2f0ad4a3fb3f856f5426c331ba14c481596fb3da0d43f721fc47a9eb6c1823ae";
+      sha256 = "121041039342c2e4d747591b7b79322071f4b084bc20f89d33cdbc6edb7cd13c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/my/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/my/firefox-156.0.1.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "5d42c39ae4e7247746a2d4cc79662719c94d0aaaa839adea738a263ee8d3a721";
+      sha256 = "2607093c8e5b8b257087f4ffebef549ee44cb5718e9c1b61a362b22aebb55442";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/nb-NO/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/nb-NO/firefox-156.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "70e7a53ceb6a20cbb068fb98a4cc8d31a2d6d6a0a708e07498ce9f4d824293da";
+      sha256 = "5088e0992fb2d0fe94f1be141929958aee1897abb4728a98328b28ab605c1cff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ne-NP/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ne-NP/firefox-156.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "23bbfb06abaf6997c952ecd27047d40f04b422690f9fd00913b06f3d69267b74";
+      sha256 = "fb79b3f8c200c479888b4f284e1c771ea387c25c3a66ddf4226dc6a26bb4c592";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/nl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/nl/firefox-156.0.1.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "8426c85c703286f446e30a3b04302bab0dd0d00eea2d6450edadb08a761b15bb";
+      sha256 = "71675bcc2bfdeac634b36b5e1c3105cdaf58586660805297d251a94f1cc6920e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/nn-NO/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/nn-NO/firefox-156.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "2b495f0ccf59089f6bace11eb630b352c022db4c93cbe6060a557134e36bde81";
+      sha256 = "e6a62be4c2b6fa2c337f27308b18cbc2f75c07fda764f758a753f2f43f653e41";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/oc/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/oc/firefox-156.0.1.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "7ca406d1677df6afb6d3820357a4ffb31ceb95ff51b142aaf69135ab471d13c5";
+      sha256 = "f9e0c7056bf9e346445e945bc0a9a16bba22595f5ea05dbd9cbb3240aa7e8dfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/pa-IN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pa-IN/firefox-156.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "0b16990d67a210957b22cf05ef1cb961637bc878f945d4bf5d47ca90688ead45";
+      sha256 = "27dd0830e3c57a26167e21886ba310ee3effc3c582a3f7db67965a9c3b9b6eb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/pl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pl/firefox-156.0.1.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "cbc01534bb2f0eed3224c8bcf3ef0e0c247ce9dc77c49c834c595fd430043f1c";
+      sha256 = "6b370c590e5269f40a15a17d1f74ffcb27c3887d94ff6b370b17fc42b959d868";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/pt-BR/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pt-BR/firefox-156.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "46783a625d8602330a5ac75e102d5ea1f3ed4586a01ba1fe346c7ef343e57dda";
+      sha256 = "d1cbabf849dde59933d95baa2ccfa4574b00f536cb84bb2c6277bd89f6b3d506";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/pt-PT/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pt-PT/firefox-156.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "8555baa7399d8e6e01613ac5c0089b5f46cf9810e396549652096617e048dd34";
+      sha256 = "283037aa5cfcbc44c4b4f7ad615f36a3da78f18dada4dadf4d8f303424f44dde";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/rm/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/rm/firefox-156.0.1.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "54618a6f2d13a13a4356781c8dddc590c4b825d7577353a1e9aaefaa9500483e";
+      sha256 = "8b9253f5bd8335d2e3fcdd032e222465080c88d034b691a29c0d68e359e73f78";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ro/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ro/firefox-156.0.1.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "c45fdd03a27ea94dbb96f50a684886896119d16b6214e25b6fccb18a306c2d55";
+      sha256 = "2f6b63c171002fb1a4f19931f5893477c6a8d23559c4d50b7f66ab2471bb3fe2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ru/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ru/firefox-156.0.1.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "a3bec39fcd0eb9d494f08f9530048bc83d43c28579751fc6f588322436aafe77";
+      sha256 = "4188bcae247ac5c821f7f30230b1e391520c3c16ee07b87f49425459c278f721";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sat/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sat/firefox-156.0.1.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "c594881d815ffc400382f2aad78618008990465ef366194aceb87107d67d1ed5";
+      sha256 = "421b981b06b7cfab976f408858c28defc1d5166981b184f5ce9c02769bc9c362";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sc/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sc/firefox-156.0.1.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "d46eeddc112f05ebdfd70f5f2f24a6f187c50b0754bcbb80bd98d2253e77f343";
+      sha256 = "ff27dc99e8d598d92a25bc0f9d60abddc2191110d94509b60c68de5935a3b4bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sco/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sco/firefox-156.0.1.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "19ce1c0337216ab91edae8b750c3535f5535a7c09366c05e7d2eb0bf8b5bac7b";
+      sha256 = "206bc979a39105e7d85190b71b82c7b0debbe4219030c4276a75ecf8f14c7f43";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/si/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/si/firefox-156.0.1.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "910c3fc51deee4d5b7401f9ad8deab76396ce184ad7325798f35607e380387ef";
+      sha256 = "d9767e001468682fd85134c32a83558f2f657a574ad03777e3c79e5b515f3cf3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sk/firefox-156.0.1.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "0a090229d38fcad51f2ba26b59937485779ebb4609cc1cd8c4000d8266ce73a0";
+      sha256 = "12f6733a410dbddbd5fab5f32ae4d1e675669c986c685d4566c8c50ad06136c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/skr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/skr/firefox-156.0.1.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "6bc8eadac28025ef2b6a567b545e22c82306ec421c5b7b27b682d313bbac0b1d";
+      sha256 = "f91d2ee2e86907445ffb9591156aea8e907b2932aa84bd61ea9e2bff76103441";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sl/firefox-156.0.1.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "2dd09c285808e13913713cbfb44eed2b82ac0e4efdd98434fb1f723f6d2963dd";
+      sha256 = "602e26d4ff1743371f002fac1a2ee845343fc7ba8bb20fb00484256adca973ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/son/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/son/firefox-156.0.1.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "70ab55fc90b2a084ea20b9ff982537831230bf1052686967ac6915ccf1460d91";
+      sha256 = "c6d63478dc63e8ca427b4264eb14714585476e802ffee3497dc5176fd3865368";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sq/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sq/firefox-156.0.1.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "061f2a60673425afc0f2a75ff50a4e79d9f0026af3bb815bcf2b9c33148cbeab";
+      sha256 = "ace9ee5fed5e4dd69000aec1d5c5331ad5a0aeb8cf69f9af0ac2a131ccf6e353";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sr/firefox-156.0.1.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "58da02da74a787b1e655eff9b9bb25ec166d79afb1d13fffe8dd19db633f0ff7";
+      sha256 = "e99d8b22113978a4e806107ca54a8e155a645046c6541f324282ca611f41dd13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/sv-SE/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sv-SE/firefox-156.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "621e71e9707bb15eb29e5b07051125d8a64773e0fb8d14f95f9d3944fd71b6a9";
+      sha256 = "c74ddb47e59b751b8d226b8b30dfa8bd25f29f6ab269abb930e13aa243ba8744";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/szl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/szl/firefox-156.0.1.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "0a77c37d6979a5de26fb0e56b7e2d7059774e981e0ec885925f1530affcb21f4";
+      sha256 = "94120501e0a75e5daae26f2322319d10987a43a765ea5681f5bc9070fdd91a6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ta/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ta/firefox-156.0.1.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "34d01177f67ff74bb6027ea646b073164a16d1f47057a45b43ee5efabe97fe75";
+      sha256 = "aa3b695c442a21b6bf2071244057059d828ea9e423261606f2ad4dbd5a3b2195";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/te/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/te/firefox-156.0.1.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "b08a5b835bf96b08d58b8047fe15efe020874468fbbc60c61f70190bf84566c4";
+      sha256 = "f102d74e7a602e5bbe7b268c8385c08634646be229121235335a64c3247279ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/tg/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/tg/firefox-156.0.1.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "8f8853a0eadc69d5bd3b0634b47d13357b308caec3b037bf2555461849ee21a3";
+      sha256 = "4a520a86921fb50781dbe3a3b349d82851831e8cc466602ed0e8829087f8e99a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/th/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/th/firefox-156.0.1.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "00cbbc3bbdadefe9573bd424916ca9e152f694d992aac3405a0d87da0478749a";
+      sha256 = "7f92deaac48c4a5e39cce72f3d1b8145aadf7910a08329331d40ee774dca697f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/tl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/tl/firefox-156.0.1.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "0f0e228fc897e81ba06dc84ee48212069a7db48f0257f08bb2d0a63925100268";
+      sha256 = "329441fe796cee0c0d84dee1e9a4bc512821fcdd0eac3d47e51ea1857d286730";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/tr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/tr/firefox-156.0.1.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "f0efd25d9835dc1492b615294d0d853ad8edb948aa5bcc7bb6283b1900735f18";
+      sha256 = "8056dc38e92873fe21045e98bed9ea29bd43bccd89f075bbd8d20e42eeccd448";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/trs/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/trs/firefox-156.0.1.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "0ddd28cefeaa962390b444be98b26d65f4a3a856f8c8027c399e436a93cf75b3";
+      sha256 = "1d1633b3ef49b530a6a0452e348c798ec426fa155b558ebdc84cc7ab5dcf39f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/uk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/uk/firefox-156.0.1.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "93d13518479db9dc92bcfdac4d1f5ea56e219eb6aa8c2ff33fb4c566598b6260";
+      sha256 = "6fb415cf25dd87f9e4e205011a8029e2c4845198781dbb1913c8915e9433fe5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/ur/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ur/firefox-156.0.1.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "cae1fe3eb1c6aae55b164bf72fc696412b76e1c898644759ec885166a6a07c7f";
+      sha256 = "4c52790a6ed0cea6a970ed9e1f84b8ff1afd44bb6bd807ca5f9ed3ee484567bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/uz/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/uz/firefox-156.0.1.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "f6b9f156817c31bf1d59f71677195847df357429ab569082b2b3c4a893d38e00";
+      sha256 = "6e882d2565b28497211f42f6f94a5b30aee64c36dd81d458272b59522b217844";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/vi/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/vi/firefox-156.0.1.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "539f18a07dd04caf023426cab2bddae30aaa7bcc1bc8d1b1661206ac79622c9e";
+      sha256 = "be233a6277da52b414e845e5d82fe042ae9bbad4b0bba04cdd7b5abcc3d139c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/xh/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/xh/firefox-156.0.1.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "83db7d17f2269429fbf83e614aed3b930868771fd2f5f54225fec1560f03a398";
+      sha256 = "5f48edaa89c3559859334bb82345736cf4fdf5635b43476aa94637d6f0f75e4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/zh-CN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/zh-CN/firefox-156.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "e03c425dee9afd6496fee8acf18899be473a1ae71183779577d68bb1eca8e720";
+      sha256 = "2f7d52746cf96069cdb57e0f51dbb0e008c925c4b91b9338e99a85e51eee2e49";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-x86_64/zh-TW/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/zh-TW/firefox-156.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "a07d30fbfe404ee103470e69e10cf7fdd1dde4eebaba9939d7019c7f615386aa";
+      sha256 = "cca03d272038644a3aa94418718af54bcb7fd2c13a2ffb4d126e14155f0393a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ach/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ach/firefox-156.0.1.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "ebf0a0a7e7f2c0e6c805517ecf9954d0d0106e0498bc7c9cfb387133ba34aa67";
+      sha256 = "0cc55886071717f29d4bba57b6305d3c28612a1c9faa3784bc9b9d4e5de63d8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/af/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/af/firefox-156.0.1.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "5a22ed59072716a1a3eb7490d793a8116a988fb8aba4b914dce4eedad840b4ac";
+      sha256 = "f2bc92e63c8a869adca3b43176c7aedfa303ac716df060837afa6e9e99e2cf1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/an/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/an/firefox-156.0.1.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "7397f773174f19be62497a8bbe57ef4fabbb0748cbc1f1e9348a80e9358c28db";
+      sha256 = "f3c394d2807413cb5d08f76610b09e6f5f22ae266a997357c8ad0457a78d37a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ar/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ar/firefox-156.0.1.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "ae82883c6db07397d9efd52322b61c401eb694d199524004705c27147e4b56d4";
+      sha256 = "25873406973a34774b44654a3f453b9c1c39661ba2361e883cba8f7b485bd908";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ast/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ast/firefox-156.0.1.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "1ab1d3ecd8bfbdf279b8efd647971f961bd6c90bf2ff66468715f4254505022e";
+      sha256 = "c14a709982e8d3b88f4a5d165c5423a08571ca25c20f7c0933eeabd4959e26a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/az/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/az/firefox-156.0.1.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "97660596051305d4c8fa5516589dc5508b4356bd8cba4ad8422ae15eeddd0820";
+      sha256 = "cad1616eb25680a6f1849ed63d827f01acda0ce1fcd136539e25379b37d52b58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/be/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/be/firefox-156.0.1.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "fd483749376623f79758ff9044320dc4d7f3aea601cdcd633119f90d34160968";
+      sha256 = "76a9e443c58a63e53fb7cb0377d2f9771578e001f1b0dbd03d2f5eaa0ca76c44";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/bg/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/bg/firefox-156.0.1.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "6797c4aae139e4526c5bac996f2d111679dc2993d9c192dd61bdecbffa103932";
+      sha256 = "f52c30bf1541ba413ae7bcef3ba499b730ce8664316cfabd24073544a4dffcd0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/bn/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/bn/firefox-156.0.1.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "2187e5c3ea63221253110cbac3393b29f178e1abc66d2e29990b9c53e9caf61b";
+      sha256 = "ee7822f039406efc444091ff4cd116e0cff1ba186e781561bdf9fafad94e19ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/br/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/br/firefox-156.0.1.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "d2a125deed8531ee4c01b5ad8b431aa98839078e3d905926d9243972fa64d6ad";
+      sha256 = "6d100fc9c5dda405bdf1eff6762681ec1b3eb936b9df4fda817dd2b543354ac9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/bs/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/bs/firefox-156.0.1.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "bad89e94b3a4a869433c3cbfbe5121cc36de84ca7ea8b81213b4c06f41cd714b";
+      sha256 = "942d1aecd0f25f2ee681c29c9f2a306f679dcbe217754dbdfdeb0dce412ce1e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ca-valencia/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ca-valencia/firefox-156.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "15c8eb745c85d639e91abab21e06b411bd421d4253bd5efe6bb5c31a2a652213";
+      sha256 = "763ea81fe08aa913e92a4418b21fb4d858b1d80a7086ca04ce94a3bd8a216bc6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ca/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ca/firefox-156.0.1.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "f902b7c972b24f8d44dda867385b380404e15850822d22516b92a6cdca0107f6";
+      sha256 = "6094b006ba6452484911da299d89b3e41a17df216566c6142673f604c28c0313";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/cak/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/cak/firefox-156.0.1.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "9823d0c61762320ab541eecc622bf99d0e0a5fe0768dc1a9f815e78abd6541b5";
+      sha256 = "521fa3a51cbb04837fee3c2179ebf80e82e57bebb8fe96c12ebabee86dcb6dcf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/cs/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/cs/firefox-156.0.1.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "94e208d71acda6e7c5ca78d86ca8bc0a1f137fda9f69f22c3ce6b05b3d16ca21";
+      sha256 = "2ebac1c5182aa82dc34b998c142d359eb9f3443e1002541cec99fb8cd8e2b71c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/cy/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/cy/firefox-156.0.1.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "f7ebc21975d031d999aea84d8145ebdb6b53436564e807adc37d10ef9cad687f";
+      sha256 = "ca8877268ebf72e9be14a7d777471865123f0966c35ad8f69c25822ea41adc69";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/da/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/da/firefox-156.0.1.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "8670a772dc928086aeffb3a2cc2bc872d591d73412137f9ceccb3a99e54a2028";
+      sha256 = "c5a8d101b95e409a6a4de92bac37175f108bdde10f97a60a82179b3b1bed39b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/de/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/de/firefox-156.0.1.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "5228c5f011066d82fd31d9d9993faf80fc1643670f70332eb5fb52aee0ebe496";
+      sha256 = "63d4949b03734f0fe0273ef3dce31d5a0089e234567dc67eae6c7f06bf532d77";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/dsb/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/dsb/firefox-156.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "76dd3de942f2ffd88a0e5f19cd5872be20f9cc9452e89fb1ac491baa10fdc199";
+      sha256 = "7693af6fb385cdecef4385186dfaad020d42fb57642e63093daaca84e4780a3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/el/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/el/firefox-156.0.1.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "a4e193b4aeb47972233a070c12aae941cdbaba38768a6e5709b407bed38cb265";
+      sha256 = "fd7aa6f729357d87560f7a7472c7e05e9d58ebc8cc66730a078b6ad7dba8d860";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/en-CA/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/en-CA/firefox-156.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "3c33bf42ce71d42ca3d2e507bd6c839325a8a5f20b28fbf451665bffc6f885f6";
+      sha256 = "7d85a46fea135b73a634ffbfb57b6390e2a74c9e63a2e8d905c3946aafd32c34";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/en-GB/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/en-GB/firefox-156.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "4a1d5a2054b196c90fd3d80b6a1b9fb4a8471c08a462439d38451e7fb749a67b";
+      sha256 = "e2df1769ba5af8ce438bc079c55343783d7089ced007e9e3dcb0e81899a89fb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/en-US/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/en-US/firefox-156.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "7dd9425eafa0decf61c0f6bc56dc71cba84595495dc01395d3eea38a18aaf710";
+      sha256 = "ab705ced251327e99e71493ca55698c9b7c07c5eb219ff2bfd3fe497a6b0f78c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/eo/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/eo/firefox-156.0.1.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "f764053edf5c0cf3674362104cbff31f2f74262d3e54df51458e07c3ad5d9847";
+      sha256 = "783d7738d1648bcac1621e663d9cf1092bac5ec33e103092d0df4bc79c98dfd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/es-AR/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-AR/firefox-156.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "6688ab142157171c25b8ea998b4f0eec6877abf0e07686b4ad10f0083639a73d";
+      sha256 = "d830a4722b0986ba2c953b5b73bd9d7c42ded8f05ce355b60d84271301c149c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/es-CL/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-CL/firefox-156.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "81371e710eb495db5ba5315af4c2ce09aa6f68fe820594b64d4870421e98c1ee";
+      sha256 = "9ab6d21efb5ff35a1e2fea05168b2c11775d2c9ec5bcd5bef4e064fbf1d2db15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/es-ES/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-ES/firefox-156.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "702792bf7a078cf0813ae89c8cf03c06a59d96afca9d033877d83f43cd6ff2ff";
+      sha256 = "9aa87c16c35d21246e89f31c285758004de31ba1202917769d8777e349ff1c97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/es-MX/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-MX/firefox-156.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "c6259884858e3885d7f38ef69f23d1cef7d72dce3522dbb3e62e18ba16ba3d20";
+      sha256 = "2dde303d5d00ecfb146fcbe5544be25a44017d0b4bd0d565d573c0d6e150c1ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/et/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/et/firefox-156.0.1.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "14bbf5819d475a94c23f2dcd5cb195755a53d043b4f45932227662cfc99bf0ef";
+      sha256 = "c8e9d0794c72d6474a5a8808e4d338c50d2806837c85e5435c61e5670e48bc0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/eu/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/eu/firefox-156.0.1.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "4f3c98311c82023553fb5f2b7c8212174d9a4d6b19b8ab65fe0e26fe8f09c855";
+      sha256 = "67c45f90fb22a403533130443508b82ad6d5921cc3a37840c76aadb0128fcd82";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/fa/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fa/firefox-156.0.1.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "bcf654e673f0b10e4fe785e5ee883d16d27ed9bd5d0e7095e16c46849cfeb92b";
+      sha256 = "6b04fca1b9d355582bd248ceb60684c97736cf9efd54d285fcfef79a9cab0d0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ff/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ff/firefox-156.0.1.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "1d8e40a209c020013df3dccbfc6f4eb17dfca950efbead703c7bb69505da5d16";
+      sha256 = "cd47ff169b1ff15cbc138a9e3c286000cafe7c681fd3ae5311f0f4b2d8e1f967";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/fi/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fi/firefox-156.0.1.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "3e79260a47fec6db6381b5c13cec280a65ab6cf24d2f40effb7bde28788b8afa";
+      sha256 = "8b555e3eebf534aa535f8225d8f2d1564eef895e6385b5d70d717bfce62b90d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/fr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fr/firefox-156.0.1.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "d061082f8305933ec1e53ae380277c5933a488817a1ed4e2339c4a7969f3b880";
+      sha256 = "ab95c1e4bf61821e7e620002b31fdae537a374b9cc36267b2f02a44555db9f96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/fur/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fur/firefox-156.0.1.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "9dd9f829ec2eb2764f5bb9c3f6e0741c6949e1d7099bf9bf49a03a19c38756f9";
+      sha256 = "be76bba530bb379309bf57751c6a4350bc2dbdaf0ab87134bdd3cd60c97e0376";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/fy-NL/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fy-NL/firefox-156.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "9809c13c69a0e81787ca963333dc222220f0e6ab887e41db580dfb1f9bc6e1bf";
+      sha256 = "ab10f3f72ebc55b25a8abdd603b91c457584ecf482033c76c5c422c1a3d1968f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ga-IE/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ga-IE/firefox-156.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "35a88894e620133f8e1d44d9a1477843a402dcb40aacfbfc9853ef37f0322101";
+      sha256 = "bba5baf3e03b0ed8886afb63da27f2f01989095447778ed4a860a48ce5aec14d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/gd/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gd/firefox-156.0.1.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "163357caa6ad1db3a7c9234be182f446334a99f26c68d0c0fe394977b013634e";
+      sha256 = "79d1fe58c370d0d7ae6983d83803745da225ff1d7a0583888466d5cbf06b3a3c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/gl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gl/firefox-156.0.1.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "69de9545ec5a345a942cb16bc417dededf7932dab231431605229d721f99390b";
+      sha256 = "041749dcf63c2cd1afbbc265d78697a1aa8ae45786f8419ea408d7356a963e05";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/gn/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gn/firefox-156.0.1.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "771c122d0caf41190cfc5a057b24f363cf97e3cefb16a1ce40ae47c95774f43e";
+      sha256 = "de48c90d121d0ae38c52dde4c9b7d54a114cd69bfa9db80fb7082b30098052fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/gu-IN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gu-IN/firefox-156.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "ef8ab225e518f6a8763386c045b03569ac56e2bba3e49fbf4496274b80357915";
+      sha256 = "fda4768678141b203fb4ebd3bc4128539cd50d6473cac12777665bcb55bc15a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/he/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/he/firefox-156.0.1.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "ed0aeba5ba8c81f254e3e85981903236a39e517adb53702ed87f8e4611fc4a21";
+      sha256 = "ae8fcd2b0a07bdb3de4361baf8ce50f55ce925f9e246979866fedee8afdd364a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/hi-IN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hi-IN/firefox-156.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "b8df2c319ce8c7f3b9fc789c1a28b1d723fda08e0464b3cc558f130910b29278";
+      sha256 = "6b51203df8bd71445c702de391d6401eb521b0e794d975b05a648d9cd43b5e0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/hr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hr/firefox-156.0.1.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "5a9d5512a36f4e8c7dfdedff541c769e5951f9d390eab9b367da8bca8a15520d";
+      sha256 = "56489ad6b6ea9a249e35160f997bff8b6fda058207c5b1b5e57e13c0e1270406";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/hsb/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hsb/firefox-156.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "79afc8c75a89adfeced82041904cbd62a334d989ded9fd8b6f3328646d35d864";
+      sha256 = "614f7628d1e7d35dd97551882d932d22b812fee383e34428d396c132768a852f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/hu/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hu/firefox-156.0.1.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "0da3cf5bcc1a830c7a52e5d6e52a2b7a3596e2048f71aa05d2a71e13b29b8a68";
+      sha256 = "34a2ae5968f5299ae4c31bf0c32a4a5bb59fb9fd77a4147a763c960ae44fb742";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/hy-AM/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hy-AM/firefox-156.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "bb0d1cb76a7a9882704bfb2ba623eeaf9db5c75ffe3f6612cc8ca1b0e6f5a3d4";
+      sha256 = "3af7a2cf7660b7eaee9607b8f50f59d287ad62ade8a4f9c245d1a89cef368d27";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ia/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ia/firefox-156.0.1.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "d829a9bcc08a8cc3d72086b6717b4d21a938f2d778f3bfed140de3ad384ba617";
+      sha256 = "8d8c60ce4ba8478963269ed68c94f441cfab6fb776e945b29635d45569a2f692";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/id/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/id/firefox-156.0.1.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "d6f2011d5fa8e02694f1fff3aa3d10435b8c2b298f99a8c41f58fa73aff1b0f5";
+      sha256 = "ce3f2bd2ea7f2e3986a49fe751d248adda1eaaac5c6b5ed23d140ae54cfff155";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/is/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/is/firefox-156.0.1.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "4c6aee9d2147ff87f3b13f8216d37df1a72cf3b7e14801879c0fe72d03b67dde";
+      sha256 = "141b1af102575b44425466616aaee62b4affce88e77d8ab27816376f22fda918";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/it/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/it/firefox-156.0.1.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "a1c3d5e9342dbe952130a504357655780469da2cb0f8c779a680b663ad794390";
+      sha256 = "75ca3452b55e280b9bbb71732ab4f847dad5d3ed6db55dbfcb4dc6a8334d5f4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ja/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ja/firefox-156.0.1.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "85b7f6df3ff5ca90ae95dfcaabce408b8a92f251328465542597e2d9420d6d20";
+      sha256 = "d810cfcd357ea7522b47b72377b3a97045185537317079d80a36ba3cf9e1c9da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ka/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ka/firefox-156.0.1.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "c8b056b877eded16f9e38aca5e3d7bed8546e1b08bb3380d6e0eb9ff50ab5b42";
+      sha256 = "6f27a4097a478cf7dde2d22ba50757e247eba92e36b4104f146dccec9e19ab44";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/kab/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/kab/firefox-156.0.1.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "2537824c01603be769c08b85e3e9a8e36e878d727151b0c3cb021ec5713ccbf9";
+      sha256 = "f01d62afbc0cb36e12fd5c57cd8138b9e153942c0180c3574eac62c67bd41d85";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/kk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/kk/firefox-156.0.1.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "75379897eff2de21b1e13f228ae78e97fed8a3589061acdd9e6fe11dd05f5ed8";
+      sha256 = "602b8e0e37e335e24ae42c30a49611789971fac1b1fe859824b29ffaeb004d64";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/km/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/km/firefox-156.0.1.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "04f22cda110c88e9b3245d820d58763b5bf0d52a9d776e6e1ed92bb80e840dcf";
+      sha256 = "58f2191dba9770fb7d687bb08edbdc4f68eb386ca57a4d82daeda755f3b0f945";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/kn/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/kn/firefox-156.0.1.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "bcf16ce1cacc0c4446ba3cdafaed0918fc5a06f0a072270fe0c82d56a0f4d058";
+      sha256 = "08d1ad9075b198ba504d0b34e98bc24d48101a401e9f9fda8faff39a9e9ca97b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ko/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ko/firefox-156.0.1.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "db6b671cbecf74fc244f4725e4da28c74274c89d57c42437024fb4e98f05c65f";
+      sha256 = "37b4fb3be57476a3bb4373e72c26092482597ba2afc6ed7bf69046434eff467f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/lij/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/lij/firefox-156.0.1.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "3c5955869d202b9979307e1c1ada1138fda3c54f9f50db14e8c3ce4ce1e18dce";
+      sha256 = "e6a36f53f95144e699a8a9f3dc737506029dbbae98897e59f4befb594b62124e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/lt/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/lt/firefox-156.0.1.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "d3372ca93d9c7a4abb3849065466c9ac978b2c0f7f1f5a716e60f39d929dcc36";
+      sha256 = "f4237fbe6c8398033895f85042448da3bc54d974cabd8ab9dd9be0a8a60275bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/lv/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/lv/firefox-156.0.1.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "2ffe34f87eb74f5230a9121231f052f4e094b4243b31f6373246789b74d2828e";
+      sha256 = "55073915e3e9de894ed92a1622a3b88c41b062222c2512ab58f5f9d9e5bc951b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/mk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/mk/firefox-156.0.1.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "a276533aa6ed9280c4a958a7c7170abf4d5b72abcdbe400526c0b0c2ffd8cc97";
+      sha256 = "fed592ee8169601a0284eda580b4af8902bc7061251cecaaa43e9d9485234207";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/mr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/mr/firefox-156.0.1.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "7f307b5acd58b5ebe4023171f5d3543eb1810d6dfa6d76eef9db2962b5ddda1b";
+      sha256 = "d606eb71050ef1fc600aa9ae2503c98306d2ec272cada39c3a5fee5b57ad02a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ms/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ms/firefox-156.0.1.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "e5b3092725bb026393029fb0cacd97d3706ad9306097506bcdb45a7eb4658fd8";
+      sha256 = "ffd0044c2a7437ea7844b12adb6dab6d80985ba8c9c1ddf1bd3255a8be698e87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/my/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/my/firefox-156.0.1.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "e393ea6efbb4d480f9fb0e9ea533ffc44949c9c0b00d2fa6a3968263d31d6992";
+      sha256 = "7f6b82aa110f29dbf773779caee5ec1598e97499530d16dce6e08e449d32c2b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/nb-NO/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/nb-NO/firefox-156.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "2b454c790cb40b31de9b87284a7aff55b7d554338261b8aef6e5b17cc73d7798";
+      sha256 = "a16d4f4fa432a6a51f6a070caa0c46b5fb3eb15e9b51a6d81d80de4ee4f7bd96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ne-NP/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ne-NP/firefox-156.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "3dd33b74b3fc92a432b65cd852d42a7e294faffb19cc7889e81396bf0abaae38";
+      sha256 = "3b70e1e1c0debcbdb63e2bffbd7372472909d5c5939997e0c13d18be4f5bdf52";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/nl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/nl/firefox-156.0.1.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "cca9136f904990e4794afdd19b91753efa4ece5aff1c377cdd9748a803eaa397";
+      sha256 = "d96bb48a8fa01af5c0cbf4e8af6e32d9244abc9f08a99d70f8889fb870ef1e7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/nn-NO/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/nn-NO/firefox-156.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "6e4f3f61398b1b56d6ab6459789db104c2914a3bb5d77f299f8afdef809ad896";
+      sha256 = "ac45020ec88a869c6b7fcebb3d8ac002240c6b21f85cb14b6c911dfa66ba41f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/oc/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/oc/firefox-156.0.1.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "7a6ef4ded3cb97e0d75c6818f6b37836e6ab5b8dd3d25a163618ec24546da859";
+      sha256 = "95d110f665278672d1ee2e3d810875f0791b1e2e5b44ea0608fa1399e5862673";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/pa-IN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pa-IN/firefox-156.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "2b3bb4ce89acaab478fe5bb9571c34b6b3495acdac12b1f4d68b4c8f99c862e6";
+      sha256 = "6b0c76b5793bb0763201b07fcf1b63a6139d646671540ad85b53772acf79de08";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/pl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pl/firefox-156.0.1.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "eaca21b01a3b99154035ba41c8649dafd4ee9906ebdf921215e1ff98fbab995f";
+      sha256 = "70c3cebdbe6499e0c4cdd9c17baf971e8868297aeefca6070370b41e1903eb9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/pt-BR/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pt-BR/firefox-156.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "c6d7f93619836de8e10f11d9a5fcf1a71df5f513babcbcee93bfe36bca9f0f5b";
+      sha256 = "0c8a7c2d86ceed12520be16d180b86500dc07749c83bd71912e75747bdfed37c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/pt-PT/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pt-PT/firefox-156.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "c54630d6ba59c5f970a2cad849af36331c944233a91d15b9ca1b45e7d35e0f4e";
+      sha256 = "e37f5faad8cedf35308fa39cb1df676e0d7e40b5c3ac2227cb75ac7b33a50c12";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/rm/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/rm/firefox-156.0.1.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "f692a6dc2d0182482e136b0c5cc9c21620f024bb2edf79bcb37404af2fa7b155";
+      sha256 = "9e9110f3e8b86a33016042b028a7a68f7489a6dee94e20e0ef15df77bbda5f33";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ro/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ro/firefox-156.0.1.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "c5bdf6f73a627340099827dcd1c2f26fee3c93275ed86ac1c373b36015f16edc";
+      sha256 = "2bcafb61ecdc15a08634e5f46db8e5c9102e27a8909dc0dbb3f972528b5b2bfe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ru/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ru/firefox-156.0.1.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "43fede1b837a136f3bece55757e6aa1eabe044c75592ee855814efc56221ba9f";
+      sha256 = "902147db4e3961877cf37ac36b9712b692e087864f9af6ed2aeace1f75d555f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sat/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sat/firefox-156.0.1.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "0f1b523eb55be600fc26bcc17eea6b72dcbc80230c15f737ee091ae544866403";
+      sha256 = "12ee23df157fcc8d4ece7c4708effb54612f30e564df26ab88e4171404b1e4e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sc/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sc/firefox-156.0.1.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "f1a45496353ddc1823c7f0d4a0763406f89177578a28abd254a61f0fdd24152f";
+      sha256 = "2146b1fb861134cf8565e7576ca04bc5c4de134bc06a5afcb1543bfc3b5eec0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sco/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sco/firefox-156.0.1.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "8f11dd17834fcf937f19dad5f7696cab42cfaa2d0b259e8cb2d3117b8998ccc4";
+      sha256 = "a61824d789f0e541122df609efc079a3a76115c488ed3f19d5d43df6d69cbd47";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/si/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/si/firefox-156.0.1.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "ae16f10d968baf4e168642b74cc7f7c32bf718a12de9b7b6536b45e73ca03e61";
+      sha256 = "80896c10e9ec9dfbf6cd64432a1e47427cabdfe8b3ef837b818c0cdbd196d019";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sk/firefox-156.0.1.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "a1cf6b490c20cd6372f3ab582f60ab6bb0b79f49f3bfc7058a8c9ce5b37f4883";
+      sha256 = "0e516d69b9349eda310fb82681048161c3c2e93bd2663f35c6512cc05b2f1bec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/skr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/skr/firefox-156.0.1.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "642715fc501a9fa1ea5a332d65b293fa84beb0074ce6bac9bbbcefead10613f3";
+      sha256 = "620a1fc5977b47e3b031841a000a8ac444307622a471cf02a11a202f19bf3818";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sl/firefox-156.0.1.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "4ed1408eaae68bf1f00e5d280cc15671d6bea894039e98d0663455485ae5b69b";
+      sha256 = "983b29252ab311abb540e8137588b4afcc188d7b75004a45af0dea48ca633409";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/son/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/son/firefox-156.0.1.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "1151e7f9cc0856530a5e415d3e3cf8df9ec26554a050d941c3b06af783ed8145";
+      sha256 = "5aee03d62cc08ddddc1489a2c1a5c7f44eb4a46557dfc03271da1586271493fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sq/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sq/firefox-156.0.1.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "47de800a47438b10785a0a3f39ff6b505473685d66ba9f829f38ddf18c4538d3";
+      sha256 = "d5683c217c723fa2ac357ebcebb8749013ebc4f20dc6bffe4e4d318b0cd017ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sr/firefox-156.0.1.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "99b2f6e3f472595026dc7d0b5a70e21200010a48c7e26edd633eb4c30a0c0fca";
+      sha256 = "07d8bcb4a808661cd0055c1645bf177e90bbe438bab390a749d833516fe4b820";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/sv-SE/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sv-SE/firefox-156.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "ff67a8ae9eb74d55f4a1c52c483ae9d1f9f6462d3440beed00341138db79629c";
+      sha256 = "6589559cff151c176b67f0e4eddc5e9d2fb900cdfe2aae250a605df93d76872a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/szl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/szl/firefox-156.0.1.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "b2c103e29085d32fafd21b1bc0990701f770b23699bae445d42a6be2aaf122db";
+      sha256 = "f19ed487b5d7f3265130d4e57745eb085ed2ec2a678ed9ea43736aa9e1596942";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ta/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ta/firefox-156.0.1.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "0b0249c5b392e4e527bf76bafe4edccb31fef57048f82f7732228791975f81d9";
+      sha256 = "a752a40e4c99fd37f2874d64752981074a7e77c7bf468831ad6bfd9387a93536";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/te/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/te/firefox-156.0.1.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "e267215a8de232b799b2ae7c892382c1bfa0c97a6deb7d45c6f6eef9dd0af9da";
+      sha256 = "c7055eda1a81bf0cfd35bf12625d09c8933c2300fa4c6a8febf979ab832f1ac2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/tg/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/tg/firefox-156.0.1.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "07c1ce432f27c26b7dd040cec5d36d9207d17d68efdc4f4d38c2022d47cf9b9a";
+      sha256 = "a972030563497c533737d529c0b87e48dd5577f3c3ab94acf9dd167502c07cbc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/th/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/th/firefox-156.0.1.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "01df96e5573a6dbf18a29314560a08a2e789e02ccc289b13395cdf2feaaf3b4c";
+      sha256 = "4c094a957ad1899f8daca6e30d6d62d6ac03ed68342e440bc4a2cacea1f0f1a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/tl/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/tl/firefox-156.0.1.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "96b6e0431056640e350b92a625652abb2c856cc7cd9c6e9af9ec9cb59065e0ac";
+      sha256 = "e198f6b760481a5d82527a1a778c59404a316f80c5a49c6afe3ee9d9fc272c06";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/tr/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/tr/firefox-156.0.1.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "3dd39eaea09f9dab22df805d8efd741376de7a5d09b08d207010584eb474c699";
+      sha256 = "f966f210dab1b36d04f7fa797424c0a5b41418dc27a5535267c09d2284de8e7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/trs/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/trs/firefox-156.0.1.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "b66cdb2984ee6d49fbbaa5d3e23cb953c5641f68cf2e6422aa44feaaf21cdfd1";
+      sha256 = "c9693d417f39042b233e110c4fa3cbb53007040301ec80fc2a5cecbb8c906b0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/uk/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/uk/firefox-156.0.1.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "b78431d73702e5e0da7c0e4b38c6792a79bf9bc0cf271045ab8958884f36bdf4";
+      sha256 = "f52e4c2c163f0fcd83ee72cdf5942180de47328a69545f3364d3783e637597bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/ur/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ur/firefox-156.0.1.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "01b13806e7f52b0514efd99a6277cf755e842b9ab24f94b8611f2b2b7a785e2a";
+      sha256 = "06d6e23f31c91683a8275a1a89a6a8b4d3ae3e59dbe874fa4671c1bb2b14f119";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/uz/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/uz/firefox-156.0.1.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "5f50ab5d7d462146e9b621d999f5080caea6c11882e3e7cea087131098eff1bb";
+      sha256 = "e5c32bf8f72a62da3b9a69c671c71dc3bab5144cae61bbd1ded5e304242c3265";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/vi/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/vi/firefox-156.0.1.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "749db91dd634308dd490a1c5306da412268f249dd7f58308ec56fd553b2078ed";
+      sha256 = "f33363b735e719bd11a9d87244471069900ca1280f475261478ad8d6bba184ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/xh/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/xh/firefox-156.0.1.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "bca1940778d64891413c7643ac7c670187015854a46e2e6a45b795ef860daf49";
+      sha256 = "53e75d7b406f37c8f0a81251cfc4fb014aed337de1ec5b272817a0e4200772ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/zh-CN/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/zh-CN/firefox-156.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "e151e8e31605345f3946b2680bdbad8465e192a8f33b62207d8c8b05fed3852d";
+      sha256 = "2de65080ce789a7681cbc2c7a40efcadb8fa72cd366a706dda72f414707d1b01";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/linux-aarch64/zh-TW/firefox-156.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/zh-TW/firefox-156.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "57ca506db57d7d140e992ee3f27497932c3c8588a790a4269dcda91a98109de9";
+      sha256 = "90fe92d640541ba271238135a1e68a0abb91e4be154860ad82d4f22270b30c4f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ach/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ach/Firefox%20156.0.1.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "3ed804a1490a2393f10613ba7c322cd5728cbad39edd756665bd82f618593a60";
+      sha256 = "30c9f1348828c0780d49f1f0e25be765f2420e2a8963e567f993398c00cf0af6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/af/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/af/Firefox%20156.0.1.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "d3c1aec48c9a763fb1a9de7b29c87d131af527f9a8e0e23c0f6eedbbf163ca54";
+      sha256 = "9eda388b39d5370ce34338e8ae60ae16f815e5e1b67b980d2dbb5af66ba6c214";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/an/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/an/Firefox%20156.0.1.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "4e52f7349804d9079ae9b2140b1ef177902fc7ee44be8d22cdacf54b08eabc46";
+      sha256 = "7936ec394517a436e9637a0c15b0e4fef4a8d316ca9ed0c38f760fe46322d10e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ar/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ar/Firefox%20156.0.1.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "8078585edd1daccd4172f4804185bf5358f8e0837d4ec8e3c25e551d5f96be8a";
+      sha256 = "e199d3189d3caf944a50e953562691d5507e76ed99000ffa641d2a121b23cd20";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ast/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ast/Firefox%20156.0.1.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "e5101d75107c7299a2cce11fac9f3734b4e98a1a4ecdf1119e0349dce73976e0";
+      sha256 = "a7665418c070341204e6e4a7f1d05fc8aefdcb381c891776b62f936febe7ca82";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/az/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/az/Firefox%20156.0.1.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "644aad3b9e10ee2f2e75c3bacb384c8ee98fc752c55bd104dabf21b41876c70e";
+      sha256 = "6ce9d1bd2745de50708e32431f19f80f264684f79995dba52140ccc9b62c6758";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/be/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/be/Firefox%20156.0.1.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "08fc7d0c0507085b58bfff823aa1f305ea2329710f926d4436b8cd3e612b3d9b";
+      sha256 = "37c80f5b285c21ad603f1f79a5c811283305cf559a8bbe474019e97de9cc3e96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/bg/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/bg/Firefox%20156.0.1.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "ac81ba427964eb2a56a59e3f8696bc67163893c07de5cb4a7b224d8e6b50f87a";
+      sha256 = "af6365e3585b93d90eda49bf8805834c1f1676368945d9b8d50bd80594642796";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/bn/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/bn/Firefox%20156.0.1.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "ad297c66a98fbc525d1f958a25c7f8074fccf78b1d06f3bb74fd1020a99e7e32";
+      sha256 = "c29bdb758c73f127102cb2f51c27a9a7af96fdb05df8e5b0a572652499a4dc1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/br/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/br/Firefox%20156.0.1.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "fe458cc84984944955b3dca3654715b17b19ee26084bc9dc6017f0405ba6bd6b";
+      sha256 = "2068ee1f277ce3af5ec951b87a52a244f3444ca2035ec87cc017e068f18205f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/bs/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/bs/Firefox%20156.0.1.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "5c44d15c34e6e23154baf9f30df8c5d31a647b63d0238fb0f502edb3c151385a";
+      sha256 = "2682619d61202a5e4d2f5fe1d0284ebfcde64401acbe64451b3a0178bccb4c10";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ca-valencia/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ca-valencia/Firefox%20156.0.1.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "3ec62015684696b7b810d8f03b6b61b69cf7e1b7474e2c4d59d1f6fe1a196aed";
+      sha256 = "ca597206f941c0bff3bbd6f7b314f139eb9d862de3c96fc7c524afe9bdedaeb3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ca/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ca/Firefox%20156.0.1.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "2a81379c4731f5c45912c8fc5624c5bccec6da153a87994cc8e3fdfafc129790";
+      sha256 = "74ff817df1c11077f252801b49cdcbf99de6bf03b1bcb8f00369d04f090cff40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/cak/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/cak/Firefox%20156.0.1.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "aeae8c03e6bec7c1615d8daab91bf85b54160fad0e0645b3b4217899cc4e68d1";
+      sha256 = "b29de3067e5a38e50af71326a09ae4741bddbc3af29498232b76387aab53e38e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/cs/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/cs/Firefox%20156.0.1.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "dde9334957ea3fc800f3e6372b679cec6ea74dcd4dab8c5f29ddfc79a1c3c284";
+      sha256 = "9b56c10056e44309d244f81fe82bc664a9cf7242fa547e91ed14baeb4136270e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/cy/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/cy/Firefox%20156.0.1.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "c325076f79e696e5dd44434505fb3449eaaa712029736f036439cbb007385311";
+      sha256 = "b3dbd314967fddb5f0969cd8da58cce4f7dd9c6e63c6f3761da9dff0a31449e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/da/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/da/Firefox%20156.0.1.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "bf36e24bf6967fd67c22f324e2389f8f0d456314355d00a5e284c117399f05c1";
+      sha256 = "d6caca7b13577400395a61de72a27ae90316990378316dcb9ddf1029d7f65bea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/de/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/de/Firefox%20156.0.1.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "9ad49522225fd79f9d0e6e601f4463b3ccb13f2b182f43f4d8e41f461d5efb0e";
+      sha256 = "f8d09920bf649c8e8daaf87290ff885204bda01fdc2aa77c612a34e7dd9ac157";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/dsb/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/dsb/Firefox%20156.0.1.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "fd8285ab7db95457d13016e0d826bff4fe0d2d7bb4c7529ec3d88ef5186cffba";
+      sha256 = "616a34fa67d917b8116254a36cfb018d46fff591d8e9d8f1a9352c4686290500";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/el/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/el/Firefox%20156.0.1.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "5eaee4cafb5b888f8cf2303b50169a77c2d680048b43a936680d1e0b65155214";
+      sha256 = "24c6edce8c95848c0663abb573117b2fc40ef6416f1968176221843751d70f78";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/en-CA/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/en-CA/Firefox%20156.0.1.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "2ca118bfb317c6f27ad67ffcb7b392964f082c4cedc8bd4a8c3b3c9c349bd578";
+      sha256 = "8924d294cdf95a08071817553d53c60ebdc4352102303a331b89fd66f73c5e8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/en-GB/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/en-GB/Firefox%20156.0.1.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "c27018185d94ff8bb6c4da0bcf08b843fa378b9e6fa6fe1f6ddb9d4e4ac1a2bb";
+      sha256 = "2c783abdc4be4a154444b256cb68980dcb951265a0c3c8324eb10fad11195794";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/en-US/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/en-US/Firefox%20156.0.1.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "fecc46103039ca4a77ecb2b2ef7b03892f922e13db0782f8570c512b2e458515";
+      sha256 = "7eda94829670b892524eddfee575d16fe74b9329d3d0795367cce035207d34a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/eo/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/eo/Firefox%20156.0.1.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "3bfd00769d78fbe0e4f3b7c50b2b76d31052653d80cf297446d560016a0cccca";
+      sha256 = "568d5a2158d4492411bc37b28ec9542f9009e84d02c14553071eda8dafcddd44";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/es-AR/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-AR/Firefox%20156.0.1.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "021516c497ecb89ebec0374c3b5b5fd5e3eb0296cc927f317c4aae4f531970d8";
+      sha256 = "db2671ae49078e6ae632519fb2b714d91a55774c369d43ae7f2752a836376749";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/es-CL/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-CL/Firefox%20156.0.1.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "e66e7de6866a688520410254341397c92de80d1a3759651281feba497a4abff5";
+      sha256 = "1c3af4a518bb44f629912bda8d375abd0690d2d37188adad17a56965e58fabeb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/es-ES/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-ES/Firefox%20156.0.1.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "87d6c851e2a8d5bad134a373b38cc8a0082ced7372c1404aa241a5937bb1592d";
+      sha256 = "a5d02a55ed0d20d08274b18089f09f114e2ee178e5e2901a5c36b67842024172";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/es-MX/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-MX/Firefox%20156.0.1.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "a43830861514772bfff174a21df5070a64683e970b84c4e1da5baffec3bfeba5";
+      sha256 = "654301d2c0681853b1316f35f6ce6319a040697a890949a52f58eb9d3f0ca7a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/et/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/et/Firefox%20156.0.1.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "045f1f49d3c3fac63ed0c745240be7d691c11adc31ec9b98647f70a0c542ce92";
+      sha256 = "2699ccf28c97903900b2ebc01edf9ae682cb4ef3245cdc17ad94e4e879cc68d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/eu/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/eu/Firefox%20156.0.1.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "1aa13d716e46ae36d17270747d3850dbd234a40f202479cd17c2d196a9a9733c";
+      sha256 = "0b4e5cf2b5439c9dccfffc73a0b21305a530607230058cd87437fd565664cb7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/fa/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fa/Firefox%20156.0.1.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "4bf178665e22a9ef4b277d38dc807ffd82a6bca4f18871ab22422ab74524e513";
+      sha256 = "20e0270557e39c489e8d438478ec0012250b310fa542171199ed392a214b6fdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ff/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ff/Firefox%20156.0.1.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "708c6ca82b6d10babe5a1bc2c55835b4f6cfa990f477b554d54f9a460f08a505";
+      sha256 = "df21bcf870919c92149f8331589bea602417fe27eb496b1b5c1cc06fa35f6f06";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/fi/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fi/Firefox%20156.0.1.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "8a957462aaefd064de6a2908fce5a44a2d78c3955d17063981ea4402629ca55d";
+      sha256 = "864f4c500f1875bcb7cd470cad5f4cc7f8c6f4153708cab9b824eb5e146c8770";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/fr/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fr/Firefox%20156.0.1.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "e4f0669e5508aa2f5df45affa3eb50d739c2a35c884a9c00170b28b85aa329db";
+      sha256 = "8b6fe27621176d5da207f0ba6850109523eeaad9eacbe75749a1b588ae0cddd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/fur/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fur/Firefox%20156.0.1.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "a16ff2613c322cd38c81009487a3528d6e91cd313d6684b278ea396472f31f4b";
+      sha256 = "14a95acb6426dde2ca5d8e639f302c54ec8f2bbac2b75e0fd2303e22695de180";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/fy-NL/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fy-NL/Firefox%20156.0.1.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "3d730bbae0779b4f261d9b4f5bf67c43920da093e87862e6cf0179100619a6e0";
+      sha256 = "f86bfa1d438108252d3ebfa11ac8f1b7bf914717bb76d5d2df36280a0962129b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ga-IE/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ga-IE/Firefox%20156.0.1.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "c124bb45cc72d4e43c2182c105214b4de49ddb78392694e5f825e9e8369566db";
+      sha256 = "4599152b2971d9760614332b087ee78d45a2e9ff5b9158bf09df1fc1a2d3de39";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/gd/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gd/Firefox%20156.0.1.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "ac61c4d4deade92489c02d4a7bf270bdde179fb112d3cbf479e54a43ca58467a";
+      sha256 = "474b34047e735d31ab7c04f6607186c37651006fed086bb13ddb8add46aabadb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/gl/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gl/Firefox%20156.0.1.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "1affedeea586195b26ac041f86016fdcb91407012226bbb37ae5aae760561fed";
+      sha256 = "3fd88ccc3a91113b9f9521820d43c6d1160ef9f845612115d84a22b7adecda99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/gn/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gn/Firefox%20156.0.1.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "4eb2d3456368ff64cd2c23e3282c45541a127e733b33f7ab9844a872878c073a";
+      sha256 = "e5c76753863b98d6eafc119e1ec993981e082b5317b910e80bd2b98b53d3b5af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/gu-IN/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gu-IN/Firefox%20156.0.1.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "e6e002b1396081c00bc65788759c858f084f71e8c2d8775c76c1645345727f30";
+      sha256 = "775c2fc6079f2c8c4fd39413fbc584fb0d7a43c71a0879d82b53d61d688f7216";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/he/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/he/Firefox%20156.0.1.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "f0663c183eb255124309a4ee608a696c1656e95263fa30bab5fbf4e3648cc3c8";
+      sha256 = "501ebf7d1e9911a42a4cb626b2519cd653e2bccce460586603b11a00b81e0c50";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/hi-IN/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hi-IN/Firefox%20156.0.1.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "a8fe08f645214b193708e3a3039786df0212976f7c2749c23eb71d18d0b255fd";
+      sha256 = "dc7e536947e7235f97b9e0edb9ff0fdfc8d32e9b10d06248e11736613137d620";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/hr/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hr/Firefox%20156.0.1.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "f54598b5172c07dd999198859b33b21bb1eef4cb2056cad86552ae35b0ab7213";
+      sha256 = "9ee315eefdde7c29626a974271d867b1c7ccdf91114eb8d774b964e91fd98176";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/hsb/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hsb/Firefox%20156.0.1.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "3a8ea7e46bd62662402217270de952baa1460d04e0f94bce4e0aa2708e4fe448";
+      sha256 = "680b4bd4a7e9bfd75250cb752946e61d48fe16fbd702cd0c82f5981ecbf78c67";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/hu/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hu/Firefox%20156.0.1.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "fc0d9c845d0453e162d7b5efb7d1d21f9aa98972cd45c068e38ae1a5dada7771";
+      sha256 = "6700303149e57d1bcec62dea418bdbd62d07e5a27618ac6b2554e5b238d6abd7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/hy-AM/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hy-AM/Firefox%20156.0.1.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "691e55daee47ef30b3c4d2a9686c31eb487f1ce9623d1fabdc58bc4adf69330b";
+      sha256 = "2809756c0ad545fb001894f855b716ec3666b735c6951bda62af563487145cfa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ia/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ia/Firefox%20156.0.1.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "f88b45fc6546ad6147bf058fd39690e7b29fe8df17e24abadda7712593a2ea6b";
+      sha256 = "2830d15c9b13bf805dbcee880eef399886d6ce0d594b6388c882f57b84dc8d92";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/id/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/id/Firefox%20156.0.1.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "de8173513327ef0a2b2caf4fde68c10ff75ca02634812b3bbdd6cfcc9ed80feb";
+      sha256 = "a5f48e497904a1a246d0caa779c05c773cfac14ae9a356a579a1a136def969c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/is/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/is/Firefox%20156.0.1.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "f57d5bf18fe6d4e8453d3124b64a339da8ed1d34c2bb92bf194b596880aea61d";
+      sha256 = "f16a00c4db599afcffab7996d21b45c4d110c3cb2c5fcfc2f560d7b1785a81fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/it/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/it/Firefox%20156.0.1.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "e9297f70914e7c29645c8c43f7499d99289817ef7cac62e9524c5caf2eba5dd1";
+      sha256 = "58b33ab0366d45bfbf24d6eac9bffd2be933377ebb16645daa496e7e154d8e1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ja-JP-mac/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ja-JP-mac/Firefox%20156.0.1.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "ef1c09ad0c489ee537bad9eaeff74f131644b3faef60c92bd95c5aa74e3ffb79";
+      sha256 = "5edb91726f9c01414b6fe68e48271b86d979644a521e1832deff148fe554010c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ka/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ka/Firefox%20156.0.1.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "3919db6cc35d7a4713e3337b604e7d29cc71e246efe3bfdfb14324def8e41570";
+      sha256 = "8d4b3da4fbfc8215c516b7bd06b6827d616a541d6a6a244e39e181d24fec0401";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/kab/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/kab/Firefox%20156.0.1.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "a08ae44c2ce5efe3ff967916e841e7a1fe83fdb68e2ee669c3e64b43fc3f5c22";
+      sha256 = "ba15fa7b5e5819a6e79a18908f282028f1cd05ed4cb9ff1ac34201ef7211e61d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/kk/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/kk/Firefox%20156.0.1.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "a57fb77a1f8afc69c937df3cad71ceeda2757dd8c1c777b82aa376e8b064b710";
+      sha256 = "9f06396a5468254b6ae8bb24a4a138950cb51fc756438c04f1914e80d7f002ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/km/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/km/Firefox%20156.0.1.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "49aae2587847570b3df9d1bd78409431902b5440067eacc3542a015e5326b837";
+      sha256 = "d72887861a807a1068c5002b092ea0efd0d2095c60d857a03c36cc84cc8c4224";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/kn/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/kn/Firefox%20156.0.1.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "246acaafdd063abc18e939af2e5d268dca7be8d861fb33fae80b0893a322fe54";
+      sha256 = "64dfc0158ab66fc5e00b75fc38d1aae2a3d04f993c4ba56725357d1d086ecbd3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ko/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ko/Firefox%20156.0.1.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "1c8c635c8dc5944cffdbc408cd0a72c1fef8e947f73a7e9f4d0a4312b3e53a4f";
+      sha256 = "50286dbb3c27b511f7175b5402e229a6e68afe9bcf0349a5ad93f7e242ab4864";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/lij/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/lij/Firefox%20156.0.1.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "69ffc52c07aa62e50eb804969a5fe5e54eaf1735876c74e9281aa44de3073347";
+      sha256 = "9c3d4c46bae32ad2bf0c4faac2d5dc67b0d12fa1d9eaa6d52b13cda825cbaa71";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/lt/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/lt/Firefox%20156.0.1.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "a45d716b9a45d9d3d01610a930040adba2f847a5dea4a7c8decd79bbdf5fb8e3";
+      sha256 = "203a16b2c70328e8fecd35b58533a0cff3014c8ef37013623fcb492b07537ca9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/lv/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/lv/Firefox%20156.0.1.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "62c8108a5778bcd15b559ed2c5b632319ec3bd247762a71677adc4443cd61bd3";
+      sha256 = "e9ebcd1cb344da5f66ca6fe0d053f30de647e98fcf02934146df96867c501f1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/mk/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/mk/Firefox%20156.0.1.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "3825534ab551759dcd2aed94f910684ff7cbc8162f053121fa22238620785bc9";
+      sha256 = "3ba40866ceb18f7511d268684f0ecec8e23115e9492d3fe7e8b6a27885ef4803";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/mr/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/mr/Firefox%20156.0.1.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "9e7cf192f494696205d2bb49f9b180accc7d38dc4d5da619e763a115967058d8";
+      sha256 = "d36215335f85288b634df7e9deef0667ac0861cf51a67f8f5d8219f91d3215dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ms/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ms/Firefox%20156.0.1.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "cc2cee3e314d15090db568d3dd3df771b3760e1ffe3167b831acd9b12c03430f";
+      sha256 = "7f6e973cc4d056056311464c53402c9eecbb42324c4198a29bcef1a8baa97067";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/my/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/my/Firefox%20156.0.1.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "e2a9546ea53d53c04958fe9d1a5697e205c75546ec8fb08bcbf9a53f781f68ef";
+      sha256 = "ce70d4f350758a16cc1f20b48fa2baea89d6b12a7aaa3ed7541ed2a4b93a99a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/nb-NO/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/nb-NO/Firefox%20156.0.1.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "a66033aee688c08c9b5f92a49ceeb243d9d4296e28f44de69a59fc401aafaed9";
+      sha256 = "080c1a3e6961f2709bbc14f6df3b2a2b64c3407ff8ec14b5b6c6ac2ade1de382";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ne-NP/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ne-NP/Firefox%20156.0.1.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "aae94d13a20f10080e6852f447466d7ef0f382fe781902679a8027d1dabf9fe6";
+      sha256 = "7a6ec7837d315809a71d96fd9ab0ee771cfaa5bea9053e9a445c5c09cd210c26";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/nl/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/nl/Firefox%20156.0.1.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "b4863cf9a6f1a65065e6c913174ae3bf6dd0789fa42c05e0dca723494b9a5d22";
+      sha256 = "1b34f05dd08ef0ee14ff9f6b3c2d9def24a2a6cb5c7801f5671f6f75cb08211c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/nn-NO/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/nn-NO/Firefox%20156.0.1.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "c01591054b0775613e13259dd61e3461c886e43fbb5a361bb11d320925afdaf2";
+      sha256 = "b7752b6eeb9667261d3609c5a9fef83ba06aa6b58607754b9b58b7b2ec2ca88c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/oc/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/oc/Firefox%20156.0.1.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "04a3a5247277b7e6c17d0ec2b7f9d9c594aab69e1bb5609ecabe6ca0e6dc97cd";
+      sha256 = "ce43804b4ba17ab8957311b5836212432c1983964db0778ed2a86af614822aa2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/pa-IN/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pa-IN/Firefox%20156.0.1.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "7736eed8d158b4015d65a54da9354ee76e9ff2f82f3078d4005f1e1386594b3b";
+      sha256 = "a6926f521f97d265c650580475bc96604a8343a4c329f4820d2dd7cf628a6b13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/pl/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pl/Firefox%20156.0.1.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "2c7f8653def8d6687506fa66ea7fa657054e620779b25caf7e0c58831a3ca5cd";
+      sha256 = "f17923b93fed7ab52628e9608f629580e3e4ca62e69174e464a00f310213d3c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/pt-BR/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pt-BR/Firefox%20156.0.1.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "8746dfca34ffe32188b2d802d8e4bec5d6139bc7ee64c6369898237d23726253";
+      sha256 = "cbe9b9ec946e90e5b757f13f65d3596fa9c4d0196701fe1c2fdb5e6d070dffb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/pt-PT/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pt-PT/Firefox%20156.0.1.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "d8f696b00adf7fa4ce09cc4b42d8d0174871afc90618b0895458c1a0844e52e2";
+      sha256 = "f63b0078b6c55639b9ed06e97651473f3cc2cfbebd2f69f7819e61e06767accb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/rm/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/rm/Firefox%20156.0.1.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "1d632aa58f24e95e78eb5e627c15f4aef2f7e2ecfed1cfe16ecaac7f91885bde";
+      sha256 = "9e4f437296be2035a7b5c8903c741a8a58aa375dcc0fe68b98193df0d7380064";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ro/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ro/Firefox%20156.0.1.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "411a67e51f5357d6a6e63b29f1c5e51ceb0600df894705534e4975bca0ccfd86";
+      sha256 = "6021cabeab5d2ca5d27548c86326c81e364a9c23d9de570b02c88fa764bb5f1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ru/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ru/Firefox%20156.0.1.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "56de950b6752f36b3b6bf8fd673c62706e4b628e119b1c4b913b10f743764fa4";
+      sha256 = "bc768285d00c4eda8e81718459b42aee63b4597443a12d945fde7ca2a46f0a8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sat/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sat/Firefox%20156.0.1.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "9861c8100faa6fe2eac4ed4f83146e6a0f1d65d5e445efcd325c6c6ae268e0ec";
+      sha256 = "8b7e9b489a73de5b54b31df402661497e060f72064f8d1c8332599a086aac8b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sc/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sc/Firefox%20156.0.1.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "480e97df55e4e59994e955933ce3ec2b4b4f93756fb51cef3aa4f4c17963287d";
+      sha256 = "fae8cc2b256355f5a247e9f2826b1d0a55346c1204179bd1b7096fa53e1754b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sco/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sco/Firefox%20156.0.1.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "ab4f0de8b656dab17dbe484a41e60a93bcd63b24417b3c6c8d173feee19000ab";
+      sha256 = "131cbfc8f67d24bb87ef3b19975c8b33642674693882275dca759708868017e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/si/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/si/Firefox%20156.0.1.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "d27f19f102a32c750745ee261f0e7a733cd7d32420262a8b28d976e97b83c8bc";
+      sha256 = "bf6ffc96d64d73a89a9dfc1e1fce03bb6077204458adebbd5f62834687ff379f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sk/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sk/Firefox%20156.0.1.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "86a446e338c11785a166289287c43fd927bfd8a7ba57c33fb62a6d97ac3c02fe";
+      sha256 = "bd1793586c5011a694daf026432e2941dd6b92b2b8518b164c49538d27087a1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/skr/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/skr/Firefox%20156.0.1.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "f3245cd145fd0f64588b53a52ac5178016002b7cf45f32569e0bf478de653004";
+      sha256 = "214caf52beeb56f43e988470c92657798ba4cdb5399fed45112c640e72aef326";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sl/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sl/Firefox%20156.0.1.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "c3eb08e04692ed8865fbcdb82c3932476bb848b9956042d064a7d4d3a6e3650b";
+      sha256 = "31b4c41b1aa91d08cc1efae0b24c92f40ae1602d961418c9811de12537514342";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/son/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/son/Firefox%20156.0.1.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "97eb68bdc90c4bce845b03cfd128c754fc5b75ca497766ba82b6815cd33f4e21";
+      sha256 = "7ce97a09f730be5c1ac1534f263f04edc63997a06c511a0747dbe319ff5e6069";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sq/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sq/Firefox%20156.0.1.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "e4d98ea1331a2707783e51ae946e07cf4ac6339c07e25163f2ee264726724885";
+      sha256 = "5495094f0c22987905451b494c408dc282db46ff88f9db61b45113d97d1cf35c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sr/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sr/Firefox%20156.0.1.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "11de27ac7863206b2fa14d52be13fd3a8f2cccfb3e2ef1681ccae2890f788a09";
+      sha256 = "9bea54a3f550905b9d1cf547e4b2c2935afea2198285d11988fc52638957c66c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/sv-SE/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sv-SE/Firefox%20156.0.1.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "8a528d78535ea30b69f9c9ac43ef3decbc029ccabe871499c1212de547911994";
+      sha256 = "f7e67c545bae1071d6a13e6d67be7661ae2563febcd6b6f49c08c6a2d0d5bb1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/szl/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/szl/Firefox%20156.0.1.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "fc0e585293320a644eb6b968aab1db2c343e61cbdb8dbb789a82befdc9c940be";
+      sha256 = "2a2c5e217b66337dc315073d4f301d8fc4aa865ad338d2b8b3f0db6af135d2c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ta/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ta/Firefox%20156.0.1.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "876518e364ad2c9640953e64f05b80bf0aea0e5ea863626bbc666b2625558d2f";
+      sha256 = "69324b61268562cb2f8722aa525b9687c891d5d1e756e3cbd4aa8dc9c476981d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/te/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/te/Firefox%20156.0.1.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "8cc57ff14cd29d02070b42ec37bfd717df8aba50323eb63734da3413830f73d7";
+      sha256 = "6e4ab21941319d82ba785f5b4ff63828d192b2f4ee089e1da8ac3fd3d6bf36de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/tg/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/tg/Firefox%20156.0.1.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "ccc67837202b2a3bf5aeecfe4b9bcdf40ed9995485d41bd12ceeffa2fd51b636";
+      sha256 = "e79c57afccaa379f1d0f052e5adb74035da056f99153cb2eacdc497ed0ed9d57";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/th/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/th/Firefox%20156.0.1.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "f149186c5d10b0617e81c991443fea6d7ca7efa2bde597ff0b2410b632d04994";
+      sha256 = "27362f3e783ab24b8555d8796768f42e69d3956e7f664210677e9c0901a3edbe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/tl/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/tl/Firefox%20156.0.1.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "70fc7d509af842b8dd0d15cc1d38bf6bf2472a6df014e21146f7068284fd7c84";
+      sha256 = "917e81d9f964cbec3cb8b919ba43d25aa79b1925f39c73efe9afdc6e65731f02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/tr/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/tr/Firefox%20156.0.1.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "d8371f75c9add5e441ec595732d924800c93b65686defb8aa56a5e8e60151a8d";
+      sha256 = "797475307f8260b2a76f18321cec7ab2ba3b63778c8c81e9814250c198da2ce4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/trs/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/trs/Firefox%20156.0.1.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "03de4904b774dc9daf0164e1755389eddf108d3d2af494f48dc36a7073b70e26";
+      sha256 = "55e1c09a88ef1a5dd274ad4a303f9074570131af49cbc43f7026586fb030e22d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/uk/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/uk/Firefox%20156.0.1.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "7c7d73486704c1b6b48f747b8159eb1e940f1432f195f0360d501ebf635500e2";
+      sha256 = "8c5f5b5e146cb6b65cac03040414cb6d9687c5e01141ae90c5106516b4933872";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/ur/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ur/Firefox%20156.0.1.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "4218dd4224ad3f8c7d7b6c80bb1b1471f8fd58222e1e906acf377545f6fd539d";
+      sha256 = "582297b6ee4c84b5a94f79d7382231a0eb8cf48e6b0f2fbacf192a950ac8c912";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/uz/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/uz/Firefox%20156.0.1.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "d98a9211f52e1d751da851c171e38f9dddcf1ba29210ce0b1a616f1f15161392";
+      sha256 = "c74bf544538d752d60ab2932fa69d8c3e2414800e1ad4678e657d94cdd03231e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/vi/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/vi/Firefox%20156.0.1.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "9369c71339086081844b052aacd18b721c155bf373a6c44fe23d158f21d5414f";
+      sha256 = "5e9eebc4c0d26297a5e865478fe60c966fffee4280cce3081426cdc621f27325";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/xh/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/xh/Firefox%20156.0.1.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "94d760e5ea8fcad735a2d4b7f2532430f121762ff859d0a90ed8d5bdc43af45c";
+      sha256 = "0b62bdd140f0582a042043ec6fac4f403004d921f9cae4f781cb20325a647c17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/zh-CN/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/zh-CN/Firefox%20156.0.1.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "bf645033e9a4e99c9cff515de675ccebd4675d6521590a5ceece87fb880521a1";
+      sha256 = "be8295f86a38df6e992f837b471fba84655b0860e5be6501f7f39eb5f8658ecb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0/mac/zh-TW/Firefox%20156.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/zh-TW/Firefox%20156.0.1.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "fdf245b45ffff6d4962f6a227b706fcf31486d66ca9a77e5293b5bd10f8e6a08";
+      sha256 = "1460cedff207d83f0a4ee37aad5fe4cd1f50472879008ecfd9606f70c683e27a";
     }
   ];
 }
