From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-bin-unwrapped: 154.0 -> 155.0.1
Date: Sat, 12 Sep 2026 17:14:49 +0000
Message-ID: <562646.patch.302d249c29d5@nixpkgs.nixlore.dev>
In-Reply-To: <562646@nixpkgs.nixlore.dev>
References: <562646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562646/commits/302d249c29d5350fb0df35db283e3975b6c1f9a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 607b98b183fd858c9a50cee7f10976712a120c92)
---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 4052325eb490..2b9c64ca330e 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "154.0";
+  version = "155.0.1";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/af/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/af/thunderbird-155.0.1.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "86ca588182a9d3054d5f45fb06809a8ca31a34ce03e9b11fc7e9461457d97c0e";
+      sha256 = "ff309c48257cfc8b96426a279b5439c1177333d1fcd5310f79a0edafe2d46d37";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ar/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ar/thunderbird-155.0.1.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "67a1505fe989b86562bfa6d43af6101be173ec60f8f3806e43999814ba90cf5a";
+      sha256 = "c744717862d18df1cffd60f9b2d6ed2bc107f3cdab490432bfe9a427e5a24fdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ast/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ast/thunderbird-155.0.1.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "616927f0c72152a8c007884ec9ea30d5cd0199fe6dd8e10e1de865f8ecfed6d8";
+      sha256 = "79306e7b370a3cadbf873504b713659248ebf584976cf04fdec9f42155a16f1a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/be/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/be/thunderbird-155.0.1.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "9f0d7b889bd3e0a44d12ee83a87a1469c35d69b345a803f6601b1684c952ad60";
+      sha256 = "c4a1581e3a67e079dfd0d5802b1088b35219f66b1aa98df6b74c9bea08e6dee4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/bg/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/bg/thunderbird-155.0.1.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "d6a54ae218fd5d1c2fa23246fbe42f0c4fc4eb4098e05117571834e8fe844971";
+      sha256 = "6d5b7cd3753c099d1b10802823eac768fca64d42f6081fd96098d9a91e208e54";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/br/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/br/thunderbird-155.0.1.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "5f7a235af45a639ddcee4e16f4d8004d000fcbf227ffb5eb9cd3d93be236e9b8";
+      sha256 = "54f552daf0b15ce131800c59d32003cac8618018ce27974e9b1e77bff49b484f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ca/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ca/thunderbird-155.0.1.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "68d764c515175fcfe9180ed408fc847938ece9a4851b905395f968b892b2a563";
+      sha256 = "f5400510482e8ca5a1b5f6bb70f336c3d67f4d5ab7419dd9309bf08b4152c86f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/cak/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/cak/thunderbird-155.0.1.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "8bae3c2e2ededfd924b5eb91f96a24fe8dde3db25287fb5b4edfa40471129305";
+      sha256 = "68e410a8edbdcabc9d59b0fd4e848acf0e532b69704ab1de8786671bc9187cb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/cs/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/cs/thunderbird-155.0.1.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "95ba3cc45fdd82fda1e6057d6d415f382fc997e32dae281d4070f553d27a3980";
+      sha256 = "b832deb0469e146132dff4ab3a59b85a1f5deae8d74bff990ebf197af63b93f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/cy/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/cy/thunderbird-155.0.1.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "46a7e035584ffcce5a18f6b61de17b79b6a8381cd13682805d927ed9dec683f2";
+      sha256 = "ac6f6110b960dbb0d5876ef58d5a06eacf37e46e6d259defd710a4ef3f19f0f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/da/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/da/thunderbird-155.0.1.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "b48a70ed8f8320fe1f1c3cac3adf82a72bfd66ba16f738aa1db2bf405578e883";
+      sha256 = "45b73763f20e06891e07c9977d7db74c0bc9484777d5f47b8bd4b7c35d2690fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/de/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/de/thunderbird-155.0.1.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "70e902a54b722c5f3560efb056a86be6198a6ec492657dfefbd184fa322c8488";
+      sha256 = "c0002419ac4606e686c5b10355fe0df4da4406e525eded6a9b394cd1d0960688";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/dsb/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/dsb/thunderbird-155.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "4d6bfef136da0b529f6e2f9134736adca042e537147ffa405c76b7056c566cdd";
+      sha256 = "63ef5c63936e4e45acea08183e076ff16e1dbfecbc1b3d9b317efe03490d0f59";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/el/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/el/thunderbird-155.0.1.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "5a92fa5b2bec89357cf2ea49ba45c3f0f0fe1cfbd23b4193a7cf9bbb35f550c0";
+      sha256 = "3e6d08d608cdb30d3ce6e53d2590abb2cd13d3ceed0c57c7a69878a848524280";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/en-CA/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/en-CA/thunderbird-155.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "6c6472c3a8d79d3ebbf5fa75d8e91e953778304a9a8ec55809562886c5655b53";
+      sha256 = "81e973812bb644cde883d5e4c45db54e912587b152536344553df0953db29538";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/en-GB/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/en-GB/thunderbird-155.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "7481a54e58155940808fb0d70a7e9aaeafeaab2e36265ca7c0e42c35775f7291";
+      sha256 = "fbc7774a58b916fd14ce058cc3ccd26cf983b79a7336ac5c0090f065bca38c64";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/en-US/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/en-US/thunderbird-155.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "91a98c5afd9834c0346c5a445af4a7c5bb422e9701e82b3241ef5c769ce75e3a";
+      sha256 = "5d04334e94458f78dff540eac5b9ff7dd837e0c2c21c2e16f80ffba374f2caac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/es-AR/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/es-AR/thunderbird-155.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "9081ee8dd0aad3883296e3546afe617f70f38cdc82bdfb9971884ceedaec2ad5";
+      sha256 = "b212b2434f5f090ac23295e653888a96226aefdb5b41c0bc381610cf31d800fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/es-ES/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/es-ES/thunderbird-155.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "8f03af2d537d065e80f886f13ae7b046c1f828d08b26e17f1dee37d7d58cfef3";
+      sha256 = "d8b973eb98830f0fac31d9a88dca4564c71c3251ffef02b9794fcc9ce9582a63";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/es-MX/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/es-MX/thunderbird-155.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "2bc974b1bc41fa995e0f18fa4dace9158cf7a0f4c6a529780a29c8c372b16939";
+      sha256 = "5c29539ecb9c9fb50aaf70dc565d681ba5a45b797193151ff60f6635957da476";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/et/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/et/thunderbird-155.0.1.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "f5faeee43a053fdc4e3bad4ae1d9f9456c2f499b1a3445ee4fd39fb8c6e34ec8";
+      sha256 = "0dff13c1394086f5eaacf3d9b9b9caf5c4f544681b76f0b698c409ffeaff8030";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/eu/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/eu/thunderbird-155.0.1.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "0e0586db355ff8ba6304c14ace00e40e8dfbf264be55255e3a5ee982d34d6bdd";
+      sha256 = "78510fe3e30339200cd564bd18b2afafe711b7f4a0d1eadf495a16a816995848";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/fi/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/fi/thunderbird-155.0.1.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "f583b9d142fee52413a49f61eed24886c5cb33949e4da0f97b4454f58f4bd6a1";
+      sha256 = "d2713970de7aca9034b5a09ba12eb36f523bfe0a2021547ed463b676233b4e9a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/fr/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/fr/thunderbird-155.0.1.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "81778aeb217deecf4356163a892e3d685a0fd2ec74c53bb8cf0dae3fb88177e3";
+      sha256 = "fb8380aa74fff5d2520019679c011587b227b569061ad800165486105d168c3d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/fy-NL/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/fy-NL/thunderbird-155.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "6a692259c4b81bd46f99cd34173c747d7d2817b628bd6c059785adb8cafb8e7a";
+      sha256 = "c8c0eedac836e0faa1a19d58e7f13a2c4b6d64b304a51127aff10165a8ae8e95";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ga-IE/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ga-IE/thunderbird-155.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "1edc446f1f9cce159b33f3268905edefe5ea91ac0ee8112e1562b1b598e5b2e5";
+      sha256 = "ff5c0e3299313ed1f0c6f082da832f125464476badb024d42851fc94e6302f6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/gd/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/gd/thunderbird-155.0.1.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "f789cc9a0a26a20785e63e595c9ef13a617c044c07ad42c02cdb022a9c2843ff";
+      sha256 = "c6d1a78fb0ce1970f685442326e0e7373a4726ac058506ffcad54ac6794d3c23";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/gl/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/gl/thunderbird-155.0.1.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "92665e82a874d39e8430e4c93c890d17dc115902a02d8fdd9a5640f287cd01e2";
+      sha256 = "db3f471d5ff850fa90c11df315ceab8c00119f1fdfec979e7c4d789490397597";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/he/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/he/thunderbird-155.0.1.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "27be01e49245401b34bb2aebbcff7cc37a4b20fa252a14ce1d8b467e574fecdb";
+      sha256 = "d833431f6a80b51f573110e64c5ddcd30b77d33a461220db7593374a328c9016";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/hr/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/hr/thunderbird-155.0.1.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "2106bbde591c14cbae44c4e6f09210154e4b2376cc69318b5aae3b1da67203f6";
+      sha256 = "19d1ecd678ca8846eb09fd16da1a264181090c498bc0b6cbcfe116505b4f55f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/hsb/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/hsb/thunderbird-155.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "4d2c2b458a0d75e1ae1f1db74df3272cfe36af4041edd51be2b79531e951bd67";
+      sha256 = "128b6f3b99e3c12e4c2bef4d59bec3f77c8517f1f6c97ff92e39287f305d514c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/hu/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/hu/thunderbird-155.0.1.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "3b7055a21ebf20736c6f25ea6a2fd86d08207b185296732918cd7da9e2bc720c";
+      sha256 = "d0587c101df72c7d01664f119aa4f0a15ada7adaf337e72d18ddf9058da42da6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/hy-AM/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/hy-AM/thunderbird-155.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "053a0501566e01c74262d35d9834a87ee17cfa5ce57821a567075597e32125fe";
+      sha256 = "859d6a1a74bad5aa4ad91bc2fa08e11b56faad32ccf431a17ca79d35b6b74b9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/id/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/id/thunderbird-155.0.1.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "7f259bcf920f3492ab949fdaa0d05200dc90d45a98583169a985fd4de4002364";
+      sha256 = "3019c76ab3052d46eaa8dd0f7a9074d1cdff4782ec5b12662d7f7947078e9ba7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/is/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/is/thunderbird-155.0.1.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "9026c32c75fee6c72c536fa6fcf88da4e9e2add8b45888368d25c29dd5e7eb71";
+      sha256 = "a443f2119f4c85b491c059b723d2b9315f07aa82058d463b47c43bb2d8a3e9b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/it/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/it/thunderbird-155.0.1.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "01843b1cf0e177dcf24273df7255b9e1e2313657fb2cb47426d312f11e9c1701";
+      sha256 = "bdcebda4a02400b8684745bdf4f448c3eefbb1f4e4e1b40209dfb6a2d4673981";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ja/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ja/thunderbird-155.0.1.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "c955d8ef48a3a27fccee57dd304e092b6b55f8da2366b5ac48271c39661b5b6a";
+      sha256 = "6824c1848f5c519cfc0e09d1d4ccf88097df9dba1dc8d162b74ee71afa517578";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ka/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ka/thunderbird-155.0.1.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "6f7b4cf9fbeb484a202d3d3bf86699572d8e3084ad4997211447aba9e372c551";
+      sha256 = "03b779f49546068e4cc6d6cb1b4a974dbe5c2562743d6d5b945f4a247bfb5810";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/kab/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/kab/thunderbird-155.0.1.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "a2870d364e1060bda929798176266951c90ff38432b7b1eb48962fbd29143d0a";
+      sha256 = "ae95520a5a1dcec4128ede242c40de831d06d230e39b5c9497c2abb35ac76ba3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/kk/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/kk/thunderbird-155.0.1.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "ad10e4160bd0971651bd47edf2cfb585c8b3c9ee35f60227ecc8d293964ab604";
+      sha256 = "f48d4ae4b3007741d3e9fea8fff51904a516716eb3f7e322b903db53f2d04ed4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ko/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ko/thunderbird-155.0.1.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "39b9d5d1dcbfc7539981ff5079026bfacf1f6dfc3e9c02495121191073203b30";
+      sha256 = "e44502a0999ebd12ed3dbdbb4d8e847aa81384bbdf895be442e788579a99861a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/lt/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/lt/thunderbird-155.0.1.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "8d39338987643d7ca0a97822fccd1c52f9c306d5c209bf201db6a2a310b07205";
+      sha256 = "5dc76a795db55ba8f33837f3758e405cf884284fae296cc045bb0dc8a3bdd801";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/lv/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/lv/thunderbird-155.0.1.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "c76596d0d244432da86da1527f35ac865fd66a6689f202e2c068a329b4ab327d";
+      sha256 = "8708e08f9f3c01217d6b902db5d215826eca4b99be6595bf1d108cb5ca3193c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ms/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ms/thunderbird-155.0.1.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "e318615a845dcc7bf0600bd977ad83a3e80dc48deb444fde9b048def61407881";
+      sha256 = "4dd228046680f0eb63e1bb87ac9d1220fade000a24a0bd0622a50d98d3f178df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/nb-NO/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/nb-NO/thunderbird-155.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "56304fbc04c6a94bc06ce46618882acb5f8eeae8d5c17296cef1f5b57a35848e";
+      sha256 = "d386defd97f04939f62b6d8555e40df67eccda1778b1d7f35abcffe4052176aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/nl/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/nl/thunderbird-155.0.1.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "e370124f89d4023b0128f27b35617ae3a9c3b6f86609d8d739c041d299aaf2e6";
+      sha256 = "c1c85c58fdae909bc1941aae0dfaa9dabde88545c3699a30ee2d86df08c90c2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/nn-NO/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/nn-NO/thunderbird-155.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "650d0ead4d613555cab4fc922a51fcbebd3aef365c090948811931c43ea92cc5";
+      sha256 = "00b3f8530a43aac8926675eb945558975de3d5b86a19de1282dc73bbf1d2062e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/pa-IN/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/pa-IN/thunderbird-155.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "6a0152e00cda63ae52e9375d54f02f35491e117e884bc888a514ade0ec1c6c06";
+      sha256 = "4b0f4c3f13d39fd5e867cc2e624578ffa1e10e3d403bb3414e61ecef8a945ccc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/pl/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/pl/thunderbird-155.0.1.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "bf1e950de3e56ce04310f7d7c9162288007e9de8b4dd473920aea883f471645f";
+      sha256 = "2b1dfdc4b27998a5427d45e660f9c6a7fe66211cc3014ddff3c3679635bbda80";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/pt-BR/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/pt-BR/thunderbird-155.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "6b50a236036dc193010d15de20f0fb837092ac5736c0d8e578e649673a15f160";
+      sha256 = "21d1b284f4aa77f5463c46a6042f3c22014d88b621548da8282ac642cc500295";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/pt-PT/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/pt-PT/thunderbird-155.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "1db07dd19b58e7d2c0cc47f9e2528cf07a7062452bc04ff14c011a8afd745cc2";
+      sha256 = "cf99e98fe5b5a75f55a07d770e8866d63b2bfba2cae81e740f9302efbbdb0417";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/rm/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/rm/thunderbird-155.0.1.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "6b3e863c9d9845b935a69c73d3dbe5100c00c9fa813e895ce94328f58d18a070";
+      sha256 = "0df328a70d0156e002725855866452e31857b8d5b4aaf44f4a68a46cc26ef675";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ro/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ro/thunderbird-155.0.1.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "a81824bb44baf732ebee66b6c20eae70f422b1b8c66451b82339f2979f9e0609";
+      sha256 = "5cedc81b618c2adcb1a2f2f40ea5d3c3b3b20dfb4e6771e37af230e11c6f3831";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/ru/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/ru/thunderbird-155.0.1.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "b6b2b8c35b61ff36b33e6c25b36037af890031068351585271780127d83f5966";
+      sha256 = "d56d017254f764056f28b95144a73c99219b0ce849265f7e77de03cde1945db5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/sk/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/sk/thunderbird-155.0.1.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "c05950d119b9eea5c133a209097dac41f4cb0438669ddeee43a84570a19522da";
+      sha256 = "5e6317a041257a2979acc698f4d588cbce27b9833fa002e403108f3ea88ecd96";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/sl/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/sl/thunderbird-155.0.1.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "3fdd44ea51103368d14892ebdd89cc93e7ec1d7ab047628b01cc468a64b15ef4";
+      sha256 = "f92f2225a6cf546067709604fe97f0ea4d5a319e230b0eb92181620da37a176f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/sq/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/sq/thunderbird-155.0.1.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "0738c03e8f574c3eaccd3a1add94eca7540e303831e8507a776f044f7c74bd84";
+      sha256 = "972f77b577f64fb74377ca23955196dd2d9058e9a85dc0f650d196a0228d0576";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/sr/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/sr/thunderbird-155.0.1.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "b3cda237dc5edd8969de729d733e4b0f389b13a0871f58072c0a0c3fdc6d89aa";
+      sha256 = "74f0a9e95665af1d979c539426f4cc542274b1d5512e6d7f04c740c1c1061ce9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/sv-SE/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/sv-SE/thunderbird-155.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "bb41de5ba611f15f566d366dbfd38c69d11629e6f4059be0e1898289e0777df8";
+      sha256 = "b098db087ba87ba9edf0d5687de0879bd1f95b7af6a94eb81f3006cbf4dfce7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/th/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/th/thunderbird-155.0.1.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "51345840b3aef03782912b76d3244f9f215c7429e2fc4a2483723f2d603cc528";
+      sha256 = "7eb35626a661ec5bd453cb52bd5d09cfb2bd7f77584147ab277f18b7c9a77baa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/tr/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/tr/thunderbird-155.0.1.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "9067bc8c79defd8546c198779bd3aa7add8f8a2cba8048dde8a03c9c4da1e982";
+      sha256 = "a984e7a591677ce866a51421075f1932469339cfdbe4a4b30fda0ed008fb8982";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/uk/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/uk/thunderbird-155.0.1.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "9fabd16fc78941ffc258441fe08bf9c11dc78665e2652a0a148935cf53578385";
+      sha256 = "e13890d9f570aa8f1dfc441a5c1ccd4095b9925b6bc1506b5da82db8cc460343";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/uz/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/uz/thunderbird-155.0.1.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "09e078d667abd973afd480a41770e0dea2214aa53aabab83b11de8ff2eedf8cd";
+      sha256 = "d737c9579087981b61113291211c40bb19508498fd9cf03dcec3d6bb35cd6314";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/vi/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/vi/thunderbird-155.0.1.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "14501e108b852d5e9bfdeb6dbb5c56c04b0d6e4121cc019977db0de9aef6e2ad";
+      sha256 = "dcdb8ec1a3fa66703e833fd81212767e2dff10fdfb2e93785cf4d2879cb79f84";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/zh-CN/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/zh-CN/thunderbird-155.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "a02b39c0d87d8cab72e90c4f622b34997189a5383f60d75000f04d6eac4b4301";
+      sha256 = "369154bc5c045fc815ec2b8df153ab764db8d5e03c1c65360d42af7038961293";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/linux-x86_64/zh-TW/thunderbird-154.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/linux-x86_64/zh-TW/thunderbird-155.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "3c26e86f792f083253d75e1d002c8cf649f91a0ebe91525d7813856d61682173";
+      sha256 = "faeb0029ec6840b97a9836d1053a6164d46617b0a4a0c7d8cfcdf61ed5b84f4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/af/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/af/Thunderbird%20155.0.1.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "dae9ed683f9ea7eca862cc7b9c64952034e380f6383f6d38d0a7b405a57eae28";
+      sha256 = "715b6192c8eb5b2c3f0a566849cd42f7c5805580f14688d60c3b6a945ad4a2df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ar/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ar/Thunderbird%20155.0.1.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "8bf0e5a6fccd7a02cc44917c1882cdf6f798c74d5aea3ee1d4bde62e9e1f3ac5";
+      sha256 = "8039875aa946d37d2a68756879abb238085237247d09ab2bc624998a66e36ea2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ast/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ast/Thunderbird%20155.0.1.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "f33a90f38ddd4d02a6386a4c5cc5de8e26ca296b1e4f10d47a8a14793e3b83cf";
+      sha256 = "43651ef301dca1593ff744b837f09873b46b4e5f621a964d7563ae5113cec9ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/be/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/be/Thunderbird%20155.0.1.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "393035c5ff5bf1ed49970d2b9544bcffa94a21ddc3d885300c247282c3a4a572";
+      sha256 = "22f82298b1b3c9c6b2d6e75cacdc4ac81ad622a5768657916c260aedf850a649";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/bg/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/bg/Thunderbird%20155.0.1.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "464163b0bca2abdf480115f3f1dfac156e00132681243227163320e9cf5353da";
+      sha256 = "3940d01f64ef99a02449a7236b7e60180020cfba9d47b27823f3e51cdc5dde5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/br/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/br/Thunderbird%20155.0.1.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "0e8d676798a796fb69d0d6bbb79f03806a6ec244e7276a8d70d05a69c05a68a4";
+      sha256 = "c048780bc990b4c90ac50485a918d4d08c256edf4e21d2fee370de8ebfb0105f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ca/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ca/Thunderbird%20155.0.1.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "e974c8243c50bf3e9e8f3538610e5d6a165b662dfcae40d2c6d45bb7fc8dd6e7";
+      sha256 = "8b26d8aa6bcbf8f1421540183aa49dc6b223d2ea2175d7d37c00630b212b03fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/cak/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/cak/Thunderbird%20155.0.1.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "340d62f3cfb0d715ab0f0fedd320918f3689b14b28d9ef0bdd498e88d2d7e33f";
+      sha256 = "08dcd5915d6fb6067a590b410febff762d4fc08d1508877af90ecb79a57581fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/cs/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/cs/Thunderbird%20155.0.1.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "1fcdc17e5fb4cdc3aa06c69cb42783edb83c35fc61f7e8e0a1a3b86de5fbae67";
+      sha256 = "cb7b9986f13742bcbb7130e3599d562e671fe0a7b11b3e417b57201f4d21c6d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/cy/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/cy/Thunderbird%20155.0.1.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "5cc56306fc3550a749d1b7d497b281e4a38b4bdae95cba428e662f65ea1c4d91";
+      sha256 = "0891ebb57c5c789bbb3bc558eb89fd0cd6b084f65f1108bcbfdcbeb629cb9cb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/da/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/da/Thunderbird%20155.0.1.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "7d6e887f268d0d1af6714af9947ded68107eb0084290d646b62d60fe043111b4";
+      sha256 = "4c33910536cbffb23ca857da1c678bd5981c0cd4a2ae711a4db3421b67b63eca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/de/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/de/Thunderbird%20155.0.1.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "7f219aa950f304cd8670f61802a9dc8fb74cbc2cc1329c47e63b227a5e102a6f";
+      sha256 = "e7bb2acd6656cc0b1e7accda181aa22fbb0a06eeb3fa72c3d4a661843c3beb93";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/dsb/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/dsb/Thunderbird%20155.0.1.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "309498baad7bcb64cc2b0902d6ba36496c65564547f902e7285d9064919803dc";
+      sha256 = "92fba131a20db31470f27806298d5aac8e4c9e6e5ec74efcf33cd2011e2c2b03";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/el/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/el/Thunderbird%20155.0.1.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "35478ebd64ea24bf3916d04a2f5a2d2e67ac4018ffb4e54afacc241d03e2e0fe";
+      sha256 = "423e76b2cd90479c8814b81647779d11a0b1be2de883ac3a5b9bd56547a15261";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/en-CA/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/en-CA/Thunderbird%20155.0.1.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "cb2bec5b26f8336d405653a27f79711d8cc896d0953a05ca1bfe646f39517ec1";
+      sha256 = "d7b098e0179b3fb935e0a520e6f4c34b8fff64d2634608cc878257c70fd20876";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/en-GB/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/en-GB/Thunderbird%20155.0.1.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "19f5e33bc0b72e306f7a487be13f1b2e1e550bbd05edab533bf9a82672d70201";
+      sha256 = "cee61b0b298e01d96f363273f83f5b57a09aeb8582399751dcfe121fecfca53d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/en-US/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/en-US/Thunderbird%20155.0.1.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "062855b04554718c499806d112132f723af0e9906a8a9d24bf2a34fb7463bbc9";
+      sha256 = "838bfa07706c64c00be5fe843dde1ba1e9ab471f24de4fa078b4e3b7233ca8cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/es-AR/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/es-AR/Thunderbird%20155.0.1.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "78f3330b0b0de5c32776cab433e468e2d9ed6dca8bb8ae62a991dabddfa8517d";
+      sha256 = "65dc4a858174e09afe3e899c72879dc785632c54eaa931d9a7316e1635d2d69e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/es-ES/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/es-ES/Thunderbird%20155.0.1.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "c1ffdabc19701e319d073ac0275d4a7b0e9720de2ad0b33dd85161a3e3cd5273";
+      sha256 = "4c8868ca0f9846bade0c7546561040ef8dca6277efe44b110cd1828386faf435";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/es-MX/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/es-MX/Thunderbird%20155.0.1.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "89399a87fd6b8f9dd23a33779a5399d6c0b7e127c6dc25c6fc384f58078a0e38";
+      sha256 = "a0690c7f6b1bac7b4ade1193484bed719cbf294297099cc7b7aaf958967019db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/et/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/et/Thunderbird%20155.0.1.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "3c679c5dbacfce159c70c743ec46c2cb2ea16d68231a66a896cf4ba337ba135a";
+      sha256 = "eb747d105a00b9f0bef287ee58abb5453ad710399bd579853ebc30938d85ca9a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/eu/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/eu/Thunderbird%20155.0.1.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "67c688058d82924f4ea6c08f3fca07b47261aff0f88a79da217f44b00e0b3e57";
+      sha256 = "96f079fdbe556342b59d75fbcda817741c7c7114d21632a0ebda5c693c82a868";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/fi/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/fi/Thunderbird%20155.0.1.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "a4db21dc2370ed7132246f3fbd5a3f25ebd024f06e846e7073b9faf3544b56f1";
+      sha256 = "591ce2b4f0a8a9ea03e8c16f2f7ac7bf22ec2e300fdcbb835f1d30538592a2ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/fr/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/fr/Thunderbird%20155.0.1.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "643112873d942a23a54c7c6bb8ed353e3cd5b4ccc51da333c0cf137072c9de60";
+      sha256 = "87439c2a19808b10d94e6eb1db01b3f3becc50c665e0afff5e6fbf2e3453db77";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/fy-NL/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/fy-NL/Thunderbird%20155.0.1.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "d5bb9f3a4ace8eb29ba1a2f588a83e4ce1bbe9b2d72a8a3ad06e71dc9a0e6011";
+      sha256 = "8fe9f1d9d4ca0549b0fcbdd7275ca8e40b41ea7427b886c0aaab6bb96a7bc750";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ga-IE/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ga-IE/Thunderbird%20155.0.1.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "fe90fb73a03da74d553fc0cf7699601fbd4cf0d54bacf64a2943b67aeba7c74e";
+      sha256 = "923e014abb5a55c65d12707a3666d8412f1e58b98934ce38d6fd23a52853c00c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/gd/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/gd/Thunderbird%20155.0.1.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "9273b9c1ba59a34a0ee2414ab3cac72dda32537b2fe1da4f95210141a3cb559b";
+      sha256 = "5dd867e29398cc624ff490b38b526d6460cd179cd293e09c35e10eae3ac97244";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/gl/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/gl/Thunderbird%20155.0.1.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "b840242eb32dbe0026ab4287981ea6f846f82505b6509b7a9dbaa5d8dac9f23e";
+      sha256 = "a3bb27c383883db18a77d28fad6eebd825bc0760717d1e9dbfb1b12b2a99543c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/he/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/he/Thunderbird%20155.0.1.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "8f3fc554906add339ac719571ce7d1479b67941206f52cdb7fdb6a5a0c3d19ea";
+      sha256 = "ff33c016d50fd878b90873591a6d824c7723b8b53529a5948b6940c0e7e17bb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/hr/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/hr/Thunderbird%20155.0.1.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "4f31795b3845f9b0b22aa253ed4c4e69de677050bdb1e49506cc3cb494a2f093";
+      sha256 = "c674c39aae374aafa118bdaf4f77a1812039309ab7cf2d44fe8de9598adbfba4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/hsb/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/hsb/Thunderbird%20155.0.1.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "f9b8159a99a94f07899ab6932e609c4a528d1d4a35c364c9f6323a5c06bb315e";
+      sha256 = "a18db0ca7621b7546dd7ea05c0923a04b67602c06362ed788891febf74e13b59";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/hu/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/hu/Thunderbird%20155.0.1.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "7c47e8e0988c5eae6f15cad4d7278b23982ca1d1ecf5e8a091bc8da3fdb95c6d";
+      sha256 = "382dee2bfd6a2f78e515b6b2fe9560f2b8e5b6b4f5efbee844a8c9d736d61a9e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/hy-AM/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/hy-AM/Thunderbird%20155.0.1.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "95a4403707e04a398082672a24f3c0045c98db3ed1d0e5b4e65e4498c01cb6aa";
+      sha256 = "3b7a7604d8dd3b51e5d9761c9d01f58aad15fa1f6ad0c275275a00fe204ab213";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/id/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/id/Thunderbird%20155.0.1.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "bc0920c445af825b785c6b7df9740c998ad0c28322a41d32b1097cd955979257";
+      sha256 = "563d269f840ff254d18ec62a30266536d811d41129d3d455e350265e88a97f6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/is/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/is/Thunderbird%20155.0.1.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "fa72e0a11de46cae7413c2e390c26cb9c291b961f7740cceb9b68c73694efc0d";
+      sha256 = "feac3a1a084640cd6db708a162007490ae89a5150700925d371b2e464a9bd95e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/it/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/it/Thunderbird%20155.0.1.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "015c9971b40ca24bace8dcb58e99d2fd41b0fe44c7d78378c3f17e8a9fa0be32";
+      sha256 = "f0860025ee7119b004ef665f8f71577513b2c6ba937d06760b1816b2bb595f0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ja-JP-mac/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ja-JP-mac/Thunderbird%20155.0.1.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "c630e5158cac7e8561a6f15dc1d5a9461a6582f01bbd37e62a4f99f1626e4c34";
+      sha256 = "6f8112c6f8e92927cd7d9fe5385749b450501139a920783a4150e818ec1a2ff6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ka/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ka/Thunderbird%20155.0.1.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "918a758c2ac8860db3449e7784f0343def3a5c3d803c684632993e1fc0970735";
+      sha256 = "1028143730a14cf8fc403facced2beba0f52794407b8f935a44eacf3b43f514a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/kab/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/kab/Thunderbird%20155.0.1.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "d32e3133e440486ae3734a647bded667036c501ff01dad2602fc2c26d9f18850";
+      sha256 = "8664a75c7d0ac79fba8b9d72a27690ca1590efd44fb9828c4c561b0804c6e423";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/kk/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/kk/Thunderbird%20155.0.1.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "58fc70016dbb0f5398f086627f8b84124aee5e68a3585a5446e9de7fa0b7eb08";
+      sha256 = "91939503f51dab62159d264fdb4d01ab97f183ffc4d8af06e2382491e2a79ff3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ko/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ko/Thunderbird%20155.0.1.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "e541600e7dc5de43ab7f6bb318122a529d885e8278bc2597efe3a07718306d64";
+      sha256 = "7a12a4f049c444037ff38c413582def30aa5473ea2c6ef648fee5db6cf4850b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/lt/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/lt/Thunderbird%20155.0.1.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "ea33ac7b0676f8e3554073dadd968e1a6c6b80a49c52db14a0685f95e8160134";
+      sha256 = "b06efeed3ff9d387ac55f5678bf6de97b7050306acd39af0beec8fe3471b6a9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/lv/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/lv/Thunderbird%20155.0.1.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "5cdb14f63013109b9467f1f422074631d8bf3bc7ece2268e012cf3e89f71a0c9";
+      sha256 = "36faed7a24f1169b44534b92833abd78ad05a0ece6f58d02e487085adcef07c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ms/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ms/Thunderbird%20155.0.1.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "9fac2612be2619992d67f2ab289c2290ca05bf6ed3ba5a344db8aaf3bdae0f80";
+      sha256 = "14451bbfc2359b6c80800d5a59a3fd4dc2217b0c73f8ba27a82cc4086356a2f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/nb-NO/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/nb-NO/Thunderbird%20155.0.1.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "c15782cc0bbb396a8352864760e0436dbdb8339dffa3fd19eabbe0d497739de4";
+      sha256 = "2b895990c6a7a23fe71f24403a37e22d6fcf2313732a48fe672abb0376dbfe09";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/nl/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/nl/Thunderbird%20155.0.1.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "86f3b05ab302c3ca41fa458bf78d7f19fe650e11103ece6144fe05ae46ff1c27";
+      sha256 = "24e9cc52a6ac6d4f3347a2ad376974da1edba05be84e91ff5498f0949c819f90";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/nn-NO/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/nn-NO/Thunderbird%20155.0.1.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "dc1cc135c4091bdc92b32d215cebe58d4a58719f76efcd3671cba41aab72a378";
+      sha256 = "f80b67c55b739d0ccf9ed4fd82d916d69e77476d2877fc8de561f49c5c126d76";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/pa-IN/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/pa-IN/Thunderbird%20155.0.1.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "aeada0961ea5d1c87b6bca98045db613e89ef046771893b60537006bfb47311d";
+      sha256 = "2c495a8916932ec81040bba51f6af7906f8a4dbb354b7d44719ce12235abab73";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/pl/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/pl/Thunderbird%20155.0.1.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "5ac70fe7cebccdf7a486c3da85e78f1736479e5c3dd6851d0058346cd724d4b1";
+      sha256 = "966ac908e1b7f3bcc41dbcbcd02ada6db2e81bf51a5560496d624a5eecbf23e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/pt-BR/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/pt-BR/Thunderbird%20155.0.1.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "9c2b3e6c825bff9f36fa1c961458f32a891b3177db56d113cd78074da484f901";
+      sha256 = "f825f51c4b12e6ccb4458b0c8eee0344112203575166861a3f8fb8b802690432";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/pt-PT/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/pt-PT/Thunderbird%20155.0.1.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "1a3764cac1fee78580b8126443bd26c9f6696f330b57b589e86b445b6ddd2262";
+      sha256 = "4512873d8844e10dda76a0a7953b4aa3b1e8637116224513a586c999bf9070bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/rm/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/rm/Thunderbird%20155.0.1.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "2fdf518e6f301aedbc007e2f2b1a947447f8eff94674c6131d517613b021e123";
+      sha256 = "ae185d51a935cdc3510fc740af0eeaac6c785e3518087a56e45f8bd4289c6986";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ro/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ro/Thunderbird%20155.0.1.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "55baf11497063b3648da65542f290b7a2f6b5377ed58270fd906347ead2f79b7";
+      sha256 = "7f584a69b1d01f15f2bbd80eea510cce20d449b7d4fa321784f14a3c19d31d07";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/ru/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/ru/Thunderbird%20155.0.1.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "346fa7b2b225b18dad23fbc277faef83c0f307318710188168b48a81b72613ee";
+      sha256 = "481791f4795e3fbb3e322823250ee7bc92606088078280460d5c23901deeadb0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/sk/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/sk/Thunderbird%20155.0.1.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "29b2e52db62569ed878ee860ee3b2f76ce6129c6e0aef05834d785f3c45c8874";
+      sha256 = "e0bd16fdbf64d8367078f77784992127fefee5b3515c9b15692a0c09e1e33c56";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/sl/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/sl/Thunderbird%20155.0.1.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "0c4f4a369c9dd3debf9c3788d513f182a972c08bb96f2849cfd2417183f25545";
+      sha256 = "e4f7dc3bf108a5d8d62bdfc7f83fc89f5d82e4ec59c9e9467d3885bcb48b43e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/sq/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/sq/Thunderbird%20155.0.1.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "a5fc83d48adf07d68351fb492d4d0f42a08110ae5219d90ee52e7634ee87cca5";
+      sha256 = "35a9fe5fe84808e00c0d5a2e44213c4d533758a1ea64a1d5317b814d9fd1bcd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/sr/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/sr/Thunderbird%20155.0.1.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "e8f156b30f9b5412fd84a11d435936e1e5d3cbf68cd1532bdb5ac9c745c8d546";
+      sha256 = "65a7fe253e757ffeb450e320fcd1029064ed8515b1e9ec211deb6eda205f95d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/sv-SE/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/sv-SE/Thunderbird%20155.0.1.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "0c43cb06a5a8ed20466397893ae9317f45f34d21ffa873cb401a63307e56adef";
+      sha256 = "776dc5c376c136775dc36ca1d564ea48465cc4f1a18b46733a9494b2138338ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/th/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/th/Thunderbird%20155.0.1.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "3a606cdea052d8a23149189f9f19aa844c056c0ce5ea16e1389553c2e2b9bd2e";
+      sha256 = "f642007de2d31d597232d3499af6e14e6a03db7430ae1daf4b4ee3e589df53f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/tr/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/tr/Thunderbird%20155.0.1.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "50310092482823a1b3fd9e471062f7e82f613db2ef32b5617eb5d82a472f2764";
+      sha256 = "c8520f146d166d0d63bddb45f39dea5fca2bcbe2d01ca8fda9ab2705bc090621";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/uk/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/uk/Thunderbird%20155.0.1.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "89928e91f09708f354be725f5166bc725db805a86ba34d252cbc72a5ee69bc3d";
+      sha256 = "e1ec284dc8da52b36c5abf6253fe36cd5cac238c0e6ebddd78df16b5f7ae6d2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/uz/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/uz/Thunderbird%20155.0.1.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "94735384fb32978d86cc402c6ac6dbc8c86401fa2493c22cfc49453a397d6852";
+      sha256 = "2a7284bdf22eadbbebc7324c002946c3484061a95849f27e1fba41acaf494a1a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/vi/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/vi/Thunderbird%20155.0.1.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "ed2539583a1f4d424bd31861492168f2a3dc5b560dd385d4880b45295d6f8a80";
+      sha256 = "c33b0f059bb2afdab33ddc04a853f17b3a11e306b183744ee6a0297a6d643dac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/zh-CN/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/zh-CN/Thunderbird%20155.0.1.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "216ccad2ecea99f52221b02036841f7c507aaa09b0e0d1690aadcdf1bdcfd006";
+      sha256 = "763f3b9c90d21b72dc7b35b0f3bdfb0edcb878465304496b8821192c3fef3c95";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/154.0/mac/zh-TW/Thunderbird%20154.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/155.0.1/mac/zh-TW/Thunderbird%20155.0.1.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "1dea6570d3b10297d622d9fd7c7040f5b674480042304d66d67f7f69e478ad09";
+      sha256 = "5630fb72665fe5bc0e1b302456062df01ca1ed39ca696cda0d28200abb5d2ab1";
     }
   ];
 }
