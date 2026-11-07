From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-bin-unwrapped: 158.0.1 -> 159.0
Date: Sat, 07 Nov 2026 04:02:16 +0000
Message-ID: <584260.patch.28f51ff1e046@nixpkgs.nixlore.dev>
In-Reply-To: <584260@nixpkgs.nixlore.dev>
References: <584260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584260/commits/28f51ff1e046603ae93afdbf20d18c88141b7808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fe657f59fcd01542e429ce3dc481028e659f272)
---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 2d7f34043d67..ac91484f7de9 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "158.0.1";
+  version = "159.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/af/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/af/thunderbird-159.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "90a2b84579562992186488525ae19d640c47d69d095edfaad3f75f007dc262ba";
+      sha256 = "f3f181407c8cef93a1cc6c37358e0584691242cda9d55b8537a58bfde53bbbea";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ar/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ar/thunderbird-159.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "720802d10ef4b8888ee1aa70d5dcae178be142d7efb78a4e83a1b64e93aadabf";
+      sha256 = "d28ec3f111004a36baac57151295093e8772b58de6f87a00401fa91ba053f705";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ast/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ast/thunderbird-159.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "210fdbeb20123775579515d39698a0a1ece1260e15ae3492771583f5b2e30ee1";
+      sha256 = "e4e6081b7dec2f57cde98066a35f18e4c67791bd4e0f72c138a453aff3daadee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/be/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/be/thunderbird-159.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "44c9005cb92d56b73c99839dff0c7ed7fec2dcfb5c40afc264414eea7980e6a4";
+      sha256 = "4857a7844b7635e7ff612c77f8b0a7db6edbcbd1e29cea3327f79ac45f5c25ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/bg/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/bg/thunderbird-159.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "7271bdd9e3a68dab45d77216561ad3b8042a2f31dd03514db56efeee94046d3b";
+      sha256 = "d38feca1b259025ff74c47c2ce924c84a6214732c06ac128f948a532a742657e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/br/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/br/thunderbird-159.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "abb1bb5983f2f1a47d8c52e8bd66d9362f2d36d48a81b48efd4e627ddf6a0e4c";
+      sha256 = "cb3a6852a4c065acc1b3ad0f87a0edcae5f4b65fa4f18e884e7a0e5316f7bfc6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ca/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ca/thunderbird-159.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "c3780ccaa5300e969d7cd6191007889ee6303f84428114d75191702ccf593be0";
+      sha256 = "0fee95dbd91770324ce1d1cfe040bf4e6777a120583a39a7e2a89806926a8a0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/cak/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/cak/thunderbird-159.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "a872b05e1f960fa06d1e2d2e3a6a07be32829cd7ba61360be504a73646572625";
+      sha256 = "233cea2c0d70182fbe5dbc87075afa2d5f3ab715712d544bf009e108a954368f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/cs/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/cs/thunderbird-159.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "b9a14289deb86a82b2269bd3dd205ecedb5cc35c857e3e5d128d2b59f9f7db6c";
+      sha256 = "425f8c226559953d8fe9580e56d7a7bef9af9ce4a46035f75cdb3ecacd747470";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/cy/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/cy/thunderbird-159.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "2d418f6470c696af78f4085c31cb193846d75b147f886bc985c6c50dcac9a81a";
+      sha256 = "b627f056f78595055965d4e5355dd5197dc0caeb4699965bce267c673e8cbc24";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/da/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/da/thunderbird-159.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "a692627ff6aff7df1cf4eaaf940137bc3a5b1a9c5d3ca76c6c7e900b20e2c063";
+      sha256 = "69d40606aa6de4ab4719ac52fcabf0174af521d2a87ae1b2a9614508db512afa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/de/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/de/thunderbird-159.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "caed2119fab6fc28fd045b09032050b95a062a6ae080d2e3ff147b973a295c3e";
+      sha256 = "8b1f90274d58cea881d09bf7fc91158f1263c1c1525f560664ee3dbbd91aa00f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/dsb/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/dsb/thunderbird-159.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "9b62849cc0d42f3556f3afb048683632e5668c20b7dc94b6d1343ef4f861a862";
+      sha256 = "f6bdf3e650514347a4199de3bb976e69c9107e2e73043f895055cc80c06bd0bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/el/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/el/thunderbird-159.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "65c0b81dbfe3501efcbd9e996906a7f40740bcc95e44d8a87f834cf7159a405c";
+      sha256 = "9c588640045587f2559085662404a0bfe1d2a827248fefd5d71a9e48da8d4d2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/en-CA/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/en-CA/thunderbird-159.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "466bd37ff7b892db054feee596fbbea15c0ab29c7efcb62b369a133b693f68e9";
+      sha256 = "5bbe8290d66c69156de197806919c3352d0066207e659f91d1fd33f57690afb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/en-GB/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/en-GB/thunderbird-159.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "07818e11ada0f7260cc6a64c17dd871d31504072c617a294668a69361ff84711";
+      sha256 = "1ded2cef7bcba4b34eb592eecbbe112545f1fdf74f4419c30196447333096dfe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/en-US/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/en-US/thunderbird-159.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "1dc49731b31cc1d820b4dcec678ce2b01aa26c226f6e7cca4ba4807289763ce0";
+      sha256 = "a7cb57c4dfec66e566e1cbbdcf7e0aab67aad7262dd0ab38b4f4e8df2b771074";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/es-AR/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/es-AR/thunderbird-159.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "84f0e4b3a9c01b44eab148923f2ed7a1ac0dff62ac4bd2253c713bb8ea652d84";
+      sha256 = "b3c9991b8b0be1dce6f0a87ed6750d054c88b49f5bad2c05a17914b4b940a68f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/es-ES/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/es-ES/thunderbird-159.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "bb4615ee1f509b405f0079037f8943ccd50540338ba4998785cc7495f4fa3495";
+      sha256 = "0539bb70936f83a75b494424a2944ba5e400e38360f498db943cb13744e5530c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/es-MX/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/es-MX/thunderbird-159.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "a51bed40f7e154e3a1ac7c3129879678ea98df13ea52d7206dc7961269f52e25";
+      sha256 = "dd6e33c8d74b1a4653435035263f2bac0162f641b0976d839225b53b5ef9a942";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/et/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/et/thunderbird-159.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "eb68d6ee6eb7b75dc954c9c1bed267758fbb2708d781d6a6325b25d7bc9c6f3f";
+      sha256 = "46e4bf6b45489483a81ca30e43ec97790cc6cb1d540a15b6518a4b182b5beeaf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/eu/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/eu/thunderbird-159.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "2caa2ab05ac1603b6397105b3fa5574a78355f17ee28b0bc62f2819fcf6538ac";
+      sha256 = "1cb0e003e2da2c411ccf7f99c456e477f83ee487bc4921fd1de04c842cd482bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/fi/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/fi/thunderbird-159.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "137427908b5a6530cc1052bcdeb4fc1dfc74a10b49398baf23804dd6c4437ffd";
+      sha256 = "6e7a44954e9d32afbde1f7669a2036f5efcdcfd1707b3987114cedf3f735699e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/fr/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/fr/thunderbird-159.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "aae248cc07f5c126930520c90f24adf6b8b254147f456ddc22558982d789b346";
+      sha256 = "1ea6544ae6e2e9996f1079b35a9ef0b23a2ba39a67f659d9b027b1c376dcf868";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/fy-NL/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/fy-NL/thunderbird-159.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "5e64930ebbf1265bc5d8aa1c26c70a315044a731ef5e6a67721861f0bef10ea4";
+      sha256 = "fa99dc64e8656bfc34dcc80174c7c582ffb71c9a51701eea6b853757b467ffa4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ga-IE/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ga-IE/thunderbird-159.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "0ca5147aa55af037f9e9ff6aa272ca75b3e3e71fce67982aec6bb8f876328e92";
+      sha256 = "2cc62d669d7d926e82c1bd2f522c157f2f24abcfe4aa9acd3937f98e7536d505";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/gd/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/gd/thunderbird-159.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "de615514b8174521c761eb0abfce4fee167df32b9cd47648466ba16196270b3c";
+      sha256 = "b8e3e2559b542a6fcfb25827ea1e47aabee5f81fa05c2e43bff1098a439c2a90";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/gl/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/gl/thunderbird-159.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "3a748ae37e29ebdc570392779b883cc001e8c383160e97f671c3bdd12d727e96";
+      sha256 = "459da4c7a68ace9df596473f5c00d66084feabadb52d307c97bcc41c1e8f593f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/he/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/he/thunderbird-159.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "70cb66d426d1dc7fcab94278e5eb6e5eb5e8604a052b7d856d6ea5e57198c26a";
+      sha256 = "2869df83c298186a02f8c2dca5151c3815fa002cecee21649dad0e2a181319f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/hr/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hr/thunderbird-159.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "d593c725658a26a0c8a2455cb1395688f209c7c355b9518e01aa2fb722743b07";
+      sha256 = "dc8fbcbb510ef3824a342061259aa6b3800162166b790f88f5965c662f5e7ad5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/hsb/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hsb/thunderbird-159.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "453fb92a4343490205074966dc76c643e2fa3ad92c3c43aaa226f19c35288778";
+      sha256 = "1c70657842df36ac0a7611d99cf90d253ba5bb6f424ad8ba229f812024892678";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/hu/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hu/thunderbird-159.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "82484d8ecd5f92422e47dc15a302661859dee80a02a5fd0bad18fa7d2ddbe107";
+      sha256 = "0347bdaf4bbec580ebe76e9a64e116ba0dbb8f036b8e4bf290f1f64537e96407";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/hy-AM/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hy-AM/thunderbird-159.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "018c3e0bb3528076a3850a35a6ce6732ad5fc9f0837352062ed1b1b54650317a";
+      sha256 = "e00f631fac3892bca1e1d22d2cdec1cb2dea26a5ac66432c8e92a9856f83aac9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/id/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/id/thunderbird-159.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "14e784e92336e1493253a12783ba0f5018636951969fe09aef33abc66245ee63";
+      sha256 = "1fd3a372e4dddf3bda3c9031ef264fd2a166ee9d2c411120561544d2bc76edee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/is/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/is/thunderbird-159.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "704dc2560cfc2e89ecb517c920eb095dcbee819cd9af5afc82b8e74252d53cf4";
+      sha256 = "f20e2650cbcd2b48e83d270f54c60e97da1d947c3b8316e2c8ca1f79344ff736";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/it/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/it/thunderbird-159.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "9795c9da82f3052741014afcc4ea1eeba4fdf30544bce451295bad14e4bf9ac2";
+      sha256 = "e2e8d80adf0d418ed16886e597c3f2eed7e56f6ab57ddd402da8a997ed7e8bed";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ja/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ja/thunderbird-159.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "63fb284340de8a0d7ef34d52e09a881c927623b9d5b8c47594660a124f472bef";
+      sha256 = "aa9338b266a40febaea7b1fd8aeee1f8e7bd49ee014de27f0afce3d16e7f46a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ka/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ka/thunderbird-159.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "b38cabd158103a80c897eb3068c77344a6b078ba21aef55c06e5aeff63db8994";
+      sha256 = "1f2124a7bea5b4277ce607c131e59dafe32353a3c78110ae59944381a9a3d75b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/kab/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/kab/thunderbird-159.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "c558de8ccdaf9cf2a9511aefdb19397e8b568d4ab680a4fe9c06596dcfd41dea";
+      sha256 = "9f15fcaff45f2c0ccc7bb1ce8814403d932a05e8ead4f6c0a153339acb2ef155";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/kk/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/kk/thunderbird-159.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "31a183d8b2ff5f1895aa5eee8b0a3a6e9f175af24e9927e7b69f0a5ba441ed97";
+      sha256 = "8e8accc57beb896f081887c00671300310ac4082dad634d9e199f492dcd517cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ko/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ko/thunderbird-159.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "87a564371d2763a640b6c20724d53677f445bd801a78731c5fe849bd74f1bc90";
+      sha256 = "dd4eb8adb9f2ba3f83b8d30f3d4d0a29392f406265c6876f7f618562f4462a51";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/lt/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/lt/thunderbird-159.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "e4c022db16e1fe0802fc402e027b403c8bed361b4bbabc09e9c9226a576c36ea";
+      sha256 = "054a5df78a437069cbdf1e8390ddf231fba1f762eabeb54677c5cc742c6776e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/lv/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/lv/thunderbird-159.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "e06e981169fb5ded36e88f3bc4f54c84b11f518a3eaa1ba781f62d9d84350b8a";
+      sha256 = "dd3bc72e1b26d612bdecc43bcaad4bf5c8be217db6dd5fa229f7376760cd5311";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ms/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ms/thunderbird-159.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "a340313f0e7c5f3739fe889a60c9cfa52ee2cffcf30f651867eef1f28f3d657d";
+      sha256 = "a3ab669c15f3e6b04a652d1fc8c2d32fa934507d6f416e49f8f6061a1054f9c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/nb-NO/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/nb-NO/thunderbird-159.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "464e4b5d547e7d1e991ed2a166ec3b43789b918c42535a683ca824f568920a50";
+      sha256 = "bca201e4de799d6b2ddc82545b77b50a0feb464a2a4aa6d8529b99b908dba7bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/nl/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/nl/thunderbird-159.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "5905954ec8155b7363ed6fb424d5ddaf82fa3efd6b3967b8764a2d78f4b06495";
+      sha256 = "57d35def08079e01901088902828bde2258ed7290f63f340eaf4b8b72fbe0b4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/nn-NO/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/nn-NO/thunderbird-159.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "ba96e9c462dafe58cea7b4859e50ee5dfdefe2b32ca9d7db66aa77852819404b";
+      sha256 = "2e4385ec394ec1b65291c0f64c429ed9050743fdb8a38dca909c58746cc1cdf8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/pa-IN/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pa-IN/thunderbird-159.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "b29288bb943cbc8be21ee8df6f37a8389d75bdacd239b7fff647ac15ad0ac6af";
+      sha256 = "ff73d38177206819c3d26c6e508d6afc103b050fe9f890ff1f80bf0a1ce03a09";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/pl/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pl/thunderbird-159.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "14de4e2809563a209791d1a2ee6c246a12bc5adb0cf86689c7724cee6a71adef";
+      sha256 = "6700a415e62c9c42df26d8c006d941169e49ab38c4f0b6b1e98c26c6cf22e7b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/pt-BR/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pt-BR/thunderbird-159.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "a17928c81f58f4c93b58df17a12a0daf20f688d7e6b0c22a47f8dccae1562e8c";
+      sha256 = "50d949a4dd7ef941a3d174d605caef4cdf9c62ba72563430614f284a34bef7dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/pt-PT/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pt-PT/thunderbird-159.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "6a3f91bd2a9aa7eba8d9cf5b2a45e1d9d61d6fa7860b8e3356677541d0d56462";
+      sha256 = "1d808abe6e4c9b3be43e0a220d328e8b8ea5a27b34f5dde8083d52f40cf40bed";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/rm/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/rm/thunderbird-159.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "cfeb58243d410202a5fb87889b6a90c88249a08095788b163495599d1c48a528";
+      sha256 = "ce795d1e3095a5338fad20b6d7845ce8b46ef61bbd7f354ad0c84bc777826762";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ro/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ro/thunderbird-159.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "373a70ded6ffece33e4db181fb349df7b49c095c4f21549efe0e010fe6fd956a";
+      sha256 = "bcf67607e7555a6a1caa55c7b5838e2a92157c87f0a0bc9fb29a3efd22df023b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/ru/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ru/thunderbird-159.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "7d95d52d070b3aad96a1e2e16640778d9842cd8e3e48e2f40c0ab208e292a5fa";
+      sha256 = "090fdb24c7a3f4a2836443c31fdd06be2a5722f708d2c622c9d0c627c65f3931";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/sk/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sk/thunderbird-159.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "4d12cb30dd2b909abff6c92d88ff7e18af20e80f1acf8fe001fffb458281c00b";
+      sha256 = "5066f4392a0ec60006fb4c2fba92d7499422a4051d078cdb072515581afee973";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/sl/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sl/thunderbird-159.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "5762cc041848ce079fde218793e6c0a34170b5d329dc58939722ac527b42310e";
+      sha256 = "396ff3cef5038a5c85583a902a181adf6f922a600414491093568cf877644eeb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/sq/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sq/thunderbird-159.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "b1e6568200af26d7132197f315313516736823dea84b9996dea8c4e419825141";
+      sha256 = "814101c2c5a6436b49c727db5c5378eae0fe19c1606dc43d9ac7229d06517c27";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/sr/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sr/thunderbird-159.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "eb0c6514a85b196139c17c7d5f61d3cb562b0136ceb6b23de07b6b3c1b62c299";
+      sha256 = "056629aa18045567af5cb0dc6e0cc1bf576f9b4474e1d245a321683763ee11aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/sv-SE/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sv-SE/thunderbird-159.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "8cb7d906b0798316ea1615956287f3168cc86479734cd7cd4f65dbf85583d291";
+      sha256 = "fab51a1f831300694be57d0f59362dae5ff09f090a25d61c3308e9d1beb67a13";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/th/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/th/thunderbird-159.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "71a6fc8065175a47a79daa26142cb8b56e635516b4dd06e852ba40f594dbf24f";
+      sha256 = "96341b05ba5f31e0c959ae763f83893bab98651dc69c536fdaa57a130a11c2c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/tr/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/tr/thunderbird-159.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "30fd86c1557576825f0dafc88be99a8e57d72f285e857b7e7e4d0aa4921db908";
+      sha256 = "28cb7fab516534deff0ccff77228c3bcaaacab4dd5739ae012e5c34f5a75efd3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/uk/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/uk/thunderbird-159.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "3fb8c4180e7db7216bfd3e9c9f74c7479fb023325fc395d3205b43b41e751c43";
+      sha256 = "22e12543702fc763d6f6ee7d8e0e424a22ed06c51b1ba075bd4263f280764ef7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/uz/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/uz/thunderbird-159.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "772bd11019312de7c4dc89514fc79b65b39ac7e3aa6c94ce3ee6027a8bc0bf4e";
+      sha256 = "15fd9345c995346f3c8d0c565590799e31f2ea34dba118c8a25019a90e7edcb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/vi/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/vi/thunderbird-159.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "8b3617691e1478151f06accb5b6b12575fbe1435c314cd9de9d086263861f646";
+      sha256 = "dc3090977e55402747267a60a9b25e8b6ca047b68b3435304738c67c3e0a8c48";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/zh-CN/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/zh-CN/thunderbird-159.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "03cac0ea1c2716f7fc7d63bf6f3a1eccf5bd6a259ba4ed8db0e9062e00fdd6ea";
+      sha256 = "3115f3ccad8a3f068462fa9ba0adeabf1bd6c6d360978cbcc7a374b8a4e21b9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/linux-x86_64/zh-TW/thunderbird-158.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/zh-TW/thunderbird-159.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "a45573436bcb8418ad4551641d760dc9a7fb5cd378ef9f44238727ea839459d0";
+      sha256 = "4ac6c55d9dcf6b5c13b9e4cc107706467524cc17b9275bc7597e53d419821105";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/af/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/af/Thunderbird%20159.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "fb970576ef8b19829fbf7699e0a48ef85ea893dbd5e8410fdd8ff5a6024cd87a";
+      sha256 = "ddf7f82ae986b118df2651652d62605c5b856d3fb63d57570eaf79cbe3d43934";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ar/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ar/Thunderbird%20159.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "cef19720a71e812e0973156e08a23e9da08c42760ca0e9637ae48982aed38302";
+      sha256 = "e99035549feea76b3b043eb8c49ea750c9734ad8e1526501b808907c38589c74";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ast/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ast/Thunderbird%20159.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "0a9b548b9829b35d6b970f177fecef68803930c60e721691236f1cbad6535d8a";
+      sha256 = "79477773efbe4e3eec18313624ba0e6d453acf36ee0ba7601295571277a37fe7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/be/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/be/Thunderbird%20159.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "8c167413f22c02896fe6cd7191f1aea73217895d1f5bc4984a6246b5551dc37c";
+      sha256 = "297aa88110f15561700d67bfbe4e2870fec30d471b29760bb0efa30f7c24d702";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/bg/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/bg/Thunderbird%20159.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "75794bc37069cf0a0ea8c35b5ab57dd0d54069b9d33aeaf1dbf8a7a71dc78444";
+      sha256 = "9fbae7a28a48f714879b1d889005e2462f789e89fcf6281464670e3844686e7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/br/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/br/Thunderbird%20159.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "a43b922faeee453ab3dba0daef46ff0dba8f480fdbde065728b26671996b5cd4";
+      sha256 = "8ee726d7efb1d852f300482ddc4f2daca64b53e7d4e609a2a14ea55030351ef9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ca/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ca/Thunderbird%20159.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "db73c90e57b1e3458b62121c7c7a31cd25b99358155b1c3c9d699cc792b6c272";
+      sha256 = "fb448dd10e4f83189fbde4055e5d616603a6c16ea01b99d00f033c656ee7825a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/cak/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/cak/Thunderbird%20159.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "1d83678c98eea1e50b2ef9e33efb7417d4fe99466eb4871173990482fa796304";
+      sha256 = "dfc1e4e3ca5d5a2d521dd9c60419ddce335f1b63cb118168f29160bb5190e64f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/cs/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/cs/Thunderbird%20159.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "24aeeb7c266922d247a4927fbdbe4ff2a3399c5b89c6d981cb7f95b2bea233da";
+      sha256 = "d308f86bd57da6d233a22c951e58db6b125619580ad6107b9f67cbd2ac206085";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/cy/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/cy/Thunderbird%20159.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "538bb488a53e37683d130505771fe32fef8a8faf53e222b335492c0972031c4e";
+      sha256 = "b678b0b792e11257c489d0e45e85aea459110a6b9e7fc957ff146b9700a990ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/da/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/da/Thunderbird%20159.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "5d1751dd7964c9e17f1a7ba4edd9f690c064c46b8514c5a2d604562689f58c60";
+      sha256 = "9750eb85731d92c466e128872698a8ef7e15afb5e2b535dabd72806798bbd938";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/de/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/de/Thunderbird%20159.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "0aee28696d99c4266da8d9fb0b7842a834cd5fcb8f45b65ec797cfee35ea52da";
+      sha256 = "cf4c64398d153a3557856f69cae0b51078b6418df80cd1f2140f5e2a0b11cca7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/dsb/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/dsb/Thunderbird%20159.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "7453950abacbdb4bb1497aaf0925e6b6a5c46c13ae673df9776a69deb0fe94c1";
+      sha256 = "847c84b65060ed569d69d83da720244f3b2eb6e8fd39737e2e1bccc1e75df8da";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/el/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/el/Thunderbird%20159.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "dbe41fe0e072a939bdb84bac1c75fe6c28d1ad74f99295e389d1bb6011b7622d";
+      sha256 = "c2bdcf5a405bff84ffd0c338a54ccd8a534af9f8ba832af67552f8c3ce626835";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/en-CA/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/en-CA/Thunderbird%20159.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "8e6189dbe4c43dbd74c99ec718993e580d57be8df6ed7f5487071bdfd3f5dbc5";
+      sha256 = "4c311807d5a37da6d9ab91037ae48aaff964ced9386937df3218fa903aa9bd0e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/en-GB/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/en-GB/Thunderbird%20159.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "91be1fcc6b19d66066fde6721c4c55fa302860b8129246424653f2e385417363";
+      sha256 = "a0fee4de6afb0d56b1eab6824bd40a5f56abd86d643c525a204d4920c7c157d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/en-US/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/en-US/Thunderbird%20159.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "768073920b8f6bf3db610bb1f0ad5521c3f6735155993639d347192954cfe6b3";
+      sha256 = "b3cf8931c832ba69ba632675e1663bbc0bced77e61f2bf9424cc06a9170f3427";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/es-AR/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/es-AR/Thunderbird%20159.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "ae3e43fbc9f58122c7783158ab0058cb3935f58290145c91adf14b7c1bd6cd1d";
+      sha256 = "060775d43c3d6179d7bd465fe26e048a5576b61028aa9e12d49a1cfb21a5b911";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/es-ES/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/es-ES/Thunderbird%20159.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "7f739a41a4ba89d54383d02a0af4570bccb6fca65cf79fd244f4bb64e29de275";
+      sha256 = "593639b199372a88adb21651cb774574e9adb9e0915a87138874dcc54dd28d5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/es-MX/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/es-MX/Thunderbird%20159.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "aa9d8d26b233610d89feb63cb10e7b2b60a595e62a5952cc83c59022a1c0d8a8";
+      sha256 = "6d03e45015b0c96d7f6d956728e5aa1a6528267cf0cce8449ae9352a3e65989a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/et/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/et/Thunderbird%20159.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "0a486b00f5d2fb36c5c0650437dc07c9d4b42596b341da1d2ca95cfef4f8bd01";
+      sha256 = "b95de8d7545ced2d8249b578a9d9d7f485b11701c9160c961b68e380e1a06b9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/eu/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/eu/Thunderbird%20159.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "ac2e31b454852ffa798313bcb7e27226cde8bb596f5d09e6e647da2d9fa43b36";
+      sha256 = "a87e26ed969545055b61df8258aee078ed23b3a7050e18894a4b0dea23b50544";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/fi/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/fi/Thunderbird%20159.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "bd4a177b6b6284bf2f0d19fd120369d56fa44690c95dd8dae5c0fc929a6b2177";
+      sha256 = "8e33e0dbd2355e5da0a75e9891ba9dfea12d655d56e803c796cbc1521e520339";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/fr/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/fr/Thunderbird%20159.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "2fcab598d82442028ab1fd4ef1f957b3e449a10f9db640ec7e1daa0573a6bbbe";
+      sha256 = "eec0d43db02a8d2b7427da1c63a9c042d17cccb03324ec2918cbb0a90fbeffa9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/fy-NL/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/fy-NL/Thunderbird%20159.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "c6ce8f893b7daf08b2cd4f2b6e6fcc78e3d74a742c30e999d4ea0704fec21d9b";
+      sha256 = "1937018eee02e06f0505fb4e260ababd3d46a6963ad4cdb220a58a0fefc3a174";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ga-IE/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ga-IE/Thunderbird%20159.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "9e8bb32795efd453262e195eae0214f4cd56c4bb74c5bfbd7188b8571f25f155";
+      sha256 = "aef7f5b26c6169978aa7358b91f18aea1359846e69ae748cafe887589850f92e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/gd/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/gd/Thunderbird%20159.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "0c599c908c604ff532cc9ab616127ba5cac97f113bc85551f3032f9af2dc538c";
+      sha256 = "804e9cd7e10f710dfc3a7582ab741796b7e2eb441a3032d62b7756a278c90faa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/gl/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/gl/Thunderbird%20159.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "83cc18d6fb6865cde4e695a042910ed71fb9be7b909714b0515588bb09378af6";
+      sha256 = "c075637ccece8f6c0729183abc3f4354d70ebdf4cb33b93e64e73b02ae8d36b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/he/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/he/Thunderbird%20159.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "bdaac15b5f22da3d8473b8d4b3e7635a5a4dac87ccf7b78c527db499d31adc40";
+      sha256 = "6d48b733273b558345f48cfc27075c5a00138aa4fa6e210e1fa555def31205bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/hr/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hr/Thunderbird%20159.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "0954bc9a77c876bfb4dd8c12bab975d66a789f77afc8736f967e840171354c96";
+      sha256 = "e7fb6ccc7e0357b8ac54b06e942d4fe68deecbe2de7d4c46f37b372d09e2b07b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/hsb/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hsb/Thunderbird%20159.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "b7be230988f6d0117ee84ed03aba786585deb83ff5f98822a2fadd17f3b97cc4";
+      sha256 = "dedf38de6cb1307d9849072f8f341963085315090a5e5c4fde302a01bf427284";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/hu/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hu/Thunderbird%20159.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "49896a63fa3d84020a3147f4ddc8a9a18c80abb564a84913fd90d943122fc5b1";
+      sha256 = "6e72ea513b0bfdfea3eda91fe6190f1a43dbd811ed079c3f1f1baa90835abe50";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/hy-AM/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hy-AM/Thunderbird%20159.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "f08c01488862876e76a4702a9e4b5b4c7933125d79bfc7a2329fa506a99a7f23";
+      sha256 = "20921bb3c6cf70dbf158beaead116718f4040306cd34236685e1261a67023767";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/id/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/id/Thunderbird%20159.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "97ff16fbef8eb8d0765c730d8373a7a581dc89fbc3b94e23a473f31051b1fcf7";
+      sha256 = "a98372af4fcd1657f4e9bf46ba21ab6edad33eeac69c1b2fa8a383d6597220bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/is/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/is/Thunderbird%20159.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "061425f9117abcbc73c4e3f238a3c1e9f5913bca19a0b22e4c8f0b9e7e4398ce";
+      sha256 = "5ff17984dfe686fbf79adb60054cad8367ed04a873584d25dc6be67b65c46ecf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/it/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/it/Thunderbird%20159.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "133c9d865fbf978201a8c2d660d61c09b766929328580119657eef132633269b";
+      sha256 = "c228c857fd976b4669f11e1222ffc3a0f9ac7909092bb89b815fc332caceb968";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ja-JP-mac/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ja-JP-mac/Thunderbird%20159.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "bba8c1a59eb5522d600a98716efd5bd14c7b730a62cf9cf34794c9bfaa09f71c";
+      sha256 = "1f99b21e2367fb751bd1158e52cd5f6520382db9a8bf17577e603c5f604abf8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ka/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ka/Thunderbird%20159.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "2de93291914f87b0930a00eb8f92b855877b9913229656f3e5f1d83a38e1af4b";
+      sha256 = "124a4e95638eb23bb240e2a2362c298f122e340842fccc018fee726495c64c05";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/kab/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/kab/Thunderbird%20159.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "880edaffabc3a042b45b7ae728c0dcca2d51d1056aff471ba8cc930fee742b03";
+      sha256 = "7426a9cce292cee49597136709ccde468ff6733a9757bf59a8e8b4c68c5cfd47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/kk/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/kk/Thunderbird%20159.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "34ea08c42920db42655edfc30b2952639f3fdb1801c88ce4d7e38bf5be234794";
+      sha256 = "a17bf523e6819fd9bc26be40c16bc78d061e22d1a7a8a1c0e563c166ee583114";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ko/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ko/Thunderbird%20159.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "7f926b2a97197abf18d747d8913ddf46f07affdc2bdd6e7bb6eea4337b51df27";
+      sha256 = "c964e8636d362ec241f86c4460c9a7894d34a87416acdf0ece0a5c0c1aa6fdeb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/lt/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/lt/Thunderbird%20159.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "0a589b5a18acdc037fac31bf64fadcc0d6dc604c56e7d8eda40abbf16b73e558";
+      sha256 = "ef9b20bc1acb1e8b619d786add104741c35302a71444836e95be50299ce844a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/lv/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/lv/Thunderbird%20159.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "842f35da36e76c91d332f3967ce64dc07e53cefeb1b6768c48f17b1dcf739220";
+      sha256 = "d49f62f84c0ebc1ade1e80fd50e2f5f9acbe305ee270e10d5f510a82c915d298";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ms/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ms/Thunderbird%20159.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "4049a81f9148e57de11bd3d1944f0e55f4e12aedf9c856e4e0d78053c2051a11";
+      sha256 = "73f5bdfb5aa2a76eda300c22331605a71834fdea710c7a52f7db4e627e31c72f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/nb-NO/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/nb-NO/Thunderbird%20159.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "90266c671b525246fce0fd39a75d950f65df782ae26412c8ff1c1d6c6479ab47";
+      sha256 = "e8620b7cf13a09c3e6ae397d47ea3a5f3f2bea734d5e8545908a8d5298f88c7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/nl/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/nl/Thunderbird%20159.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "0294e8c1182ee4b156947ef1c818f0e997b9de4055c79973e84acf116174f0cc";
+      sha256 = "d4458f2e2701cd94f4fd6d4b1442da80e48e5633ac28b5c621aee9310aa41de7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/nn-NO/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/nn-NO/Thunderbird%20159.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "b8e17805984909700fe0dea733914ce511581dc55b9b6b7e17947bc8cf7ca079";
+      sha256 = "b6e8dfb9eaf60e9d0ca44d0441ffaeaad09fafbebb861e8d362450473a6251a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/pa-IN/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pa-IN/Thunderbird%20159.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "d4a4a1dc162754bc9f1af7cedb2a87a412bf62f154891f36adf6cac03e6d8117";
+      sha256 = "29037545b1e12199fcaec01577d5ca893c7743452ecf3958e81e8003cee1a9ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/pl/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pl/Thunderbird%20159.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "6be00f54c5f16bf218e43f62ffbb6861eb99b62a768f159020bd3b35e7a6e6ae";
+      sha256 = "3a6f93ad0b58f959d72c97a694d4dc1c1bb62cac5faebf2f9f8d377514739f52";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/pt-BR/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pt-BR/Thunderbird%20159.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "037e8595cab1510ed87b0c94b967123da6f140b4fd4cfb7a9e2cd0212b56e880";
+      sha256 = "3312337e1143f9fa85136594264191e500f69ab14bbec70d3d81dd65357f9a09";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/pt-PT/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pt-PT/Thunderbird%20159.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "101cfa3da06e906a474a29ea20fe3f5210a36ebee089db95fe5776773c60a0e3";
+      sha256 = "58cbda954e53a743ec96cb58a8f350ca0a502ebdd3f2f8c6a71a400d7579941c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/rm/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/rm/Thunderbird%20159.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "2cc755dfabeaacb92a1737f694f81704a15cb0afd529eb957676f4665203b70a";
+      sha256 = "f04b0f0112d15a61536d3c682044ea89f6875c2ffa620e867d1680453c3684e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ro/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ro/Thunderbird%20159.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "4c822c5f134ff0e04c1060d011fb8cb2afef59ea7f031ca964f6831c75278358";
+      sha256 = "c49b79b3f5df85be7b6446dbc75fc43f6cc6fcf79320db3bca88b4cbe9f8cc6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/ru/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ru/Thunderbird%20159.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "9336e0e31d96f8803aaf96969031e5def5413c4f0b18dd93c9b19089230ca102";
+      sha256 = "670f765e6240fd8eae0dd4d1647b83ec7f18e3f652820768436bff989e7230c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/sk/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sk/Thunderbird%20159.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "7e375fdfef5f6df3a8021a3bbb39fe2a5fbb33183b15a19c990c331abdc265ae";
+      sha256 = "9ec35e90db50d557d57926e0e0af08904077bd1f36cc83251ea1aa3e8979c11a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/sl/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sl/Thunderbird%20159.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "5af13fb755ed21849dc5846a203df0a36868aa565e769c7e1d7864d86aed39d3";
+      sha256 = "473860f6d59fb45b2a2707033c067736d3a685f1aa5ead800117dbf651b2c0fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/sq/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sq/Thunderbird%20159.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "a5e0c9e20b005e87c14ad59a4c2b5cb5b7263d297e7cc9b2046a98b88ba40852";
+      sha256 = "e58a97b5fc553886c48f4d9efbc8c38a052dcce5a59661ac7bbeeda6bcb50df8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/sr/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sr/Thunderbird%20159.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "39d123e44f3dc3875050af3781e2eb9b9d41c09222f31afd90493017f3715f8e";
+      sha256 = "d4be00926b6d94cb41c2331fe023500ed48296c528f218d02819a02800c68171";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/sv-SE/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sv-SE/Thunderbird%20159.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "afecd4c3a34333e94e456014e4e86fe5938a51a48e933ecb0935ac9a66a88b95";
+      sha256 = "7906be0c1b4edeaad334590b210e21656fe266633fd493eaf8959b4ff8bbc9b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/th/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/th/Thunderbird%20159.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "c860910ad42afcdbcf6a5a883dff763a0a09e9de1eb57b88b46d6249a6b76d05";
+      sha256 = "5795791e4de7582ec9d1628011a6597500dc1cbbda477fd8734460fbd21c86f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/tr/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/tr/Thunderbird%20159.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "9c7c43905febd037f4034a2345cfa49299ff57ad63e9ec777a8aa4c685b1bcb3";
+      sha256 = "d050167a86fb81db543cdeceb5d0fa92122f7cd8098c5d7e3f97069ddbdd9e81";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/uk/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/uk/Thunderbird%20159.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "1709c0fbb74ed9d206ff3e40c051d203c93f92c2a92daf7ac000a78a2b622602";
+      sha256 = "962f89a7fb35cfb03933692b340bd6e7b5044ce4859fda30d75eaf64c2b94b81";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/uz/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/uz/Thunderbird%20159.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "6eddb1ea27185158146e443eb7af346fa6123ec35d91cdb4193fb4bac93cb1a6";
+      sha256 = "71f7c615863de73f43dd1aafb3c1571fa8758a3a6c775a6231f0e6708cbabfa3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/vi/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/vi/Thunderbird%20159.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "ef17a1acabe8efae9d50f03759d39739cd09d5f31c5541e47a3efb5ab7158e62";
+      sha256 = "edc700941589ab246914c4a71c1b9d031a392d3c9605cfca063dd1542ba0e5f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/zh-CN/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/zh-CN/Thunderbird%20159.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "8cc7f1898cfd8a1063e010631743f22134135c0d09cfd19c991af9873993de0f";
+      sha256 = "e2da8125156cc944f68244af571e36f4ed891f305a52afad1dae06687415c42e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/158.0.1/mac/zh-TW/Thunderbird%20158.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/zh-TW/Thunderbird%20159.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "e4c46ffbf8587c929a31735e0ec652ac1aae75658fe2b472f60b4234af260031";
+      sha256 = "a9c9dc1078e2680a22797d24ac6311ff7005bb24c551a0b6a9c1bbe78ec42ed0";
     }
   ];
 }
