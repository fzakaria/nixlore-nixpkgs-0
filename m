From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] firefox-bin-unwrapped: 156.0.1 -> 157.0
Date: Tue, 29 Sep 2026 16:45:11 +0000
Message-ID: <568319.patch.2faecb04de9f@nixpkgs.nixlore.dev>
In-Reply-To: <568319@nixpkgs.nixlore.dev>
References: <568319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568319/commits/2faecb04de9f6a5247e853121a225f7286af93a2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/157.0/releasenotes/
(cherry picked from commit b63cad0a552a452bb3384fbfc8a803420c15a86b)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index eaeef3dc23a1..7a88f0fe8ac4 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "156.0.1";
+  version = "157.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ach/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ach/firefox-157.0.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "bc28913fab1ba49817a572a2025377c035390686f7ad71a885129ed439ca67fc";
+      sha256 = "116ef092a1c62e0e6eb51e7ed9a2c948e9f6d1b948440ae6bc89893d6fd1da66";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/af/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/af/firefox-157.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "061523d1805586d9055948e2e66c00cc703217791d4d90e16130d56e550c9cd3";
+      sha256 = "9560d35f4794eb4b317c7ad645efca130c79663f22325afbde155219262e30c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/an/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/an/firefox-157.0.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "6aaa0b4b0912f6d83422ddccf866ec4e2dff9af97ccc982db55ed7799ff617f2";
+      sha256 = "8463fd522dd13a8c49b1e3b299849391389560184d7c99fe0a5b48ae5fa25b2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ar/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ar/firefox-157.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "18d460324228e445b3a38af51b4f71c216d6bc688a660237b574f2b4e119482c";
+      sha256 = "90a644c1a6c719533621129ac69778f4435ae211e969c26a35b9816d5106cd0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ast/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ast/firefox-157.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "09668a693a71bf2d00d420649f11c6eb46a5a61fc7670b20e8f235712df47065";
+      sha256 = "e37d7b224d9c07e49e2ec45e1ea2cc754c7b2a4ede38ef113c8be41a81140613";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/az/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/az/firefox-157.0.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "9b13ba3c82fda215e803d8bf5c1068960f63601af3f5e5d3c87846cd3218c2e1";
+      sha256 = "621eb9eca478a02e54e7d38eeb6db59cfbad5fc6f81356a76d9acf5d3f81d0d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/be/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/be/firefox-157.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "d48611af2ff211207bd06db821c4859f48513db94f63ae0b9f39ae01638251f7";
+      sha256 = "afed7f9718912010a4b2942179c424d6e5c66ec34d6fcdd24cda7234a0e78e4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/bg/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/bg/firefox-157.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "8a7fa7ceba42e8ef21441dba87a33c13f37bcb34209cdab986971f6e4e5db7ff";
+      sha256 = "ec6f59e861835b152e934ff82e6f8112eff36aec158098b30ae77e4664ccf89f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/bn/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/bn/firefox-157.0.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "85a7fc72a99895401031ab5e9b1a09ec356179b0503c8caf0cbcbbe5f5050742";
+      sha256 = "a37c7851bc4a7a6e25a5d3614534410c774b669028b6ff3bc3b4c56cddcbc7a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/br/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/br/firefox-157.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "ec2b139cb880702b525740bb45785d528a0d5a735586991d720ee5a52519b034";
+      sha256 = "3896c907b7c221a7ca289cd36cfafded9bbcd8842f873017f3def0f54aa06a0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/bs/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/bs/firefox-157.0.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "ce3ea53be5f073b59803eb9ca21d8a7fec0193c63b71bcc3cb97f6c5876e12c2";
+      sha256 = "18248b16c24789a99f486e85b50a30ac5e521ceb296d3ccf3fc0a71ffef4b9a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ca-valencia/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ca-valencia/firefox-157.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "704389fccaac0b582fa80a7ae580c66b41b8cf6ced66cde729f338bb1cd6dc2d";
+      sha256 = "e3ceecef055be0c86dc49d3666c67509ee98bd56661f839cdefd4a3e0b844359";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ca/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ca/firefox-157.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "c685c6c5564f8e010a29990ce80b93611f4d5f51a481518aa076331e27237d90";
+      sha256 = "7127baea5c9a7da27f9403545d01e92b9ca0265cdc39be1e4ad9ea2fae4dd28e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/cak/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/cak/firefox-157.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "4f838a1901b7303407a5956dc35b56c2478e213d9592b4d62c7a73e35a223f30";
+      sha256 = "dc4b773ef78d9dcad4134ea775abc7c1c75af4e5114fb06c913e7f04ed198eef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/cs/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/cs/firefox-157.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "578609b54de98b512ea2b8a477ddbae32ae0bea0fd0c7d64e33e11afe34b19f5";
+      sha256 = "67bc45023e67de1483ec7b635d59830cf581258d269cff2dcb6ec50865127bc6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/cy/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/cy/firefox-157.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "86e959ae0e4b20101be726e97ad6cce9771379ce8549e16543db548ad06e9c74";
+      sha256 = "0887686bb236f5f312a5a26442f4d70a6517a3d0598dba5dd078e0b3802ca4ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/da/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/da/firefox-157.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "9922557736c0b71a9d883acf85c1ce60aae6e77f88f3f4aec0f6a21ae74f2360";
+      sha256 = "970abadd2c9cd42e7d9cf2109b43a4817ae38aa589fb7829f4cb215c1c1f847b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/de/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/de/firefox-157.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "8ec1ee4db26d63fdbd45523d6d5b76947be7a6df5c7d842955cbc67c575cc67b";
+      sha256 = "e34bdb6806e4ee6c9c600171d0a7be6c9a75270cf69b3938848f0653b8383935";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/dsb/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/dsb/firefox-157.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "c69277b7f9fcd005d4cb1117e72ac42a73ec73b3c2ec71a757074c165dd370be";
+      sha256 = "0d4f3d32abc65041b926140c843f281495e62a77b48f262205efc72e3f4e9c4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/el/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/el/firefox-157.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "5b5787b810d75007f2692e6e56b8140dc98284c399f54dac67094c2d8cb90677";
+      sha256 = "c8da36bf08d1df479e18e0d336eee57350eb5460f785c6f1e3721d49201c5393";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/en-CA/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/en-CA/firefox-157.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "da40da4a037ecff973136c425a45b8e698c5768544ff4d059ac0c28d77000e3a";
+      sha256 = "f7c2960d09ae75b5890b88d35dd7e2cba29195bba2671b2a6f642f92c35abe73";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/en-GB/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/en-GB/firefox-157.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "b26ec28a12680867737156a640e7a0c2b40555a20624cec4a05805ec93f3f1a9";
+      sha256 = "e3056a33efd4a28d7e366850fd6117db42b84c5e9fda6399ebb39c27688cdfb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/en-US/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/en-US/firefox-157.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "7405c0487fa3e517c1e20e5aec0ed14014185dad6357d99a59b53f65acb10ed6";
+      sha256 = "42f2c62a562316982ef5a796738c57602bf84a984f5c616e80bcff4627f78fff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/eo/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/eo/firefox-157.0.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "33939a598377ce820ade83bbdbadffb44f3b77df83dddf2a9b7ec16f614c7c7a";
+      sha256 = "e8cfde4756ad5f85f78227e943d9d9e5aadf616cc49b66f9dedba718ccd08432";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-AR/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-AR/firefox-157.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "ef44b41a1ab75c8a5e17932b1d57c524cc392e46f620e7d6647470cd7f096a99";
+      sha256 = "ef323ff0a3176bf90ea9643f546f12d2e21843be953b18347ed8a0d2bbbda560";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-CL/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-CL/firefox-157.0.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "3050003eb208b0f6bc4c81bda41f3f40a4295c2cdb61ada57fa13e297d1cd738";
+      sha256 = "acd6e2bd7d708adbfaaf7279c6b0df3b604b41dec8720b65a90b0ca910e99954";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-ES/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-ES/firefox-157.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "c385799cf12199f9d46cdf3aa4a67745d15967e66b43b505ccade6bd9c0ff08c";
+      sha256 = "3c46c223352d46950a8b6cf2f109c233afbafd60bc728aff91ff835fb3721e16";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/es-MX/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-MX/firefox-157.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "4dbdda659a7f4f5d5b47218b1dd4b9bf1dba402d8a3a7c49d8c3483c5162150a";
+      sha256 = "268d437d99a6dc59972a97e3d7fc074632b1ba077b699a20dd8b3fdd7225e17c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/et/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/et/firefox-157.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "765a117b6500c88843afd545707677e30de98ba61700d9b633c9587142dab992";
+      sha256 = "bb39b550d0a759c64827d399d3023a8821353a21bac26180991be860ddaf27fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/eu/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/eu/firefox-157.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "c9ef89d52026f2c4fff16d39da21289bb9262a2f3d5bcce55ff6a68250728dc7";
+      sha256 = "9c9c26e7638b881db94adee9ff667b6efbd16579fd4608b857ec78376597f8d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fa/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fa/firefox-157.0.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "2cb946e45ad2a8a9e26f9934f9cf679cb2a8e5a2cde56ffa341fa971906aad23";
+      sha256 = "68fce13821d1ce5ffc1d28239267466eb1f6e2c114adbec8fc8519fdc49ce8f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ff/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ff/firefox-157.0.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "cdd6fabfd3e5663225e5fec8f60ad1a45b8dc1c671d2921f4d53eb035644bf42";
+      sha256 = "00a3c91e548555ee12d471baad42d3ab0781954d485cd097e11a8103ef5f9264";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fi/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fi/firefox-157.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "97976b952322a5c28d6eb40d888233a3d76506b700fc7078c38ffb9c699dfa97";
+      sha256 = "c0d518cee4e320b18a14061b20f832e435a8b66d2453566ab902f3d8e349e36c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fr/firefox-157.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "6730b064d411edb063d85eadf58edab4fa9682682f4f78aa59a2f74c8a671a98";
+      sha256 = "07032c7f900a84889a0114339e045178b0ff3190409042284f68e13597887b4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fur/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fur/firefox-157.0.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "3722c2b725bd09e765fb7fd9787f53e8f180770f41993ce4ca90d5961a3f9b5d";
+      sha256 = "59d9383ee19958309c1a4805a4678502ff7ab53b04dfbf94ee001c8240e3f13f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/fy-NL/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fy-NL/firefox-157.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "a50bb18a91790713e832c668775043eea83caaee8a411da4e6091851947e704c";
+      sha256 = "3b6710b790376a1109fdb6544d55f035e89a5133fc09458f708c854814056244";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ga-IE/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ga-IE/firefox-157.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "0d39e8de506b22eb0a4bb41920dd87c1d0707e939dbd70ac40ae7d3ed6f843b9";
+      sha256 = "95b855a78f8de8dad2a0b51eb6c3bb4693182c86bb3ae48c576440bdf624d3e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gd/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gd/firefox-157.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "018ff7ed9584bae9630a6d01a84edf002851b644a50cea70278af47711d3c945";
+      sha256 = "3e3e8070f034a3548c8b3e38d8c16014e0bea54f300ac87991929bd0bd8c0e0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gl/firefox-157.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "56df8e22bfef460a0280d71153d3cca60069ac50dde3f6b8599c660e725ce5a1";
+      sha256 = "f99c2ea4cdb42c29d0289947acc61b8d2b2ffaaa1b476e30bc668e6c2d90a448";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gn/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gn/firefox-157.0.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "bc0179f44b640dbd3961c3017d6ad0659d642484a1c1504b1b54d259b2a02858";
+      sha256 = "b015b372d0dc570445e2890fe793cf31e2e3121055e9ece0e1f14a13fbef8b2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/gu-IN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gu-IN/firefox-157.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "42d66ba387189c853bd613e531a02645ac132af3b4e84f90f31c4846c1849e58";
+      sha256 = "b7d8fc9c189cef9a3a1b2408d95e6f76c488a6e466bf777133593c4388e9d056";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/he/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/he/firefox-157.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "bd1954c565a8ff21c6a9ad5507a613f446f71d8caf9a0c33d54b0456a074f195";
+      sha256 = "0b3e4dd030f1ac658afb48232f1e06eb65c566f882ef8c6a1ecd8e6174f63d19";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hi-IN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hi-IN/firefox-157.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "52f068013ffc9c3deefdf95627948d3577a53dfa61eba740ed94fa93a0f36e20";
+      sha256 = "da8b0624fedea67e94610db229dc7c1bc8e64d1d6ba10ff1cf171e675609e4a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hr/firefox-157.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "6cd9e438e10723f2654269b9b36922990e7a16b631ea75948df0601c704b2350";
+      sha256 = "2be712f12a7591e053489009577d823f012703320d2ae3f3c5f9d2dc6b8eb4d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hsb/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hsb/firefox-157.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "17284888b277121f5bba401859e64685caa56e206bf37446505a1fc63e561a6c";
+      sha256 = "5a5c32ddc7762e2f0e2f19498bfc5f94b0ace770784774ce9219566d01955591";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hu/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hu/firefox-157.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "bb05a1e77f7b97d3cbebaec6457f121b0153a1813acbcbd1d712d920a0cea1da";
+      sha256 = "a2cdd4274db1350d38fa44bf6e6ed1cdeb61b8f6948a9bc9246868411fa5eb7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/hy-AM/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hy-AM/firefox-157.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "e648d9e5ff58ec341f741092951f26e364b5099e1635d2f9c93c8c9da24346a2";
+      sha256 = "f2f73e9edac19a66c3e4ab96c8c89a0d43a0523d87a54856277fe470ad9a26f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ia/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ia/firefox-157.0.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "57d394ac63b25294e368c7af2455cdd5e9844c95e70ffa41b0c197e29c2d2708";
+      sha256 = "6ba6127b1b7c54c985eb4a375a46454ab238b6b900f3c21e567c8b3bfc35c6f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/id/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/id/firefox-157.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "299958cd298dd00477d1907aac7db569364c5420d8dc87fd4f414be44cb6cd87";
+      sha256 = "26f7083093bb0af37e5a66a241944b3550d86c80f0b5d338781e11a04def1abf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/is/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/is/firefox-157.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "e6ce6c8c1afa8fb153f5671462e7747ce412eb2bee105bea51c0e7eec84aaaa9";
+      sha256 = "e1fcb39fc030425874272569d6872e58ad45a648435bb50b2902d5f88c3247ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/it/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/it/firefox-157.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "fd4f8b9232b573d5320016d315dae4fd05f5698bc5b74889416d1a36e06909f0";
+      sha256 = "4de2bf2dac88c0af2f6632a3f1ad2d2240257c0a1f7d90fb449eaf8c4920b8f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ja/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ja/firefox-157.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "0009ce1678015a6c6bc8dd3377feb2d08e4a46e336b320b2c0616fbe12bbfde7";
+      sha256 = "9feb53f5490cbfb2c8c56b9ee0989bbbcedd4d68044b48073c192e2508f6c392";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ka/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ka/firefox-157.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "faed623c2bc36030666bbaa121501f0d57a06c5f350f6e03ad41fbc50c370f5e";
+      sha256 = "2302b3e91aa8c5587191c5164c27117f67f517fd0973e9e408723180fb89e580";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/kab/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/kab/firefox-157.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "991b733f58b7dd9215b761e70b52b2b887c19a93ebaef06877b9f9238e7597f4";
+      sha256 = "27fddddaf08ac87ad64ea551121c80351ff70aba47f7710a9caf57ae727535da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/kk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/kk/firefox-157.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "fb9fbaf3f2056046ad4567320134f34f25714a6811aec62661ebd9d019a84354";
+      sha256 = "02ef1866aad80df375e4a3e8202b5a4ceb964ff40b5324171adca6931e668f65";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/km/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/km/firefox-157.0.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "e41547e0ac0a5fbc988aeaf9d7b2cb9cd03ef25dd3c30d95da984aa2986580ed";
+      sha256 = "99add744ea3793678f147bb6c0fcdefc94fbeaa59f9df4e4466f0e5479f54f9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/kn/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/kn/firefox-157.0.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "3e4421ebc3600356781113cc7302e4d8367d3cef79ab71ead89bda6890f95547";
+      sha256 = "986343d881861ae22860f5d01b6840daeb0d0d66e15704c31af51b6946173701";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ko/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ko/firefox-157.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "847a650629955fb2b889be0f07ad8aad54b67622c8b2442e846eb71718881a3c";
+      sha256 = "753dd09286c77733b948d6421abab013b9dc06b5a4b8eb395d3073be1dbf3c01";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/lij/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/lij/firefox-157.0.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "48af33e96b9d80e050c4b948f349a974dfd4e65f43b9b318785a39db9d29bd8a";
+      sha256 = "4f27fd4b64cc26d93839e68c5ce535cf82838c137f26868bd5dbeb3e4288e50c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/lt/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/lt/firefox-157.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "2ae8c7ab433965247f5c2cfcc7965bbf780348dd7f56a8caf0203dd32ff9afba";
+      sha256 = "bb543c8a9075f3c5531db15ab2d14809f712a3e3de48fccd765a5b7b5c4915ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/lv/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/lv/firefox-157.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "5ce969486f518bdb707fe793943dedc9b3e321eb998c212189b14ab41beec670";
+      sha256 = "092bda91fa1f286d27dc4c0185d5a9e50dae3ea574a810bf03a2a8c3c7a8653a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/mk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/mk/firefox-157.0.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "1c62e41d5abbbf745368ba91304c93b312142cdafbc826c8e986e4219c635914";
+      sha256 = "a5c154460520d0c2edb173bb250593da5d7105c67ea9a98edbd066d45c601b40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/mr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/mr/firefox-157.0.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "b0c1185754669edf716fd2ecd960c4abbb2fdbc149629543b99e43a66c7360d9";
+      sha256 = "cb2ac6b486599001991b812094ef6ebb31de2ef0638270784f5a1c7c35a6cf9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ms/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ms/firefox-157.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "121041039342c2e4d747591b7b79322071f4b084bc20f89d33cdbc6edb7cd13c";
+      sha256 = "c8d92ec3249986b0ad5cea7ec30832e52d236d4825f37f1ff0ad8d8de12b8c59";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/my/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/my/firefox-157.0.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "2607093c8e5b8b257087f4ffebef549ee44cb5718e9c1b61a362b22aebb55442";
+      sha256 = "07e8bfb493da7b3a55f31bf1fa49cb8fd19bfb1830bece6a76f6f3615503273f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/nb-NO/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/nb-NO/firefox-157.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "5088e0992fb2d0fe94f1be141929958aee1897abb4728a98328b28ab605c1cff";
+      sha256 = "c12428736bd7261f3f91ace375ed6d486d4f372251ea7ca3a2ed1651e5c2ea8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ne-NP/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ne-NP/firefox-157.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "fb79b3f8c200c479888b4f284e1c771ea387c25c3a66ddf4226dc6a26bb4c592";
+      sha256 = "b8a72460af2d976a3dd239507ce6d155cf9fde933b60b9aec67a412bcb93d3af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/nl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/nl/firefox-157.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "71675bcc2bfdeac634b36b5e1c3105cdaf58586660805297d251a94f1cc6920e";
+      sha256 = "ed98abd32f172c32d90f5c76e9f3727d7c643a3c4a54d6561b4190001ee67489";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/nn-NO/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/nn-NO/firefox-157.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "e6a62be4c2b6fa2c337f27308b18cbc2f75c07fda764f758a753f2f43f653e41";
+      sha256 = "6a9dbca743b8072908d5cd0eb47d2d09ce74ebfcd3ed302d1cdfc01b6c3815cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/oc/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/oc/firefox-157.0.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "f9e0c7056bf9e346445e945bc0a9a16bba22595f5ea05dbd9cbb3240aa7e8dfd";
+      sha256 = "817a33aa3fc4126c1ac3c261d6679814c8a7093bb943b208fceb3e99b2661181";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pa-IN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pa-IN/firefox-157.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "27dd0830e3c57a26167e21886ba310ee3effc3c582a3f7db67965a9c3b9b6eb9";
+      sha256 = "c71001aaf118777e3a13855c6eaa3d19ad58fdf5492cf569bd1a8bbf5b52e460";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pl/firefox-157.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "6b370c590e5269f40a15a17d1f74ffcb27c3887d94ff6b370b17fc42b959d868";
+      sha256 = "7fb1dbc6f1d999490b1618763c705088d930df5ada635d219d9a3587c30db438";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pt-BR/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pt-BR/firefox-157.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "d1cbabf849dde59933d95baa2ccfa4574b00f536cb84bb2c6277bd89f6b3d506";
+      sha256 = "4d5b5639ad714593330c462b2e03efe455539bfc26df76092a3a9468f72f9d15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/pt-PT/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pt-PT/firefox-157.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "283037aa5cfcbc44c4b4f7ad615f36a3da78f18dada4dadf4d8f303424f44dde";
+      sha256 = "57ebadefa88384eae5a69088a189d9142a2269585511b3d84db368016359eeb4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/rm/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/rm/firefox-157.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "8b9253f5bd8335d2e3fcdd032e222465080c88d034b691a29c0d68e359e73f78";
+      sha256 = "62d8a8c1af64b647fcd02a7a59de81d6e8c117ca704a95137489b95f21b9bc7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ro/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ro/firefox-157.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "2f6b63c171002fb1a4f19931f5893477c6a8d23559c4d50b7f66ab2471bb3fe2";
+      sha256 = "e7205710c0499b04974c26a445ce35843080527238e378fef882742e5fed45d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ru/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ru/firefox-157.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "4188bcae247ac5c821f7f30230b1e391520c3c16ee07b87f49425459c278f721";
+      sha256 = "1aa8625dde0f3b981ffa608151fec083dcb743d0df9f77b87d5d26eed0c5b2cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sat/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sat/firefox-157.0.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "421b981b06b7cfab976f408858c28defc1d5166981b184f5ce9c02769bc9c362";
+      sha256 = "f1ba18d81bd4f7f96724126b880b0e62933f6ca3122442f2eb47cfa8b9f9e55a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sc/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sc/firefox-157.0.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "ff27dc99e8d598d92a25bc0f9d60abddc2191110d94509b60c68de5935a3b4bf";
+      sha256 = "939d5b2af952418fec88afeee03332815d8b1c10e66e23d0fba9db324b70326b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sco/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sco/firefox-157.0.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "206bc979a39105e7d85190b71b82c7b0debbe4219030c4276a75ecf8f14c7f43";
+      sha256 = "ac48616fa1c90d1a703a4024599175e60dce4d368c3cb97ff857cc79375c60f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/si/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/si/firefox-157.0.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "d9767e001468682fd85134c32a83558f2f657a574ad03777e3c79e5b515f3cf3";
+      sha256 = "6b7eed4f547e42119994fe5892976afbc2e873246ba6ea8331e9f369f8fd783d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sk/firefox-157.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "12f6733a410dbddbd5fab5f32ae4d1e675669c986c685d4566c8c50ad06136c3";
+      sha256 = "28d96949e295d0937237238792e3bfbcf5a824942b48070715e0b825b33c7612";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/skr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/skr/firefox-157.0.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "f91d2ee2e86907445ffb9591156aea8e907b2932aa84bd61ea9e2bff76103441";
+      sha256 = "ecd81849cf7d6c33097eac91306992a5ccc055cf7553ac9b6d4f4895ec1f4855";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sl/firefox-157.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "602e26d4ff1743371f002fac1a2ee845343fc7ba8bb20fb00484256adca973ca";
+      sha256 = "cb68b6a98671e56749d35dcb4c0c98672eb7fd38932cb5d0a62d904b6b796741";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/son/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/son/firefox-157.0.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "c6d63478dc63e8ca427b4264eb14714585476e802ffee3497dc5176fd3865368";
+      sha256 = "345035efc9aaebdc709a5d234734bce615b26906e62c7ac9111e568e927a8810";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sq/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sq/firefox-157.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "ace9ee5fed5e4dd69000aec1d5c5331ad5a0aeb8cf69f9af0ac2a131ccf6e353";
+      sha256 = "a6a6bb0816833f950f3f9b0372d30d8ba596ecd7c0efd09181d8d6d99d407c97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sr/firefox-157.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "e99d8b22113978a4e806107ca54a8e155a645046c6541f324282ca611f41dd13";
+      sha256 = "c3fa44d77278c60d8013ac20a2c463e75d2015c5d5b0dd0da3150bad2ea92877";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/sv-SE/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sv-SE/firefox-157.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "c74ddb47e59b751b8d226b8b30dfa8bd25f29f6ab269abb930e13aa243ba8744";
+      sha256 = "82c6d48ea178e2686c8720dca75884d45af49ef3d400b7342ce1ab52f10a1b1d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/szl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/szl/firefox-157.0.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "94120501e0a75e5daae26f2322319d10987a43a765ea5681f5bc9070fdd91a6d";
+      sha256 = "9ff16abb81374d7b3c4dbf6643dd5b4caa717bfe3e7fc3d143c0ce1540347335";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ta/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ta/firefox-157.0.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "aa3b695c442a21b6bf2071244057059d828ea9e423261606f2ad4dbd5a3b2195";
+      sha256 = "9ab1c7abfd130578811f7385a315c956a343244966f1cc1fe0e2db3886945618";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/te/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/te/firefox-157.0.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "f102d74e7a602e5bbe7b268c8385c08634646be229121235335a64c3247279ed";
+      sha256 = "84593a3bde87423b40176dc296df6a87ca29df6bf68fd78f313330d0c8212cee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/tg/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/tg/firefox-157.0.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "4a520a86921fb50781dbe3a3b349d82851831e8cc466602ed0e8829087f8e99a";
+      sha256 = "39aa4ef5af01ec255196c25f5f15c104956a832428477217e5687a5ae92e59bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/th/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/th/firefox-157.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "7f92deaac48c4a5e39cce72f3d1b8145aadf7910a08329331d40ee774dca697f";
+      sha256 = "b5814d60b106df6ec9ad96bef17dbf9a93c1fe455bc302011085389c86095131";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/tl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/tl/firefox-157.0.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "329441fe796cee0c0d84dee1e9a4bc512821fcdd0eac3d47e51ea1857d286730";
+      sha256 = "bbed13050e59e43ea170bfb2d8726551f1e5fda993c0604cd188a04ca327c4dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/tr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/tr/firefox-157.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "8056dc38e92873fe21045e98bed9ea29bd43bccd89f075bbd8d20e42eeccd448";
+      sha256 = "54055d01a325ac0c1dd2e968d01549d9ae697da0a1ddfc6cf45c879970686046";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/trs/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/trs/firefox-157.0.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "1d1633b3ef49b530a6a0452e348c798ec426fa155b558ebdc84cc7ab5dcf39f3";
+      sha256 = "79462d992f9173c79fe776ab9a44ae914d9cebc3587d910f72499250b372a2b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/uk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/uk/firefox-157.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "6fb415cf25dd87f9e4e205011a8029e2c4845198781dbb1913c8915e9433fe5b";
+      sha256 = "f97332d96c3e1acdd6df3a220662ad4bf5bbfb9843f0df213beed8b2c0e18b53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/ur/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ur/firefox-157.0.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "4c52790a6ed0cea6a970ed9e1f84b8ff1afd44bb6bd807ca5f9ed3ee484567bd";
+      sha256 = "85aadb7f16172a35b2921301dc7178e2277cc4f6d1c26abebc9174a7b1d208ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/uz/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/uz/firefox-157.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "6e882d2565b28497211f42f6f94a5b30aee64c36dd81d458272b59522b217844";
+      sha256 = "9648c686ccfbf8d54899f904daa897c5b418cc1bb0adae76b352770a819e22e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/vi/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/vi/firefox-157.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "be233a6277da52b414e845e5d82fe042ae9bbad4b0bba04cdd7b5abcc3d139c5";
+      sha256 = "8d1fdafd4e34d3adf6e8cea045940c88b4bb99e0b36c3e9b73eace5f488d64b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/xh/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/xh/firefox-157.0.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "5f48edaa89c3559859334bb82345736cf4fdf5635b43476aa94637d6f0f75e4e";
+      sha256 = "c3469041bd5fd58ec39a3c9293dc15fe34bb20ca54c9be5fc28716357a2d1d04";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/zh-CN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/zh-CN/firefox-157.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "2f7d52746cf96069cdb57e0f51dbb0e008c925c4b91b9338e99a85e51eee2e49";
+      sha256 = "27306f3e5a14030292787e355218e65b2890d585a185f23265fd38e542cbc1d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-x86_64/zh-TW/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/zh-TW/firefox-157.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "cca03d272038644a3aa94418718af54bcb7fd2c13a2ffb4d126e14155f0393a9";
+      sha256 = "b1d32ec86f9eccabff6bcb580690e83f4b29520d5684e078eca07507a579fab9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ach/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ach/firefox-157.0.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "0cc55886071717f29d4bba57b6305d3c28612a1c9faa3784bc9b9d4e5de63d8b";
+      sha256 = "1e3b0a0396b938f9aa461663b66351655b3c4026736094cf9cb1a37bb7bdf7f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/af/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/af/firefox-157.0.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "f2bc92e63c8a869adca3b43176c7aedfa303ac716df060837afa6e9e99e2cf1f";
+      sha256 = "3fe85cb6c1d6ec8d477835ad6a856dc537c6dbe25efcce39658b41c640a4217a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/an/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/an/firefox-157.0.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "f3c394d2807413cb5d08f76610b09e6f5f22ae266a997357c8ad0457a78d37a9";
+      sha256 = "42112e3d8cef186caf61770154daf7d4fa0696cdfb8e5991dcad260bbf1e3135";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ar/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ar/firefox-157.0.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "25873406973a34774b44654a3f453b9c1c39661ba2361e883cba8f7b485bd908";
+      sha256 = "cd1052bfeec4ad8c57f95108339a55da531cdd1dec2440feae89f57203c7a5d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ast/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ast/firefox-157.0.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "c14a709982e8d3b88f4a5d165c5423a08571ca25c20f7c0933eeabd4959e26a1";
+      sha256 = "66ff422c19607d1ce5dede36b5b12e686695dc1d8b78b224dc0488579d7b0080";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/az/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/az/firefox-157.0.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "cad1616eb25680a6f1849ed63d827f01acda0ce1fcd136539e25379b37d52b58";
+      sha256 = "2937fe6a57161951a6f23296ed1d9e8fabaed1320bbb8eaf5852092db26826a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/be/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/be/firefox-157.0.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "76a9e443c58a63e53fb7cb0377d2f9771578e001f1b0dbd03d2f5eaa0ca76c44";
+      sha256 = "6ead53e4e9f61816e4c23d17ca718cc94decd207ea402a23a684b54ee25af4d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/bg/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/bg/firefox-157.0.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "f52c30bf1541ba413ae7bcef3ba499b730ce8664316cfabd24073544a4dffcd0";
+      sha256 = "68cb727ddcb369078fa69a7715cbc8498960caaea06e9080fbcb4bb119610fe7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/bn/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/bn/firefox-157.0.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "ee7822f039406efc444091ff4cd116e0cff1ba186e781561bdf9fafad94e19ad";
+      sha256 = "5b4c2e0f3b4f788f51cc42ce9ea37b1392cb21e8e8f50242c9b29cbdb8494091";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/br/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/br/firefox-157.0.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "6d100fc9c5dda405bdf1eff6762681ec1b3eb936b9df4fda817dd2b543354ac9";
+      sha256 = "4e781b7bccb2a4a0bce512c7767b553576249e6334305331910f5dd23e52e471";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/bs/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/bs/firefox-157.0.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "942d1aecd0f25f2ee681c29c9f2a306f679dcbe217754dbdfdeb0dce412ce1e8";
+      sha256 = "419233b7cd6dd63bde437da56d0a3087ccd31081cf4bcdb2ee49be75aabf90f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ca-valencia/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ca-valencia/firefox-157.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "763ea81fe08aa913e92a4418b21fb4d858b1d80a7086ca04ce94a3bd8a216bc6";
+      sha256 = "d8b132438c2405674acd893bce2261f9dc950971730092a7e2cc92bcd218e62a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ca/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ca/firefox-157.0.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "6094b006ba6452484911da299d89b3e41a17df216566c6142673f604c28c0313";
+      sha256 = "c17c527034f1a1206aaeb3f0ea7d8c1f9cb1b0f572b76e8979eaf0ad55bd3991";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/cak/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/cak/firefox-157.0.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "521fa3a51cbb04837fee3c2179ebf80e82e57bebb8fe96c12ebabee86dcb6dcf";
+      sha256 = "da495b3258298e75d9673d4ba6e2ac7c989cb717ed4e01018499f0fb6b3c75e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/cs/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/cs/firefox-157.0.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "2ebac1c5182aa82dc34b998c142d359eb9f3443e1002541cec99fb8cd8e2b71c";
+      sha256 = "423cef8c49e736a7b26a6b698efc2f48d528a2b17b157af3b6dbe539a09b1174";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/cy/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/cy/firefox-157.0.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "ca8877268ebf72e9be14a7d777471865123f0966c35ad8f69c25822ea41adc69";
+      sha256 = "701b1c04186eacdd290c5323567f17ba07dad198d1f75a3ef16145f2c649498f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/da/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/da/firefox-157.0.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "c5a8d101b95e409a6a4de92bac37175f108bdde10f97a60a82179b3b1bed39b0";
+      sha256 = "f7f1d8043e3cfa801c39f0b3de99bc1a896f22c086f9ac36aa9eae0a2e075d2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/de/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/de/firefox-157.0.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "63d4949b03734f0fe0273ef3dce31d5a0089e234567dc67eae6c7f06bf532d77";
+      sha256 = "1e0a34b4f73283eb4fe88c877b2f770fa83a1e14f820b28cb3399d41af04d444";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/dsb/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/dsb/firefox-157.0.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "7693af6fb385cdecef4385186dfaad020d42fb57642e63093daaca84e4780a3e";
+      sha256 = "2a54edebff4306c5feec6eaf39651bc50aa6686223808c1dfc5dd1d1cb52f865";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/el/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/el/firefox-157.0.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "fd7aa6f729357d87560f7a7472c7e05e9d58ebc8cc66730a078b6ad7dba8d860";
+      sha256 = "6766c01e9547073ce3d80cba99c06dfea9a2e64dc4f32cab42ddd66279be37f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/en-CA/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/en-CA/firefox-157.0.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "7d85a46fea135b73a634ffbfb57b6390e2a74c9e63a2e8d905c3946aafd32c34";
+      sha256 = "48ed929e17f5c03b4e4ba3de7805cc0773afb09a8a3e6f87e1bc7d1f0d1d522e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/en-GB/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/en-GB/firefox-157.0.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "e2df1769ba5af8ce438bc079c55343783d7089ced007e9e3dcb0e81899a89fb1";
+      sha256 = "a6d512c064fbc3d5052e219a551eede38b3294d3f1aab65fb6135470efae07c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/en-US/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/en-US/firefox-157.0.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "ab705ced251327e99e71493ca55698c9b7c07c5eb219ff2bfd3fe497a6b0f78c";
+      sha256 = "73fc3d6f6f4d3fcdeee59db90156568af9959405120ad686e535f572995074d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/eo/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/eo/firefox-157.0.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "783d7738d1648bcac1621e663d9cf1092bac5ec33e103092d0df4bc79c98dfd6";
+      sha256 = "83dbb70f5d9517a51ba417aafcf2872a43e9a83bd4218819c0103a432e4294f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-AR/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-AR/firefox-157.0.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "d830a4722b0986ba2c953b5b73bd9d7c42ded8f05ce355b60d84271301c149c9";
+      sha256 = "c64ec4aa69244db2c879863749d6f6de9300ad359ac73026352de025522d0b1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-CL/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-CL/firefox-157.0.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "9ab6d21efb5ff35a1e2fea05168b2c11775d2c9ec5bcd5bef4e064fbf1d2db15";
+      sha256 = "21da233cac7d278bf0f5d407362970b22fb2a9b3407bea103e112059050c7be0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-ES/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-ES/firefox-157.0.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "9aa87c16c35d21246e89f31c285758004de31ba1202917769d8777e349ff1c97";
+      sha256 = "cb703b7c29390bb34a35f192ecff192142cb104561c083c8a4aa76a6223cc794";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/es-MX/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-MX/firefox-157.0.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "2dde303d5d00ecfb146fcbe5544be25a44017d0b4bd0d565d573c0d6e150c1ca";
+      sha256 = "0bf581e2393ce02d8f53dc283a71efda7d5df209087be97aeb6f0f8539540637";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/et/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/et/firefox-157.0.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "c8e9d0794c72d6474a5a8808e4d338c50d2806837c85e5435c61e5670e48bc0b";
+      sha256 = "f8adf2f265e0a8b8c3a4e3761c6d70a2df3006d7752eb9ed8702c0c151fcc442";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/eu/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/eu/firefox-157.0.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "67c45f90fb22a403533130443508b82ad6d5921cc3a37840c76aadb0128fcd82";
+      sha256 = "9ccf80964010bf0c23d2d1ccf410f6bbd933df7e140da6cfc6407c4ba9f0f00c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fa/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fa/firefox-157.0.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "6b04fca1b9d355582bd248ceb60684c97736cf9efd54d285fcfef79a9cab0d0b";
+      sha256 = "68b954aab00d85c1906a9de67b8d61292ddcc46eb608b23363d6ba5bf7da1350";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ff/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ff/firefox-157.0.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "cd47ff169b1ff15cbc138a9e3c286000cafe7c681fd3ae5311f0f4b2d8e1f967";
+      sha256 = "c3c2094f9bdc92cacc805328ceff767bd9ebd5926eb8c259692612342cdfff0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fi/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fi/firefox-157.0.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "8b555e3eebf534aa535f8225d8f2d1564eef895e6385b5d70d717bfce62b90d6";
+      sha256 = "38cc6faf808cbed5ccfb528ff5f46579f9743ab802cf1fed92682f8b72b12f36";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fr/firefox-157.0.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "ab95c1e4bf61821e7e620002b31fdae537a374b9cc36267b2f02a44555db9f96";
+      sha256 = "85271b4c304982e9a073a7d6f4608656ed2fda022c3dfb6bcfa6fe1adca83f08";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fur/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fur/firefox-157.0.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "be76bba530bb379309bf57751c6a4350bc2dbdaf0ab87134bdd3cd60c97e0376";
+      sha256 = "033f1f981e362585e5447ed2deacfb121402544974b5661da83b9a65ae080224";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/fy-NL/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fy-NL/firefox-157.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "ab10f3f72ebc55b25a8abdd603b91c457584ecf482033c76c5c422c1a3d1968f";
+      sha256 = "166f7ee6a9b0df54adab4c54539e44a002cd483ccb15d9accc09d903242d3c88";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ga-IE/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ga-IE/firefox-157.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "bba5baf3e03b0ed8886afb63da27f2f01989095447778ed4a860a48ce5aec14d";
+      sha256 = "793b452c457e64275810e41ebf425a8cf7087c86691a1e51f14eec7fadf02c91";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gd/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gd/firefox-157.0.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "79d1fe58c370d0d7ae6983d83803745da225ff1d7a0583888466d5cbf06b3a3c";
+      sha256 = "384630b6574df95219b27fad734edc670fe6813900d4218f4807567af6782ca6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gl/firefox-157.0.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "041749dcf63c2cd1afbbc265d78697a1aa8ae45786f8419ea408d7356a963e05";
+      sha256 = "cc4d0c702dc915422247e654936add05b63b3086cf23d440e949ad959339d9dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gn/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gn/firefox-157.0.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "de48c90d121d0ae38c52dde4c9b7d54a114cd69bfa9db80fb7082b30098052fc";
+      sha256 = "46cee9eae8b83ee25aa0806c33ae214601c2ad630805bd57e72f688778eb2cdf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/gu-IN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gu-IN/firefox-157.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "fda4768678141b203fb4ebd3bc4128539cd50d6473cac12777665bcb55bc15a5";
+      sha256 = "259cfd3343b4a869eb283dd7a57b342a76840b3d8f308a1dbb49e8179bf9a8ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/he/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/he/firefox-157.0.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "ae8fcd2b0a07bdb3de4361baf8ce50f55ce925f9e246979866fedee8afdd364a";
+      sha256 = "ed82674ae6fbf3661e914a58730374bf30a781568cdc63ae1c6abfb0a7db76a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hi-IN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hi-IN/firefox-157.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "6b51203df8bd71445c702de391d6401eb521b0e794d975b05a648d9cd43b5e0d";
+      sha256 = "1c935dac6c62952f6ffa0f7d9d880ff26a0158b449d149f7540b51ed1bdd9c89";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hr/firefox-157.0.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "56489ad6b6ea9a249e35160f997bff8b6fda058207c5b1b5e57e13c0e1270406";
+      sha256 = "b23197083317d9b0074491cd5fe9c065d5ba4a78a036617c3b07e175143cbadc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hsb/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hsb/firefox-157.0.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "614f7628d1e7d35dd97551882d932d22b812fee383e34428d396c132768a852f";
+      sha256 = "187febf4f2a1fb1ee86e8899bfa24a70dff58d866f125794639d0b9cffd3453d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hu/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hu/firefox-157.0.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "34a2ae5968f5299ae4c31bf0c32a4a5bb59fb9fd77a4147a763c960ae44fb742";
+      sha256 = "73d9b74e4d0db16dd6c15750e5bd961d54bb5e4a67cc917e77c2deec9857e281";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/hy-AM/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hy-AM/firefox-157.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "3af7a2cf7660b7eaee9607b8f50f59d287ad62ade8a4f9c245d1a89cef368d27";
+      sha256 = "3016cbb7aa66c1e4c2602e55e52d6ea90d347e7fba0a1fe4778725ab0c4a63d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ia/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ia/firefox-157.0.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "8d8c60ce4ba8478963269ed68c94f441cfab6fb776e945b29635d45569a2f692";
+      sha256 = "743d1ff57853daebe88d96c4e2d0ba31b2b1bdfe32c0ceec191141b8afce0aec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/id/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/id/firefox-157.0.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "ce3f2bd2ea7f2e3986a49fe751d248adda1eaaac5c6b5ed23d140ae54cfff155";
+      sha256 = "4aa0ac85e5a2f3f0d51b8f0c623d7391662c1eb694780ed11b09638ca6ad8712";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/is/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/is/firefox-157.0.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "141b1af102575b44425466616aaee62b4affce88e77d8ab27816376f22fda918";
+      sha256 = "8701a5f330d98db9e4210d42851e8fd9ea634a4b81316b82784e2211b6ce183b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/it/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/it/firefox-157.0.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "75ca3452b55e280b9bbb71732ab4f847dad5d3ed6db55dbfcb4dc6a8334d5f4e";
+      sha256 = "85f064e948e7cfc84466b81210db7a2f266cc17944db5a383fdc0e5c0e1e7201";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ja/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ja/firefox-157.0.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "d810cfcd357ea7522b47b72377b3a97045185537317079d80a36ba3cf9e1c9da";
+      sha256 = "960ec92946edc093e5884f9fbe0a06710c68d7e7db9b0773b3ac8c4164bdd837";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ka/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ka/firefox-157.0.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "6f27a4097a478cf7dde2d22ba50757e247eba92e36b4104f146dccec9e19ab44";
+      sha256 = "fbada6c7d85e5a870e323d8227f88599807606a5f4768d46f959493461fa595e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/kab/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/kab/firefox-157.0.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "f01d62afbc0cb36e12fd5c57cd8138b9e153942c0180c3574eac62c67bd41d85";
+      sha256 = "4a2d9b61132c5dd4255b0744d17451f37535c3b0dc6429674ada6573b4221a02";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/kk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/kk/firefox-157.0.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "602b8e0e37e335e24ae42c30a49611789971fac1b1fe859824b29ffaeb004d64";
+      sha256 = "151b6ee6f395da3c15508f0d9650edbe2be3ca708fc312f453851419ed54a41a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/km/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/km/firefox-157.0.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "58f2191dba9770fb7d687bb08edbdc4f68eb386ca57a4d82daeda755f3b0f945";
+      sha256 = "4b43404622923fc2ab4c9791ffbfee18e8a916e09b98b5efe2e0e602d4fedb7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/kn/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/kn/firefox-157.0.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "08d1ad9075b198ba504d0b34e98bc24d48101a401e9f9fda8faff39a9e9ca97b";
+      sha256 = "941b4dacf57f20936891d142bade90c09143a95bf42b59ddb5fb10c319089cc4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ko/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ko/firefox-157.0.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "37b4fb3be57476a3bb4373e72c26092482597ba2afc6ed7bf69046434eff467f";
+      sha256 = "6a14544fe6a93015a3e8f18bb3d924f7c4bdeb71b651c358bb7e1035a571998b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/lij/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/lij/firefox-157.0.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "e6a36f53f95144e699a8a9f3dc737506029dbbae98897e59f4befb594b62124e";
+      sha256 = "32469c7189b965473d3e018bac56244a3594ae9901e68d9d4abc9546d45d9154";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/lt/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/lt/firefox-157.0.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "f4237fbe6c8398033895f85042448da3bc54d974cabd8ab9dd9be0a8a60275bc";
+      sha256 = "fdc8dab7e20ca6af5a7b4f8995a798553f80d0d3d6c84113c6ba83d7174e060a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/lv/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/lv/firefox-157.0.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "55073915e3e9de894ed92a1622a3b88c41b062222c2512ab58f5f9d9e5bc951b";
+      sha256 = "d79d9c2418cea7585ca16ba716821d8b867460b4408b7dd77422feec2baf3001";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/mk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/mk/firefox-157.0.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "fed592ee8169601a0284eda580b4af8902bc7061251cecaaa43e9d9485234207";
+      sha256 = "1f4e0dc0cdcf80aed2c42259e7b71a11faccd21948d29be481974361d05f7754";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/mr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/mr/firefox-157.0.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "d606eb71050ef1fc600aa9ae2503c98306d2ec272cada39c3a5fee5b57ad02a2";
+      sha256 = "bb6dd299af53d62e325cb976ec19c210d89aff7e9c88ff9c4e26bccdf3fa83de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ms/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ms/firefox-157.0.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "ffd0044c2a7437ea7844b12adb6dab6d80985ba8c9c1ddf1bd3255a8be698e87";
+      sha256 = "656b37ce0129a6ba0ef7f872a023c7c47ccb676d5a47f97e2610d9abe4aafa60";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/my/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/my/firefox-157.0.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "7f6b82aa110f29dbf773779caee5ec1598e97499530d16dce6e08e449d32c2b8";
+      sha256 = "aa1e5c30e65d8507c9ff3180962fe2d053e0e1cac5c07ac00afa5ff4e3942607";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/nb-NO/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/nb-NO/firefox-157.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "a16d4f4fa432a6a51f6a070caa0c46b5fb3eb15e9b51a6d81d80de4ee4f7bd96";
+      sha256 = "12284f84cb3a8517bdcb1c94fd2ff8e1b716bcf7ae017e170425c4d249f85016";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ne-NP/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ne-NP/firefox-157.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "3b70e1e1c0debcbdb63e2bffbd7372472909d5c5939997e0c13d18be4f5bdf52";
+      sha256 = "9bb849c8268241fe52c65e9910978c5d99253ff1831ae6bb364760edafae4a59";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/nl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/nl/firefox-157.0.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "d96bb48a8fa01af5c0cbf4e8af6e32d9244abc9f08a99d70f8889fb870ef1e7a";
+      sha256 = "be34de3a2b771396073265195a79ccd7e3581664105357849c0c751263462f62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/nn-NO/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/nn-NO/firefox-157.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "ac45020ec88a869c6b7fcebb3d8ac002240c6b21f85cb14b6c911dfa66ba41f9";
+      sha256 = "a7a0037454d829d70890b94e50c888ab528a4958dae43a7976ad6cc58946cdfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/oc/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/oc/firefox-157.0.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "95d110f665278672d1ee2e3d810875f0791b1e2e5b44ea0608fa1399e5862673";
+      sha256 = "0abc33778ba2a95c39b829d8fe3adf3c6dcf5eccf59ad9c1e4e4e209ec5d2dca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pa-IN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pa-IN/firefox-157.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "6b0c76b5793bb0763201b07fcf1b63a6139d646671540ad85b53772acf79de08";
+      sha256 = "7af548eb54f4adefbac26285483e92f2ca7e95cc2ee9f5e26f518cfc04f247d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pl/firefox-157.0.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "70c3cebdbe6499e0c4cdd9c17baf971e8868297aeefca6070370b41e1903eb9b";
+      sha256 = "a98236d1400208145a8f5b325f0df78ec7aaf74c23fad3e16a9e85df57ba0dd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pt-BR/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pt-BR/firefox-157.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "0c8a7c2d86ceed12520be16d180b86500dc07749c83bd71912e75747bdfed37c";
+      sha256 = "e2ae1eef4a4699715ed3e86f0afa28646907b70de25b9ac43262c4d403cdc6f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/pt-PT/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pt-PT/firefox-157.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "e37f5faad8cedf35308fa39cb1df676e0d7e40b5c3ac2227cb75ac7b33a50c12";
+      sha256 = "6328d17ea0a4b173b9cb06e791be7031eb2cbdfaca6527339ce05aa29334a09b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/rm/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/rm/firefox-157.0.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "9e9110f3e8b86a33016042b028a7a68f7489a6dee94e20e0ef15df77bbda5f33";
+      sha256 = "8b434ee418847fcc70bedc32eee1bb3d363499335b998d46f1691a89889b7858";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ro/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ro/firefox-157.0.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "2bcafb61ecdc15a08634e5f46db8e5c9102e27a8909dc0dbb3f972528b5b2bfe";
+      sha256 = "8c9a0a34dd6f2d73fa346eacd7785c983d57c74a8daa757f2d7c49a1f4792c09";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ru/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ru/firefox-157.0.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "902147db4e3961877cf37ac36b9712b692e087864f9af6ed2aeace1f75d555f0";
+      sha256 = "73608f2a141084aba8a9909092146371b6693b70bb786720a03d40385f752bd2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sat/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sat/firefox-157.0.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "12ee23df157fcc8d4ece7c4708effb54612f30e564df26ab88e4171404b1e4e3";
+      sha256 = "c48ea83631098c0c1b641b8a7d684f989a3cb1cbf80b4853289575ad3f5c9747";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sc/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sc/firefox-157.0.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "2146b1fb861134cf8565e7576ca04bc5c4de134bc06a5afcb1543bfc3b5eec0a";
+      sha256 = "cb4264149d49890622d3e95a48ba9d653eba615a19c6cf362c9a8428377bf271";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sco/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sco/firefox-157.0.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "a61824d789f0e541122df609efc079a3a76115c488ed3f19d5d43df6d69cbd47";
+      sha256 = "dade2bc080d7530282cb490760e01378e2921bc825cc4b770f366b2b809c3f98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/si/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/si/firefox-157.0.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "80896c10e9ec9dfbf6cd64432a1e47427cabdfe8b3ef837b818c0cdbd196d019";
+      sha256 = "b03c143d0bd58e9df1d9c7f0023b3874b6142c58caba11c8c1bcebd486a11976";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sk/firefox-157.0.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "0e516d69b9349eda310fb82681048161c3c2e93bd2663f35c6512cc05b2f1bec";
+      sha256 = "4f6513d1f1465693298aabdbc87d917fcccfb96cae4a9bba7d594284bc4d03d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/skr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/skr/firefox-157.0.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "620a1fc5977b47e3b031841a000a8ac444307622a471cf02a11a202f19bf3818";
+      sha256 = "bbdcd8dfef5805d1e1e976a110cde5e12be7ad66658d76a28794d2bbe6f08621";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sl/firefox-157.0.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "983b29252ab311abb540e8137588b4afcc188d7b75004a45af0dea48ca633409";
+      sha256 = "0eaa78db66d3a3ed7c805c2bae4ef781cbaa552062a6c09369b3fcf24c52971b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/son/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/son/firefox-157.0.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "5aee03d62cc08ddddc1489a2c1a5c7f44eb4a46557dfc03271da1586271493fd";
+      sha256 = "094ae6411cfe4e62dcb81615aa833d1f8090ea4352afa41e032eca23ba54d7e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sq/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sq/firefox-157.0.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "d5683c217c723fa2ac357ebcebb8749013ebc4f20dc6bffe4e4d318b0cd017ec";
+      sha256 = "178ff1cbd33f21078ac07789a6b922b9de8ac4eaf6808935f9cfc9380a66cb62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sr/firefox-157.0.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "07d8bcb4a808661cd0055c1645bf177e90bbe438bab390a749d833516fe4b820";
+      sha256 = "ef60adc03e28df3d7c2344c201f937cbf8bb3fd6ebc64d3000df02b02c5395c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/sv-SE/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sv-SE/firefox-157.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "6589559cff151c176b67f0e4eddc5e9d2fb900cdfe2aae250a605df93d76872a";
+      sha256 = "2c5e1450cd97325bbb32e6db153c323f00534d205c078fc2ddd2c5d813e79b0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/szl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/szl/firefox-157.0.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "f19ed487b5d7f3265130d4e57745eb085ed2ec2a678ed9ea43736aa9e1596942";
+      sha256 = "db8c56cf98031ba1138dd994df446a7dff75b507abcb34e5e92f2ecffffd243c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ta/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ta/firefox-157.0.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "a752a40e4c99fd37f2874d64752981074a7e77c7bf468831ad6bfd9387a93536";
+      sha256 = "eac6786f6d9308924a3c418b0f9c797818a9a1339a4956c0b32573024cab809b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/te/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/te/firefox-157.0.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "c7055eda1a81bf0cfd35bf12625d09c8933c2300fa4c6a8febf979ab832f1ac2";
+      sha256 = "3d631e6365fd6eed53f9642c66334f66695d85e6ee1f176521d43d739fff5768";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/tg/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/tg/firefox-157.0.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "a972030563497c533737d529c0b87e48dd5577f3c3ab94acf9dd167502c07cbc";
+      sha256 = "6c36e94ce5873b72ef3629b9421aaa6873ac15f279197eca45ac6a9baa3db162";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/th/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/th/firefox-157.0.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "4c094a957ad1899f8daca6e30d6d62d6ac03ed68342e440bc4a2cacea1f0f1a1";
+      sha256 = "3d18c322668e25711eaf5e4afbe4d95d586b1458808bc8131879a6c74a872cb4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/tl/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/tl/firefox-157.0.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "e198f6b760481a5d82527a1a778c59404a316f80c5a49c6afe3ee9d9fc272c06";
+      sha256 = "455927cc760d02cdeb58180541649f51769807097164247f65ffabd209d43aaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/tr/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/tr/firefox-157.0.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "f966f210dab1b36d04f7fa797424c0a5b41418dc27a5535267c09d2284de8e7c";
+      sha256 = "92397773c09cb15f2e123e5e21d130ba6836183c4c079de8510abaa28ad793e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/trs/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/trs/firefox-157.0.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "c9693d417f39042b233e110c4fa3cbb53007040301ec80fc2a5cecbb8c906b0f";
+      sha256 = "e6d2ed1cca2995365c60114fb1dc4ee47b3f86bbb97567ee498c883358a1e53e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/uk/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/uk/firefox-157.0.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "f52e4c2c163f0fcd83ee72cdf5942180de47328a69545f3364d3783e637597bf";
+      sha256 = "0395a3a11878af8c938294e04703e15ab78779dd8388811dc939f03505721a2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/ur/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ur/firefox-157.0.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "06d6e23f31c91683a8275a1a89a6a8b4d3ae3e59dbe874fa4671c1bb2b14f119";
+      sha256 = "4a301b89e0af7e4b66f90c675d01ec08c437073c31c508238ec3702df78c76ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/uz/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/uz/firefox-157.0.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "e5c32bf8f72a62da3b9a69c671c71dc3bab5144cae61bbd1ded5e304242c3265";
+      sha256 = "81ad8f954cfc33ab95a735d55347ed22cdb32ac1fabb0e38ad4321b0a17f8356";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/vi/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/vi/firefox-157.0.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "f33363b735e719bd11a9d87244471069900ca1280f475261478ad8d6bba184ba";
+      sha256 = "269011a547758506041a2fe3c22327dfa78f2db9c97f19df2846e2ab36d9e36d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/xh/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/xh/firefox-157.0.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "53e75d7b406f37c8f0a81251cfc4fb014aed337de1ec5b272817a0e4200772ae";
+      sha256 = "6e179b04251f38ed69317a976e59ad2bebec51ca0c9324ab9f333fc86feed648";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/zh-CN/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/zh-CN/firefox-157.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "2de65080ce789a7681cbc2c7a40efcadb8fa72cd366a706dda72f414707d1b01";
+      sha256 = "a9c2dee1c1f0bcd495c7cf9f63cec88da32728e03e98a62cb0410ad0a6096845";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/linux-aarch64/zh-TW/firefox-156.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/zh-TW/firefox-157.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "90fe92d640541ba271238135a1e68a0abb91e4be154860ad82d4f22270b30c4f";
+      sha256 = "1f7a396aebc10514930f70a1b1f6ad6a71edcdc88929900203bec9a90ec3cf07";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ach/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ach/Firefox%20157.0.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "30c9f1348828c0780d49f1f0e25be765f2420e2a8963e567f993398c00cf0af6";
+      sha256 = "8e478415571428159de7451eab9ecf1426430ccb9686612cda4977af29f23b41";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/af/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/af/Firefox%20157.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "9eda388b39d5370ce34338e8ae60ae16f815e5e1b67b980d2dbb5af66ba6c214";
+      sha256 = "5194d84bcad993e8001b73c6a3bb7083a5ad656213a2fd730a1384d40a3037d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/an/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/an/Firefox%20157.0.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "7936ec394517a436e9637a0c15b0e4fef4a8d316ca9ed0c38f760fe46322d10e";
+      sha256 = "7865911fedeaf40027b6f7fa0708b1aefdd1f327093c278a9db80754e42bfce4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ar/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ar/Firefox%20157.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "e199d3189d3caf944a50e953562691d5507e76ed99000ffa641d2a121b23cd20";
+      sha256 = "127ae6168fa65d517bf845b7ce4542b8b31f8def5295de15c630bfcb0331bb1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ast/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ast/Firefox%20157.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "a7665418c070341204e6e4a7f1d05fc8aefdcb381c891776b62f936febe7ca82";
+      sha256 = "66c524a5d0e23b215466aad165a273787267dfbb85dfdb0d883223129abf1b03";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/az/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/az/Firefox%20157.0.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "6ce9d1bd2745de50708e32431f19f80f264684f79995dba52140ccc9b62c6758";
+      sha256 = "e1ee5454d9e23fad4b0173e196adab98f68a7978b9098373a7925485d4bae67f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/be/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/be/Firefox%20157.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "37c80f5b285c21ad603f1f79a5c811283305cf559a8bbe474019e97de9cc3e96";
+      sha256 = "05bc73c71b6041ecf078ef4ac55445e1cb9997c75893ee8a9dc37ddfc0208c11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/bg/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/bg/Firefox%20157.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "af6365e3585b93d90eda49bf8805834c1f1676368945d9b8d50bd80594642796";
+      sha256 = "890c86be3156275b9ff0b3936deec018f0309511c8d10d711ae08b47d6b34ace";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/bn/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/bn/Firefox%20157.0.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "c29bdb758c73f127102cb2f51c27a9a7af96fdb05df8e5b0a572652499a4dc1f";
+      sha256 = "b5de910e09802b36c2a8711dc5a02a6f42581a61c5beb293ada4fd92d7699212";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/br/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/br/Firefox%20157.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "2068ee1f277ce3af5ec951b87a52a244f3444ca2035ec87cc017e068f18205f8";
+      sha256 = "961b134f6bc5f7655b077feb04a2daafa5632b64f1be4a1aeaf6035c40f4f5c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/bs/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/bs/Firefox%20157.0.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "2682619d61202a5e4d2f5fe1d0284ebfcde64401acbe64451b3a0178bccb4c10";
+      sha256 = "1b7e03fa6407b8592d689ce666b84d2ec10f500bbb6f214a8658659efcf4d4e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ca-valencia/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ca-valencia/Firefox%20157.0.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "ca597206f941c0bff3bbd6f7b314f139eb9d862de3c96fc7c524afe9bdedaeb3";
+      sha256 = "96c0437447e3f683e7167e4db4d6839c2ba44f83ed71eaea92b44fc5c1801bac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ca/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ca/Firefox%20157.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "74ff817df1c11077f252801b49cdcbf99de6bf03b1bcb8f00369d04f090cff40";
+      sha256 = "ecb1114dabf7e4d36e5dcf646175d9ccd667192894f7c0a9fd38c564b0fecdd4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/cak/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/cak/Firefox%20157.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "b29de3067e5a38e50af71326a09ae4741bddbc3af29498232b76387aab53e38e";
+      sha256 = "3c29578eb3958c40f927238cf603c69d8c4431caea8d14b1625f53050f4eeb63";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/cs/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/cs/Firefox%20157.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "9b56c10056e44309d244f81fe82bc664a9cf7242fa547e91ed14baeb4136270e";
+      sha256 = "0ceca68a173c89497d18d556b356e1f604b08c18395d436842a96a64534837ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/cy/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/cy/Firefox%20157.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "b3dbd314967fddb5f0969cd8da58cce4f7dd9c6e63c6f3761da9dff0a31449e5";
+      sha256 = "057d24155e7ee8a89edcba80858476ec6303173af0b305d57bfffa4a5613a07c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/da/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/da/Firefox%20157.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "d6caca7b13577400395a61de72a27ae90316990378316dcb9ddf1029d7f65bea";
+      sha256 = "d9b4cb4085d2cf744758f051cf132da77520cf1c3ff2886fd984b350764a3dff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/de/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/de/Firefox%20157.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "f8d09920bf649c8e8daaf87290ff885204bda01fdc2aa77c612a34e7dd9ac157";
+      sha256 = "5334c43a25e38d2e823adf68b8b2e72a25fa222610ec7a6e908f81c5942305f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/dsb/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/dsb/Firefox%20157.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "616a34fa67d917b8116254a36cfb018d46fff591d8e9d8f1a9352c4686290500";
+      sha256 = "f303044131598175b70116754ca4fcad66cdb19113890bdf8cac332e5938250c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/el/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/el/Firefox%20157.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "24c6edce8c95848c0663abb573117b2fc40ef6416f1968176221843751d70f78";
+      sha256 = "5fd506c094076419127d4c7a72e1b374d878b4b1e748391bd21717c82da956db";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/en-CA/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/en-CA/Firefox%20157.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "8924d294cdf95a08071817553d53c60ebdc4352102303a331b89fd66f73c5e8b";
+      sha256 = "176c969e1af050e4967a29650978da1eb39431955a1d8d41deb5d5265ec405b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/en-GB/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/en-GB/Firefox%20157.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "2c783abdc4be4a154444b256cb68980dcb951265a0c3c8324eb10fad11195794";
+      sha256 = "9185cda3643e5cf86a2885821fd1f185240623163e3b6c52ff4f627f3fb2b19a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/en-US/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/en-US/Firefox%20157.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "7eda94829670b892524eddfee575d16fe74b9329d3d0795367cce035207d34a4";
+      sha256 = "df6d8c79b6126bcf24cb70ebab9371916a662028e2d706e462d432e78fdf396c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/eo/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/eo/Firefox%20157.0.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "568d5a2158d4492411bc37b28ec9542f9009e84d02c14553071eda8dafcddd44";
+      sha256 = "8d8568d2fa0e65bc2b0c26450dc7c49d73b15c210a1a29700a5b93763dacd86f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-AR/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-AR/Firefox%20157.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "db2671ae49078e6ae632519fb2b714d91a55774c369d43ae7f2752a836376749";
+      sha256 = "1d628363e614e4792d09cea140a0d8e8b14f7f70f8ae1389639e693434e5323b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-CL/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-CL/Firefox%20157.0.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "1c3af4a518bb44f629912bda8d375abd0690d2d37188adad17a56965e58fabeb";
+      sha256 = "b387eea5e450e1e38472c77cfed2a5bd13adcdc32045fd4fdfbdf1968caaa74d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-ES/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-ES/Firefox%20157.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "a5d02a55ed0d20d08274b18089f09f114e2ee178e5e2901a5c36b67842024172";
+      sha256 = "b9b536e0b88cfc2c60d84c273e982196b3477f09502c3f908097a88679d53327";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/es-MX/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-MX/Firefox%20157.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "654301d2c0681853b1316f35f6ce6319a040697a890949a52f58eb9d3f0ca7a0";
+      sha256 = "1b0df1df2e81fb33483e70c7396a9e751e292900769ff05c48828bf83dc019be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/et/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/et/Firefox%20157.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "2699ccf28c97903900b2ebc01edf9ae682cb4ef3245cdc17ad94e4e879cc68d0";
+      sha256 = "578bb8cf40bc489ea38fda58a7e90596e828a67e11977506ebc594f581ef82cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/eu/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/eu/Firefox%20157.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "0b4e5cf2b5439c9dccfffc73a0b21305a530607230058cd87437fd565664cb7a";
+      sha256 = "3e9aa4970b6fa992df3919a609cc62919665e44c541cf7b23b7a168ca902f9cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fa/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fa/Firefox%20157.0.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "20e0270557e39c489e8d438478ec0012250b310fa542171199ed392a214b6fdb";
+      sha256 = "1bae076bf560122241c824e29511f5ccafb41020ecf7d93555554a373a5ad201";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ff/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ff/Firefox%20157.0.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "df21bcf870919c92149f8331589bea602417fe27eb496b1b5c1cc06fa35f6f06";
+      sha256 = "34f4a140fb9f55040b9f7cc7ab9e5509001aa680dce13b6bb4d6653e5816c912";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fi/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fi/Firefox%20157.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "864f4c500f1875bcb7cd470cad5f4cc7f8c6f4153708cab9b824eb5e146c8770";
+      sha256 = "ff68824653b89acab9410efd490afb1dfc6d8de2b2e9988eb40402d14c5e77b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fr/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fr/Firefox%20157.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "8b6fe27621176d5da207f0ba6850109523eeaad9eacbe75749a1b588ae0cddd1";
+      sha256 = "e6f491f3d2e13100b0323b46a755f46a925795a0790f45bbdcc15ede9265096f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fur/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fur/Firefox%20157.0.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "14a95acb6426dde2ca5d8e639f302c54ec8f2bbac2b75e0fd2303e22695de180";
+      sha256 = "2f9702c21db370a8a717b00c06b3c0f9146a48ab07b5d06077b066e9f6baf1b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/fy-NL/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fy-NL/Firefox%20157.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "f86bfa1d438108252d3ebfa11ac8f1b7bf914717bb76d5d2df36280a0962129b";
+      sha256 = "2b278b907dd3082df3d3745ca92f80b6a67ceab6ade573983a5a8f3f86a144ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ga-IE/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ga-IE/Firefox%20157.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "4599152b2971d9760614332b087ee78d45a2e9ff5b9158bf09df1fc1a2d3de39";
+      sha256 = "72d32a8b44225b6353e6816a76e552ccd5447fac0399670301b08f1a731cfc59";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gd/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gd/Firefox%20157.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "474b34047e735d31ab7c04f6607186c37651006fed086bb13ddb8add46aabadb";
+      sha256 = "ead58904e56e19c37a31a444fb3131712891a097393be538d83fa2ba7961f542";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gl/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gl/Firefox%20157.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "3fd88ccc3a91113b9f9521820d43c6d1160ef9f845612115d84a22b7adecda99";
+      sha256 = "51cb30e7d01553d2e1fa9e69e39c5ac79253e90192830a89b9b666cf608738d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gn/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gn/Firefox%20157.0.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "e5c76753863b98d6eafc119e1ec993981e082b5317b910e80bd2b98b53d3b5af";
+      sha256 = "623b229e942e6422b50ff3ef388aa54680b5c6d56b72e94b02264ebd50fe2eb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/gu-IN/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gu-IN/Firefox%20157.0.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "775c2fc6079f2c8c4fd39413fbc584fb0d7a43c71a0879d82b53d61d688f7216";
+      sha256 = "4e175def88b4fe6d40da2c52d7a46a8308207e6d8ef77c9728ea5cabae2aacb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/he/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/he/Firefox%20157.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "501ebf7d1e9911a42a4cb626b2519cd653e2bccce460586603b11a00b81e0c50";
+      sha256 = "98d766b7e9180e64d4caf22840e66a943b5939c58bad519bcbd66328d604942b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hi-IN/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hi-IN/Firefox%20157.0.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "dc7e536947e7235f97b9e0edb9ff0fdfc8d32e9b10d06248e11736613137d620";
+      sha256 = "c867104f687be2abcb5bb0648f2d8835b98bbf1d9fb5ac1e15ce86c2b2dad3ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hr/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hr/Firefox%20157.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "9ee315eefdde7c29626a974271d867b1c7ccdf91114eb8d774b964e91fd98176";
+      sha256 = "0aea95f103c109e59d27f909a9c06b846a47bc8df0f19a06fa593434d5097560";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hsb/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hsb/Firefox%20157.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "680b4bd4a7e9bfd75250cb752946e61d48fe16fbd702cd0c82f5981ecbf78c67";
+      sha256 = "477660888bce297e3f428df502444ed6da961c09b18fe261f3c56714d4588741";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hu/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hu/Firefox%20157.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "6700303149e57d1bcec62dea418bdbd62d07e5a27618ac6b2554e5b238d6abd7";
+      sha256 = "f80effdbf2957d140d2a9bedbd8bf311850f61f6a3a8cc86e2eacdf8c2ee2fc2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/hy-AM/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hy-AM/Firefox%20157.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "2809756c0ad545fb001894f855b716ec3666b735c6951bda62af563487145cfa";
+      sha256 = "2a2e616de432b9b12150882fc85c1fa8fcec6671b358546a3d858303326a524b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ia/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ia/Firefox%20157.0.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "2830d15c9b13bf805dbcee880eef399886d6ce0d594b6388c882f57b84dc8d92";
+      sha256 = "5fbc6c1ee83325159e5ddce9b57816af234a3b6f6540ea4fbbbe5772820286c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/id/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/id/Firefox%20157.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "a5f48e497904a1a246d0caa779c05c773cfac14ae9a356a579a1a136def969c3";
+      sha256 = "0f70f6c2ed3197541f41edbc6a7fb47698325925995707878361b77c5659b59d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/is/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/is/Firefox%20157.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "f16a00c4db599afcffab7996d21b45c4d110c3cb2c5fcfc2f560d7b1785a81fb";
+      sha256 = "d9ed18cec786734c3b5bbf6536c5480de1ecfcdecf2df5abe39c3127c6b0827c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/it/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/it/Firefox%20157.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "58b33ab0366d45bfbf24d6eac9bffd2be933377ebb16645daa496e7e154d8e1c";
+      sha256 = "e86088d11659c2787d074dbc76eac936f6a271c7e338ef02f7b95fbe9489e58d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ja-JP-mac/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ja-JP-mac/Firefox%20157.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "5edb91726f9c01414b6fe68e48271b86d979644a521e1832deff148fe554010c";
+      sha256 = "9ac2036250ec29b0e544bef37e1a9f43048e534974b69b084c2979c43fb571d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ka/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ka/Firefox%20157.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "8d4b3da4fbfc8215c516b7bd06b6827d616a541d6a6a244e39e181d24fec0401";
+      sha256 = "0c269374b2821613debb9e755fa48bd046dabd170df080bc0861a28cab590bfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/kab/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/kab/Firefox%20157.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "ba15fa7b5e5819a6e79a18908f282028f1cd05ed4cb9ff1ac34201ef7211e61d";
+      sha256 = "bce5b6514722fbaf104af2b71297dc4c931ef8168ee7260e1e66291136cf174f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/kk/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/kk/Firefox%20157.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "9f06396a5468254b6ae8bb24a4a138950cb51fc756438c04f1914e80d7f002ea";
+      sha256 = "5bbdec125ca40c0396e486c434975d4573a07738507bdc792446edce35a5276f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/km/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/km/Firefox%20157.0.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "d72887861a807a1068c5002b092ea0efd0d2095c60d857a03c36cc84cc8c4224";
+      sha256 = "605850ceeeade3b54b51fd56debf8c6ec6fe2edabc8377699a64034ad822bbcd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/kn/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/kn/Firefox%20157.0.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "64dfc0158ab66fc5e00b75fc38d1aae2a3d04f993c4ba56725357d1d086ecbd3";
+      sha256 = "cedaca0c1ab36a6ce062bf9270f30eae76fb22ac884207978e8384e8dc221a27";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ko/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ko/Firefox%20157.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "50286dbb3c27b511f7175b5402e229a6e68afe9bcf0349a5ad93f7e242ab4864";
+      sha256 = "489ed37939f23be0e8701b26fdf3aeb42c3438852d048d6a0a9fb6af0fc060c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/lij/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/lij/Firefox%20157.0.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "9c3d4c46bae32ad2bf0c4faac2d5dc67b0d12fa1d9eaa6d52b13cda825cbaa71";
+      sha256 = "106e2497095b4eea875abb878eb008bcd4e3da6556b88744b4a65fd75dc182a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/lt/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/lt/Firefox%20157.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "203a16b2c70328e8fecd35b58533a0cff3014c8ef37013623fcb492b07537ca9";
+      sha256 = "84b86e1805d7935e25b670ccd1d62faff0426fcdfcd1358d6336049236998dab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/lv/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/lv/Firefox%20157.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "e9ebcd1cb344da5f66ca6fe0d053f30de647e98fcf02934146df96867c501f1c";
+      sha256 = "aa16346c038aff4bebed89b5dc85227ea0e8edbd08d91856d702e00284d74b53";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/mk/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/mk/Firefox%20157.0.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "3ba40866ceb18f7511d268684f0ecec8e23115e9492d3fe7e8b6a27885ef4803";
+      sha256 = "26cc350181af2687459f883bc3a0d4f9caf79c1a60d7af532b25dd58fe9ffa97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/mr/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/mr/Firefox%20157.0.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "d36215335f85288b634df7e9deef0667ac0861cf51a67f8f5d8219f91d3215dd";
+      sha256 = "51153b79160fe0240e9ddd74108fda5b3269086ed9af7c19d7c5be4398b18dc8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ms/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ms/Firefox%20157.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "7f6e973cc4d056056311464c53402c9eecbb42324c4198a29bcef1a8baa97067";
+      sha256 = "a2fd4ad8f63e4e7989c8f3adeb47e62925f558e17d5e4d6dc9b1f0a7dfb1feea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/my/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/my/Firefox%20157.0.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "ce70d4f350758a16cc1f20b48fa2baea89d6b12a7aaa3ed7541ed2a4b93a99a7";
+      sha256 = "02ec2c07d308d3c76fd53ef66e06ee8e0e30919f2adb2f01d3df2b2318357ada";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/nb-NO/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/nb-NO/Firefox%20157.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "080c1a3e6961f2709bbc14f6df3b2a2b64c3407ff8ec14b5b6c6ac2ade1de382";
+      sha256 = "e83e330312e08618bf5a413c020d670d168635b42816ee890f715036432e7b0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ne-NP/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ne-NP/Firefox%20157.0.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "7a6ec7837d315809a71d96fd9ab0ee771cfaa5bea9053e9a445c5c09cd210c26";
+      sha256 = "74c2e255fae98ef4a4653108f1a0e45613a370c31b742e3d0bfd44fe0a34c633";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/nl/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/nl/Firefox%20157.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "1b34f05dd08ef0ee14ff9f6b3c2d9def24a2a6cb5c7801f5671f6f75cb08211c";
+      sha256 = "8f2562ed624534e559bc7ca1553e2e8b1d13c1355df411ee8d78bdaa5e6ba490";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/nn-NO/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/nn-NO/Firefox%20157.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "b7752b6eeb9667261d3609c5a9fef83ba06aa6b58607754b9b58b7b2ec2ca88c";
+      sha256 = "c874707a564ca6bcad08d39c8808abd286d1ddc8dd91fc8a627f576c25f4a6dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/oc/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/oc/Firefox%20157.0.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "ce43804b4ba17ab8957311b5836212432c1983964db0778ed2a86af614822aa2";
+      sha256 = "74d18e5b92ebf26b0eccf97a321152ae4105c8664331553657862698cb192d4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pa-IN/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pa-IN/Firefox%20157.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "a6926f521f97d265c650580475bc96604a8343a4c329f4820d2dd7cf628a6b13";
+      sha256 = "9a38529ccc61610923395cb85327a1c1fc581adee07c9539ac485056360e722c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pl/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pl/Firefox%20157.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "f17923b93fed7ab52628e9608f629580e3e4ca62e69174e464a00f310213d3c3";
+      sha256 = "bd1bf63b7c75da2cc370729879c9cf937552d3768934b3af7dde28b1ae5f6ae7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pt-BR/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pt-BR/Firefox%20157.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "cbe9b9ec946e90e5b757f13f65d3596fa9c4d0196701fe1c2fdb5e6d070dffb8";
+      sha256 = "dd905faf274e4ace417fbbd89a31742d08dae547418744c2c7dc14c20c7754f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/pt-PT/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pt-PT/Firefox%20157.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "f63b0078b6c55639b9ed06e97651473f3cc2cfbebd2f69f7819e61e06767accb";
+      sha256 = "262e8f45babcd21a6353610cf1b8a013bf9551f581997f075d91fd8f8c0c4209";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/rm/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/rm/Firefox%20157.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "9e4f437296be2035a7b5c8903c741a8a58aa375dcc0fe68b98193df0d7380064";
+      sha256 = "0c1907fd0f040db623970b37a2e9657d29cd9cb1677bf61a3657761882d1cb56";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ro/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ro/Firefox%20157.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "6021cabeab5d2ca5d27548c86326c81e364a9c23d9de570b02c88fa764bb5f1e";
+      sha256 = "8c22f8053c2eb802f89084ff1a8bb0a15c9cf8b52eda54c74c8df6ef75a30c35";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ru/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ru/Firefox%20157.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "bc768285d00c4eda8e81718459b42aee63b4597443a12d945fde7ca2a46f0a8c";
+      sha256 = "2a7cbf9dca9f99b7c1c998632fa811563a8412b3d44e207e00f47beff2aa1921";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sat/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sat/Firefox%20157.0.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "8b7e9b489a73de5b54b31df402661497e060f72064f8d1c8332599a086aac8b5";
+      sha256 = "801d437625094194aa974a4977b61d91fa94fb753b18ddfe522631bb300e75e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sc/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sc/Firefox%20157.0.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "fae8cc2b256355f5a247e9f2826b1d0a55346c1204179bd1b7096fa53e1754b8";
+      sha256 = "5d494b6df4f0cb79b129ddca35b97e87f3298bb02cd557b0d53071d94fcceb00";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sco/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sco/Firefox%20157.0.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "131cbfc8f67d24bb87ef3b19975c8b33642674693882275dca759708868017e9";
+      sha256 = "7ccca47ad68c5b415d14d802eb65bb763253bd1c68ddce51b7f61d7ae1e4b7c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/si/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/si/Firefox%20157.0.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "bf6ffc96d64d73a89a9dfc1e1fce03bb6077204458adebbd5f62834687ff379f";
+      sha256 = "55f2b4a28c44cf12c851cfe3939a1544adb869a40d73e21a1c5f9e9506827680";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sk/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sk/Firefox%20157.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "bd1793586c5011a694daf026432e2941dd6b92b2b8518b164c49538d27087a1c";
+      sha256 = "cb242a390762aca377dfc1c7487671878ba72b012ccbefe8d38891e07356498e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/skr/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/skr/Firefox%20157.0.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "214caf52beeb56f43e988470c92657798ba4cdb5399fed45112c640e72aef326";
+      sha256 = "a65f479c0524256ae795a3ce9eab6987f185ae42b381f0c3bb85097dcf15a779";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sl/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sl/Firefox%20157.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "31b4c41b1aa91d08cc1efae0b24c92f40ae1602d961418c9811de12537514342";
+      sha256 = "9e2e9c47423f7e5f0a38b54feb8c34d1ec767a5e9168c0c87900d9038c61ea7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/son/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/son/Firefox%20157.0.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "7ce97a09f730be5c1ac1534f263f04edc63997a06c511a0747dbe319ff5e6069";
+      sha256 = "febb7bf36f450ea376179daa17b803031a63fe63dd97eb9148fac20497d2a307";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sq/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sq/Firefox%20157.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "5495094f0c22987905451b494c408dc282db46ff88f9db61b45113d97d1cf35c";
+      sha256 = "f7b87cde2ebe54f8e4a3b1479b9b89a34ba7661d978a96da5044fbc10de74b2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sr/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sr/Firefox%20157.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "9bea54a3f550905b9d1cf547e4b2c2935afea2198285d11988fc52638957c66c";
+      sha256 = "7b8bf5745fa49e7380a57f076ad3700d00437549d39e8c804452f6891dfd5d2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/sv-SE/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sv-SE/Firefox%20157.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "f7e67c545bae1071d6a13e6d67be7661ae2563febcd6b6f49c08c6a2d0d5bb1c";
+      sha256 = "f33bc99f9710f647a7aea3df73c86e2aff6ea316757254ed765f7ab9c59ccd39";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/szl/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/szl/Firefox%20157.0.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "2a2c5e217b66337dc315073d4f301d8fc4aa865ad338d2b8b3f0db6af135d2c6";
+      sha256 = "4e69a8b1a6a319b45a10cb7ddaa43889bb26657d5f8fd1f30f642e2aa339cc7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ta/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ta/Firefox%20157.0.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "69324b61268562cb2f8722aa525b9687c891d5d1e756e3cbd4aa8dc9c476981d";
+      sha256 = "4621e2aa737223c4e5858c4924916a6a0ecafc6ae65994647abdc20abad9f29f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/te/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/te/Firefox%20157.0.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "6e4ab21941319d82ba785f5b4ff63828d192b2f4ee089e1da8ac3fd3d6bf36de";
+      sha256 = "4e4d1e1a15a599ecfc3da90357a40b18806eb0623f902a5ac47774f3aea696c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/tg/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/tg/Firefox%20157.0.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "e79c57afccaa379f1d0f052e5adb74035da056f99153cb2eacdc497ed0ed9d57";
+      sha256 = "e0ca2ab9c9444cbd6a01b39eee0e0c62a88d90c0f0fd77ef66612b050d412a1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/th/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/th/Firefox%20157.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "27362f3e783ab24b8555d8796768f42e69d3956e7f664210677e9c0901a3edbe";
+      sha256 = "e5571f888d34859e49942470c3a9bffbe17b2cc9676b67f20da1a9a32455685c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/tl/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/tl/Firefox%20157.0.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "917e81d9f964cbec3cb8b919ba43d25aa79b1925f39c73efe9afdc6e65731f02";
+      sha256 = "bd59172a0d4a3b7997474a7d2d98f60e9b8d6b043b520aea75e42b6ab94d22f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/tr/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/tr/Firefox%20157.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "797475307f8260b2a76f18321cec7ab2ba3b63778c8c81e9814250c198da2ce4";
+      sha256 = "5b759db7bca0575bbd434a8b43df6ec1293e07868d97ef3940e0dc69dc172248";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/trs/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/trs/Firefox%20157.0.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "55e1c09a88ef1a5dd274ad4a303f9074570131af49cbc43f7026586fb030e22d";
+      sha256 = "0ae15ef3cc86c41f29dce6d53f66cfbb11bff405ece53b181e77075a8ae67a04";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/uk/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/uk/Firefox%20157.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "8c5f5b5e146cb6b65cac03040414cb6d9687c5e01141ae90c5106516b4933872";
+      sha256 = "eb733186be335da8357a9da4ce9afe97f7c71aac65f658145e3d801935e5bf87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/ur/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ur/Firefox%20157.0.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "582297b6ee4c84b5a94f79d7382231a0eb8cf48e6b0f2fbacf192a950ac8c912";
+      sha256 = "b1a2930f7eb556c891b9b72c4b21f288d767880f6dcbefb53b184c139f64c665";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/uz/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/uz/Firefox%20157.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "c74bf544538d752d60ab2932fa69d8c3e2414800e1ad4678e657d94cdd03231e";
+      sha256 = "28efc06efe1a0ea33fcc1cfeec49d64cdea0089e3ba97f43c289e870418aa9cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/vi/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/vi/Firefox%20157.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "5e9eebc4c0d26297a5e865478fe60c966fffee4280cce3081426cdc621f27325";
+      sha256 = "d9f19abdf49de1fc494f0048a51c09987487a5c02d7476dcad2ff750378e65a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/xh/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/xh/Firefox%20157.0.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "0b62bdd140f0582a042043ec6fac4f403004d921f9cae4f781cb20325a647c17";
+      sha256 = "4976efae6197ce09da5024f047050a76e2a724b940ce18550ecd04c2fa5d2909";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/zh-CN/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/zh-CN/Firefox%20157.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "be8295f86a38df6e992f837b471fba84655b0860e5be6501f7f39eb5f8658ecb";
+      sha256 = "1602cfb59db41807d1ede326d76a954139db03cf865f7f320232576be766717d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/156.0.1/mac/zh-TW/Firefox%20156.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/zh-TW/Firefox%20157.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "1460cedff207d83f0a4ee37aad5fe4cd1f50472879008ecfd9606f70c683e27a";
+      sha256 = "0aea59800442c59e58ea655871334f5ee5d64994116622e6ba33dc91c6960503";
     }
   ];
 }
