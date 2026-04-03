From: =?utf-8?q?Ond=C5=99ej_Kvapil?= <git@viluon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2025.3 -> 2026.1.1
Date: Fri, 03 Apr 2026 22:35:01 +0000
Message-ID: <506422.patch.a17d7a855d68@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422/commits/a17d7a855d68550bca84dd7f97dc023d3c43d9bc
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.3.1 -> 2026.1
jetbrains.datagrip: 2025.3.2 -> 2026.1.1
jetbrains.dataspell: 2025.3.1 -> 2026.1
jetbrains.gateway: 2025.3 -> 2026.1
jetbrains.goland: 2025.3 -> 2026.1
jetbrains.idea: 2025.3.1 -> 2026.1
jetbrains.phpstorm: 2025.3.1 -> 2026.1
jetbrains.pycharm: 2025.3.2 -> 2026.1
jetbrains.rider: 2025.3.1 -> 2026.1
jetbrains.ruby-mine: 2025.3.1 -> 2026.1
jetbrains.rust-rover: 2025.3.1 -> 2026.1
jetbrains.webstorm: 2025.3.1 -> 2026.1

Not-cherry-picked-because: the structure of JetBrains packages has changed in master
---
 .../editors/jetbrains/bin/versions.json       |  384 ++---
 .../editors/jetbrains/plugins/plugins.json    | 1413 +++++++++--------
 2 files changed, 902 insertions(+), 895 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index d3b6a74f511a..6574527fff73 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -9,38 +9,38 @@
     },
     "clion": {
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "44ae3da5358ba010a62d55ab412b72f364c5dcd2c2dcd2004ae34b7463807bbd",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1.tar.gz",
-      "build_number": "253.29346.141"
+      "version": "2026.1",
+      "sha256": "af97e5636bba682908f2aed97065982cbc717165a9de0b5391d05d2a869c201d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.1.tar.gz",
+      "build_number": "261.22158.273"
     },
     "datagrip": {
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.3.2",
-      "sha256": "cb6ed6475d21eb8d30754131bd24003c114096bfa84ffccf334dc11cf8ac60cc",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2.tar.gz",
-      "build_number": "253.29346.170"
+      "version": "2026.1.1",
+      "sha256": "5d7e4687ec137a9e04a96ee93f59c156dc664a9b9844583bc4af80515d2a3ede",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.1.1.tar.gz",
+      "build_number": "261.22158.354"
     },
     "dataspell": {
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "37f13426ce4f5d859d7db246f2328ccbad61adf361d43c784cb6932af6644c28",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1.tar.gz",
-      "build_number": "253.29346.157"
+      "version": "2026.1",
+      "sha256": "15c6df941cc7b125af91756dae596dbdbdcf8e284ff75b34826df0995df3b910",
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1.tar.gz",
+      "build_number": "261.22158.332"
     },
     "gateway": {
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.3",
-      "sha256": "90c8a54f619245a5435c343f94f39595ab59cd3cbada569e2b1e28bcacdbcb4a",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.tar.gz",
-      "build_number": "253.28294.342"
+      "version": "2026.1",
+      "sha256": "dab385725635e1ed3f87eb8b010fc3db7dd77bc677de70866534e101d9cdfc57",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.1.tar.gz",
+      "build_number": "261.22158.290"
     },
     "goland": {
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.3",
-      "sha256": "6151856286ea546eb8af9aeb025772cee6bd57134f45494a818e8da20a8691c6",
-      "url": "https://download.jetbrains.com/go/goland-2025.3.tar.gz",
-      "build_number": "253.28294.337"
+      "version": "2026.1",
+      "sha256": "f933919c3b28df4ee3f96c05b29a10459f083764c5cb2e6e52f2f28e23611e26",
+      "url": "https://download.jetbrains.com/go/goland-2026.1.tar.gz",
+      "build_number": "261.22158.291"
     },
     "idea-community": {
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
@@ -51,10 +51,10 @@
     },
     "idea": {
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "21e1b90b5ec684767a03498ba424ef3f9acc5dbf759cceefd5edd474f043ad6c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1.tar.gz",
-      "build_number": "253.29346.138"
+      "version": "2026.1",
+      "sha256": "f57d3dba9970c774cf377583629aea540418e677ec6365570e76dea9cb2f3f9b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.1.tar.gz",
+      "build_number": "261.22158.277"
     },
     "mps": {
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
@@ -65,10 +65,10 @@
     },
     "phpstorm": {
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "fd8937ab6b79605cefc9917ffe6a08e05a6b7cc0256fa2178623d24ec322fa29",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1.tar.gz",
-      "build_number": "253.29346.151",
+      "version": "2026.1",
+      "sha256": "3a949cfd78389d687d5d1a5537c14b695d46c33f246ccf92f56564dbb8c9ee06",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.1.tar.gz",
+      "build_number": "261.22158.283",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -80,38 +80,38 @@
     },
     "pycharm": {
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}.tar.gz",
-      "version": "2025.3.2",
-      "sha256": "60b5cef9886e9587e439247a7e364aba9a663dafae2eabcffc4e0dc409bba3c4",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.3.2.tar.gz",
-      "build_number": "253.30387.127"
+      "version": "2026.1",
+      "sha256": "6405985fe82bc6a419005388930cbe318b7419b82cb09c8494035a2be8511b0f",
+      "url": "https://download.jetbrains.com/python/pycharm-2026.1.tar.gz",
+      "build_number": "261.22158.340"
     },
     "rider": {
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "ba840f7c48da7f118cf57aa8c22df30120d16f175fbce3bec6a65590ed87f2e8",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1.tar.gz",
-      "build_number": "253.29346.144"
+      "version": "2026.1",
+      "sha256": "b2b611f3e7cb13dd46ef7158e21aaab13cc6d4b25ba600cda219497d1d4a0e51",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.1.tar.gz",
+      "build_number": "261.22158.335"
     },
     "ruby-mine": {
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "e9eb2011ca2d5694c58c011690bf544d026e3a7c1c0c8de9bb37a18fa0cf8118",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1.tar.gz",
-      "build_number": "253.29346.140"
+      "version": "2026.1",
+      "sha256": "059b1132e15e939504a35e861c570477a8248b521a7ed58f03af769a079f397a",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.1.tar.gz",
+      "build_number": "261.22158.284"
     },
     "rust-rover": {
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "5a1b34e10a1c59eee30694236baa8233c7787580769381be01b4ccb09618ec89",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1.tar.gz",
-      "build_number": "253.29346.139"
+      "version": "2026.1",
+      "sha256": "aa23a0007cffb429f21309634f2d43d2c241856a4e5d90827f952aeba3d98f39",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.1.tar.gz",
+      "build_number": "261.22158.331"
     },
     "webstorm": {
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "08a851d216b741c49ebb6846e178fb823d329fe7b9824a2134b68c8fd25ba2ae",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1.tar.gz",
-      "build_number": "253.29346.143"
+      "version": "2026.1",
+      "sha256": "964ca21a07a120c91e234f5d7b6762369696c1a6654378624c15103b87215fec",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.1.tar.gz",
+      "build_number": "261.22158.274"
     },
     "writerside": {
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.tar.gz",
@@ -131,38 +131,38 @@
     },
     "clion": {
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "b96c38c3d2f7ff7b988d75c970fd0e90363e09b8273106defc9ae3defa868ed7",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.141"
+      "version": "2026.1",
+      "sha256": "d4dd492e91c10054833982e5f7c2b10c1a469a054c95116e578f7f6b68c61df4",
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.273"
     },
     "datagrip": {
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.3.2",
-      "sha256": "1a6feb3aa255dace332cc18b868593181b6ea62c3d9f0d36f90032ca0517d068",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2-aarch64.tar.gz",
-      "build_number": "253.29346.170"
+      "version": "2026.1.1",
+      "sha256": "07fd16e2ee353d42731752eba64ab923e645c139accc58c14c266773088d0a2d",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.1.1-aarch64.tar.gz",
+      "build_number": "261.22158.354"
     },
     "dataspell": {
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "40afd38cc704cdff2be89b9f0d67bdbcb1699d7b37b25d34d44d2d52ef6a46d3",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.157"
+      "version": "2026.1",
+      "sha256": "24a016d18b703438e4dd49f87bf7168a9ade008f2925a2602cdbf1ee83b0e114",
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.332"
     },
     "gateway": {
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.3",
-      "sha256": "204ed3f7262877d0a46aaf30c5bafb7216b4e9736bebee71425c993c18486af8",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.tar.gz",
-      "build_number": "253.28294.342"
+      "version": "2026.1",
+      "sha256": "7634c8c8ebdbe8d7a540b64082d7dc2916e2c6db7b413dc4449850b84bf9301d",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.290"
     },
     "goland": {
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.3",
-      "sha256": "c530dd4bcc7a075a040b64859ecb34142c8fc0399625c5a13ae2d7a8f5974340",
-      "url": "https://download.jetbrains.com/go/goland-2025.3-aarch64.tar.gz",
-      "build_number": "253.28294.337"
+      "version": "2026.1",
+      "sha256": "8a7023270f71ce91a3768e29828a90c0cf99c849ef2d066080fb784bf2c61718",
+      "url": "https://download.jetbrains.com/go/goland-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.291"
     },
     "idea-community": {
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
@@ -173,10 +173,10 @@
     },
     "idea": {
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "095711329d1e9c14641ba426e652d4dbd3885b27c9a046e44725ae677491e8c3",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.138"
+      "version": "2026.1",
+      "sha256": "c235f664c35c20422c3ab28c850b86ea4ab7a05d9df9c027581a3a8c98be401b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.277"
     },
     "mps": {
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
@@ -187,10 +187,10 @@
     },
     "phpstorm": {
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "7648667f85b4c45928b04d4c26f22882a8aa65a787a64fa2f7affe51a1bc2a61",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.151",
+      "version": "2026.1",
+      "sha256": "4ada12cd2c787f179e07e3e7641e4f084ccf26e5826be1de63dbba8461a55078",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.283",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -202,38 +202,38 @@
     },
     "pycharm": {
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.tar.gz",
-      "version": "2025.3.2",
-      "sha256": "92985c4fa6bb255ef616a713abb8aebc0728952816745bce6e7fe8d2364febd8",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.3.2-aarch64.tar.gz",
-      "build_number": "253.30387.127"
+      "version": "2026.1",
+      "sha256": "1f37a0a743245ba4bed8297cf1dc84db856bd1735a64c1c187f1282ed9b2e95c",
+      "url": "https://download.jetbrains.com/python/pycharm-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.340"
     },
     "rider": {
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "19080fcdc48fa0f743ed60927b71975a3c478b805296161cfd8a0aa2c04c8f52",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.144"
+      "version": "2026.1",
+      "sha256": "2125027ff14cea281a0047d955f2f7181a4e6ba7cc7b97189da3be79c26f5310",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.335"
     },
     "ruby-mine": {
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "bf603c6a1ba1e618afdb70589648447cfce53b4daa7a0cc68073c1b77e727d55",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.140"
+      "version": "2026.1",
+      "sha256": "d1b3c6d9ffd19943bc666c4db6c1225c67526a19f8695c3fd0e1c2b86b8c2436",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.284"
     },
     "rust-rover": {
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "fb0f81c9d2a2a604718484954b261a642be9ed6f51de98fcdc6cedb32b0a4c9e",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.139"
+      "version": "2026.1",
+      "sha256": "8d4eb55d0fb7ce5887df2ea7cfaa3c53f0eb464676bece1f7fc15dfd13dbd1ad",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.331"
     },
     "webstorm": {
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.3.1",
-      "sha256": "fd8bb3ee70c549165d9102437bca03e857fc147281c1d7382249d4690c31dd87",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1-aarch64.tar.gz",
-      "build_number": "253.29346.143"
+      "version": "2026.1",
+      "sha256": "53d7bde3570494932b2052b7e562c3f6a002cbb1c9ed813362f7eba0d9ad4a6c",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.1-aarch64.tar.gz",
+      "build_number": "261.22158.274"
     },
     "writerside": {
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.tar.gz",
@@ -253,38 +253,38 @@
     },
     "clion": {
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "9a8174c9229f9c86f86da1a8e2bdab52ffb369ea0781b57eb245703ebc8307e2",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1.dmg",
-      "build_number": "253.29346.141"
+      "version": "2026.1",
+      "sha256": "9b70048290e350330943bdf6d17baaa441f07b822d617f0962ad19a484da29cb",
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.1.dmg",
+      "build_number": "261.22158.273"
     },
     "datagrip": {
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.3.2",
-      "sha256": "0383a0a4f2fde583b62ea7d342e5718b0fa306fc8349541c75bec5ae841fb4fc",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2.dmg",
-      "build_number": "253.29346.170"
+      "version": "2026.1.1",
+      "sha256": "35c7c532c75321cb29e1f77c3e37213be15d218a37f99cb69eaac93e3b07e4b4",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.1.1.dmg",
+      "build_number": "261.22158.354"
     },
     "dataspell": {
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "388d956dd6243697a162c062c76b2fee4098f4f3405badb07a69ce6df7de6017",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1.dmg",
-      "build_number": "253.29346.157"
+      "version": "2026.1",
+      "sha256": "c3f9c52dd7478bf97b56a40a9e0c61626fcb2f8f5e89ac1784afb118153a123d",
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1.dmg",
+      "build_number": "261.22158.332"
     },
     "gateway": {
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.3",
-      "sha256": "282fd7f302d95adeed022f8d6c679d3292778f96205394af52dd090f6201f338",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.dmg",
-      "build_number": "253.28294.342"
+      "version": "2026.1",
+      "sha256": "ecdf460fe1e8d8d20763bacec0a96d2b45b08beecd551366d28279682cf7d938",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.1.dmg",
+      "build_number": "261.22158.290"
     },
     "goland": {
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.3",
-      "sha256": "e1df4f10b158c7788736559666244e994500a40db5b08661e2691357d269dbf4",
-      "url": "https://download.jetbrains.com/go/goland-2025.3.dmg",
-      "build_number": "253.28294.337"
+      "version": "2026.1",
+      "sha256": "cc50235d274e69fdc2db34030eb88e2bd176c4ec464eb03269c547521d12a9c9",
+      "url": "https://download.jetbrains.com/go/goland-2026.1.dmg",
+      "build_number": "261.22158.291"
     },
     "idea-community": {
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
@@ -295,10 +295,10 @@
     },
     "idea": {
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "adf5af3839e07ba6387bf0eca94df2f44c829023a1898170eacbc5cbafce0393",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1.dmg",
-      "build_number": "253.29346.138"
+      "version": "2026.1",
+      "sha256": "74de5e8a49d16aa1892115a67506df3b932b8806c66ba494ed573a72901c1899",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.1.dmg",
+      "build_number": "261.22158.277"
     },
     "mps": {
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
@@ -309,10 +309,10 @@
     },
     "phpstorm": {
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "11988bcee5d94b271ea67aeacd3e836029595a6cfebfec2659565fc18a4ad2d1",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1.dmg",
-      "build_number": "253.29346.151",
+      "version": "2026.1",
+      "sha256": "28de0e55e47b4c203e3e28077a68747884fecb7851280185265105991738e578",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.1.dmg",
+      "build_number": "261.22158.283",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -324,38 +324,38 @@
     },
     "pycharm": {
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}.dmg",
-      "version": "2025.3.2",
-      "sha256": "2f1ca9d60d0a61aa5eb1527e2e4445b25cc81aba7628f32b5cff67171fc24d82",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.3.2.dmg",
-      "build_number": "253.30387.127"
+      "version": "2026.1",
+      "sha256": "8f3c408f143d23bbf928690534b7231ba65b8602d376ad24b87db604b1fd5c9a",
+      "url": "https://download.jetbrains.com/python/pycharm-2026.1.dmg",
+      "build_number": "261.22158.340"
     },
     "rider": {
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "addd816dbdf130e2ef5e7dc184d7a8087f8bfbf6eba4e32ead2452069a49607d",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1.dmg",
-      "build_number": "253.29346.144"
+      "version": "2026.1",
+      "sha256": "46e83e67f2baa4ccb127d5db56aa995fa6a5fa2c7bdf8cf071b605eccd7d61ac",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.1.dmg",
+      "build_number": "261.22158.335"
     },
     "ruby-mine": {
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "4fce84983a6ace16d8479150b765280250a260b3d24fb37258d114000c6c1115",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1.dmg",
-      "build_number": "253.29346.140"
+      "version": "2026.1",
+      "sha256": "dc50bcd17490ff32cf18bc3fa22b38e62919d98d1adb9fde584aa56ddd53c88f",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.1.dmg",
+      "build_number": "261.22158.284"
     },
     "rust-rover": {
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "3899875452a5182db93b132c00dbc84394ffb637430b97f2390be8abb0412537",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1.dmg",
-      "build_number": "253.29346.139"
+      "version": "2026.1",
+      "sha256": "57056f4d251d1693e101e5b2ce4203e9314d1344b5bd5791f361517d4dafdece",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.1.dmg",
+      "build_number": "261.22158.331"
     },
     "webstorm": {
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.3.1",
-      "sha256": "a6cb906562f95b37e9c1e34c9bd9561dea653a726c95d02bfa957acbe909b88d",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1.dmg",
-      "build_number": "253.29346.143"
+      "version": "2026.1",
+      "sha256": "df2011aa4a03ed804f9d38b1756b83163649551ad374ecc1c784f0541a80d88a",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.1.dmg",
+      "build_number": "261.22158.274"
     },
     "writerside": {
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}.dmg",
@@ -375,38 +375,38 @@
     },
     "clion": {
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "11cae8aeb43d1870d96980f1d927ff545fabed989f3bf4e7327911b441e149f1",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.141"
+      "version": "2026.1",
+      "sha256": "0abc7ade315b25b097d7f5c8660db63b177b1f1156981de25e52687f3bf4def0",
+      "url": "https://download.jetbrains.com/cpp/CLion-2026.1-aarch64.dmg",
+      "build_number": "261.22158.273"
     },
     "datagrip": {
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.3.2",
-      "sha256": "a7224548dc9da3863727b0c11cef9d613fd951d16baa016ca1407c56a9ec6964",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2-aarch64.dmg",
-      "build_number": "253.29346.170"
+      "version": "2026.1.1",
+      "sha256": "5b97e9b09a7d42529a5531286a739fd2d6cb86191adce908e297503ec7546ae5",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2026.1.1-aarch64.dmg",
+      "build_number": "261.22158.354"
     },
     "dataspell": {
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "fe0d8ef15e6e36af0ea4361bd474f204ee5c307ef90af8ec833976a1dae5a5a3",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.157"
+      "version": "2026.1",
+      "sha256": "ff2669136698d3b01e76e6d51bac9aacee2e39b75a219e0a0ad2a5f436915387",
+      "url": "https://download.jetbrains.com/python/dataspell-2026.1-aarch64.dmg",
+      "build_number": "261.22158.332"
     },
     "gateway": {
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.3",
-      "sha256": "b10cabda93c88d27bcc135a44a1fd98fe60fe8305606d6e75a0d5b736f0df274",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.dmg",
-      "build_number": "253.28294.342"
+      "version": "2026.1",
+      "sha256": "e1974169dc8176ea01f93fc1f27d4216fbde77d84ee2498d56bc0afcc3ec2073",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.1-aarch64.dmg",
+      "build_number": "261.22158.290"
     },
     "goland": {
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.3",
-      "sha256": "d4ee20b5c3df6151d366d6cc9b06b915499ff0c1eb1184aab53a01078908ec89",
-      "url": "https://download.jetbrains.com/go/goland-2025.3-aarch64.dmg",
-      "build_number": "253.28294.337"
+      "version": "2026.1",
+      "sha256": "668e3c44cb55530795e78d48998c6d413069e0be198724c3c451702be632ad99",
+      "url": "https://download.jetbrains.com/go/goland-2026.1-aarch64.dmg",
+      "build_number": "261.22158.291"
     },
     "idea-community": {
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
@@ -417,10 +417,10 @@
     },
     "idea": {
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "2137863cc3a5f4acd25ba38a82e004e935d3a94fa566f8e3851d6b8a8ac12777",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.138"
+      "version": "2026.1",
+      "sha256": "90f2aeca3fd0173102b3d2734ad863602bb17146c317fe2d88b0618fd47ea600",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2026.1-aarch64.dmg",
+      "build_number": "261.22158.277"
     },
     "mps": {
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
@@ -431,10 +431,10 @@
     },
     "phpstorm": {
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "0453e0a6ee86c3cbf97b8c48f2826751d8085bf8211b541a04752621c5af16bc",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.151",
+      "version": "2026.1",
+      "sha256": "5774d022f6981f7f8d996203245c9370eed9c1d77e4cf3f44d21665f9a631213",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2026.1-aarch64.dmg",
+      "build_number": "261.22158.283",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -446,38 +446,38 @@
     },
     "pycharm": {
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.dmg",
-      "version": "2025.3.2",
-      "sha256": "9561fa33994e8d4630cf1d80a84bf9dd5ec9fb93c417df8a31929fa9b8af51e6",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.3.2-aarch64.dmg",
-      "build_number": "253.30387.127"
+      "version": "2026.1",
+      "sha256": "1ca4123f1b56cb6aecc0299f052ef49cb539d7b879e1b299d1ac87883bba48eb",
+      "url": "https://download.jetbrains.com/python/pycharm-2026.1-aarch64.dmg",
+      "build_number": "261.22158.340"
     },
     "rider": {
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "d7080323412900f5d37270233e5a4c773011c6853d6031ce1f5e635c77511426",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.144"
+      "version": "2026.1",
+      "sha256": "5ec1438c7d7660d0195ed8683932671189597dc7c90ec1f271a8fc9f4e3511e0",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2026.1-aarch64.dmg",
+      "build_number": "261.22158.335"
     },
     "ruby-mine": {
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "67f1aa674b90ec54ba21f3523ad940218f979befd7429e38ad822bc8146d16a4",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.140"
+      "version": "2026.1",
+      "sha256": "c43f896268ae74c246082241dcf7fcfa634651124547130387e363ef152b7f3f",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2026.1-aarch64.dmg",
+      "build_number": "261.22158.284"
     },
     "rust-rover": {
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "103a12ed1c37b6b38cff5d637e7dc7b8dcc78f5c576ba38b8f862c6ba3647d52",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.139"
+      "version": "2026.1",
+      "sha256": "0de2e4c0aab4d4cdf39abdb26673985c29f4099fb43fd32d582f5b308ccaad51",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2026.1-aarch64.dmg",
+      "build_number": "261.22158.331"
     },
     "webstorm": {
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.3.1",
-      "sha256": "1c21990cee2bbbffdd8f6c90e8071bc03ec7fe5a3662e51931c15222d4b7ccb2",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1-aarch64.dmg",
-      "build_number": "253.29346.143"
+      "version": "2026.1",
+      "sha256": "411a5679588a8c69b2ce12a4362cfd828df00c593f048b91d9decd062589ed8b",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2026.1-aarch64.dmg",
+      "build_number": "261.22158.274"
     },
     "writerside": {
       "url-template": "https://download.jetbrains.com/writerside/writerside-{version}-aarch64.dmg",
diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 03752099a202..b7892b97dfa1 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -17,17 +17,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip"
+        "253.28294.432": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip"
       },
       "name": "ideavim"
     },
@@ -42,7 +42,7 @@
       ],
       "builds": {
         "252.28238.7": "https://plugins.jetbrains.com/files/1347/918482/scala-intellij-bin-2025.2.51.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/1347/943891/scala-intellij-bin-2025.3.28.zip"
+        "261.22158.277": "https://plugins.jetbrains.com/files/1347/991557/scala-intellij-bin-2026.1.16.zip"
       },
       "name": "scala"
     },
@@ -63,17 +63,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip"
       },
       "name": "stringmanipulation"
     },
@@ -94,17 +94,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip"
       },
       "name": "handlebars-mustache"
     },
@@ -125,17 +125,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/6954/907470/Kotlin-253.28294.325-IJ.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/6954/907470/Kotlin-253.28294.325-IJ.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/6954/939222/Kotlin-253.30387.90-IJ.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip"
       },
       "name": "kotlin"
     },
@@ -156,17 +156,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip"
       },
       "name": "ini"
     },
@@ -187,17 +187,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip"
       },
       "name": "acejump"
     },
@@ -218,17 +218,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip"
       },
       "name": "grep-console"
     },
@@ -249,17 +249,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip"
       },
       "name": "file-watchers"
     },
@@ -269,7 +269,7 @@
       ],
       "builds": {
         "252.28238.7": "https://plugins.jetbrains.com/files/7179/922461/MavenHelper-5.0.0-IJ2025.1.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7179/922461/MavenHelper-5.0.0-IJ2025.1.zip"
+        "261.22158.277": "https://plugins.jetbrains.com/files/7179/922461/MavenHelper-5.0.0-IJ2025.1.zip"
       },
       "name": "mavenhelper"
     },
@@ -290,17 +290,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7212/932646/cucumber-java-253.30387.20.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip"
       },
       "name": "cucumber-for-java"
     },
@@ -309,7 +309,7 @@
         "phpstorm"
       ],
       "builds": {
-        "253.29346.151": "https://plugins.jetbrains.com/files/7219/941667/Symfony_Plugin-2026.1.286.zip"
+        "261.22158.283": "https://plugins.jetbrains.com/files/7219/1006423/Symfony_Plugin-2026.1.296.zip"
       },
       "name": "symfony-plugin"
     },
@@ -318,7 +318,7 @@
         "phpstorm"
       ],
       "builds": {
-        "253.29346.151": "https://plugins.jetbrains.com/files/7320/909205/PHP_Annotations-12.0.2.zip"
+        "261.22158.283": "https://plugins.jetbrains.com/files/7320/909205/PHP_Annotations-12.0.2.zip"
       },
       "name": "php-annotations"
     },
@@ -334,16 +334,16 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7322/908768/python-ce-253.28294.334.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7322/939236/python-ce-253.30387.90.zip"
+        "252.28238.29": null,
+        "252.28238.7": null,
+        "261.22158.273": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip"
       },
       "name": "python-community-edition"
     },
@@ -364,17 +364,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip"
+        "253.28294.432": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip"
       },
       "name": "asciidoc"
     },
@@ -393,19 +393,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.28238.7": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.28294.432": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar"
+        "252.28238.29": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "253.28294.432": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.273": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar"
       },
       "name": "wakatime"
     },
@@ -424,19 +424,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/7499/990268/gittoolbox-600.2.5_251-signed.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7499/990268/gittoolbox-600.2.5_251-signed.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip"
       },
       "name": "gittoolbox"
     },
@@ -457,17 +457,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/7724/934041/clouds-docker-impl-253.30387.30.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip"
       },
       "name": "docker"
     },
@@ -488,17 +488,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip"
       },
       "name": "graphql"
     },
@@ -518,16 +518,16 @@
       "builds": {
         "252.28238.29": null,
         "252.28238.7": null,
-        "253.28294.337": null,
         "253.28294.432": null,
-        "253.29346.138": null,
-        "253.29346.140": null,
-        "253.29346.141": null,
-        "253.29346.143": null,
-        "253.29346.144": null,
-        "253.29346.151": null,
-        "253.29346.170": null,
-        "253.30387.127": null
+        "261.22158.273": null,
+        "261.22158.274": null,
+        "261.22158.277": null,
+        "261.22158.283": null,
+        "261.22158.284": null,
+        "261.22158.291": null,
+        "261.22158.335": null,
+        "261.22158.340": null,
+        "261.22158.354": null
       },
       "name": "-deprecated-rust"
     },
@@ -547,16 +547,16 @@
       "builds": {
         "252.28238.29": null,
         "252.28238.7": null,
-        "253.28294.337": null,
         "253.28294.432": null,
-        "253.29346.138": null,
-        "253.29346.140": null,
-        "253.29346.141": null,
-        "253.29346.143": null,
-        "253.29346.144": null,
-        "253.29346.151": null,
-        "253.29346.170": null,
-        "253.30387.127": null
+        "261.22158.273": null,
+        "261.22158.274": null,
+        "261.22158.277": null,
+        "261.22158.283": null,
+        "261.22158.284": null,
+        "261.22158.291": null,
+        "261.22158.335": null,
+        "261.22158.340": null,
+        "261.22158.354": null
       },
       "name": "-deprecated-rust-beta"
     },
@@ -577,17 +577,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip"
       },
       "name": "toml"
     },
@@ -596,8 +596,8 @@
         "idea"
       ],
       "builds": {
-        "252.28238.7": "https://plugins.jetbrains.com/files/8327/917193/Minecraft_Development-2025.2-1.8.11.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/8327/917195/Minecraft_Development-2025.3-1.8.11.zip"
+        "252.28238.7": "https://plugins.jetbrains.com/files/8327/1001241/Minecraft_Development-2025.2-1.8.12.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/8327/1001243/Minecraft_Development-2026.1-1.8.12.zip"
       },
       "name": "minecraft-development"
     },
@@ -618,17 +618,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip",
-        "253.29346.138": null,
-        "253.29346.139": null,
-        "253.29346.140": null,
-        "253.29346.141": null,
-        "253.29346.143": null,
-        "253.29346.144": null,
-        "253.29346.151": null,
-        "253.29346.170": null,
-        "253.30387.127": null
+        "261.22158.273": null,
+        "261.22158.274": null,
+        "261.22158.277": null,
+        "261.22158.283": null,
+        "261.22158.284": null,
+        "261.22158.291": null,
+        "261.22158.331": null,
+        "261.22158.335": null,
+        "261.22158.340": null,
+        "261.22158.354": null
       },
       "name": "ide-features-trainer"
     },
@@ -649,17 +649,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip"
       },
       "name": "nixidea"
     },
@@ -680,17 +680,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip"
       },
       "name": "gherkin"
     },
@@ -711,17 +711,17 @@
       "builds": {
         "252.28238.29": null,
         "252.28238.7": null,
-        "253.28294.337": null,
         "253.28294.432": null,
-        "253.29346.138": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/9525/952937/dotenv-253.30387.193.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip"
       },
       "name": "-env-files"
     },
@@ -730,7 +730,7 @@
         "goland"
       ],
       "builds": {
-        "253.28294.337": "https://plugins.jetbrains.com/files/9568/902520/go-plugin-253.28294.251.zip"
+        "261.22158.291": "https://plugins.jetbrains.com/files/9568/995459/go-plugin-261.22158.277.zip"
       },
       "name": "go"
     },
@@ -751,17 +751,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
         "252.28238.7": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.28294.432": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.30387.127": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar"
+        "253.28294.432": "https://plugins.jetbrains.com/files/9707/993008/ANSI_Highlighter_Premium-25.3.1.jar",
+        "261.22158.273": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.274": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.277": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.283": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.284": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.291": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.331": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.335": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.340": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar",
+        "261.22158.354": "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar"
       },
       "name": "ansi-highlighter-premium"
     },
@@ -780,19 +780,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip"
       },
       "name": "key-promoter-x"
     },
@@ -813,17 +813,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip"
       },
       "name": "randomness"
     },
@@ -844,17 +844,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip"
       },
       "name": "csv-editor"
     },
@@ -873,19 +873,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip"
       },
       "name": "rainbow-brackets"
     },
@@ -906,17 +906,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip"
       },
       "name": "dot-language"
     },
@@ -937,17 +937,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip"
+        "253.28294.432": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip"
       },
       "name": "hocon"
     },
@@ -968,15 +968,15 @@
         "252.28238.29": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip"
       },
       "name": "go-template"
     },
@@ -995,19 +995,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip"
       },
       "name": "extra-icons"
     },
@@ -1026,19 +1026,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/11349/934124/aws-toolkit-jetbrains-standalone-3.102.252.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/11349/934124/aws-toolkit-jetbrains-standalone-3.102.252.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/11349/997671/aws-toolkit-jetbrains-standalone-3.108.252.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/11349/997671/aws-toolkit-jetbrains-standalone-3.108.252.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/11349/997673/aws-toolkit-jetbrains-standalone-3.108.253.zip",
+        "261.22158.273": null,
+        "261.22158.274": null,
+        "261.22158.277": null,
+        "261.22158.283": null,
+        "261.22158.284": null,
+        "261.22158.291": null,
+        "261.22158.331": null,
+        "261.22158.335": null,
+        "261.22158.340": null,
+        "261.22158.354": null
       },
       "name": "aws-toolkit"
     },
@@ -1047,7 +1047,7 @@
         "rider"
       ],
       "builds": {
-        "253.29346.144": "https://plugins.jetbrains.com/files/12024/899101/ReSharperPlugin.CognitiveComplexity-2025.3.0.zip"
+        "261.22158.335": "https://plugins.jetbrains.com/files/12024/1003056/ReSharperPlugin.CognitiveComplexity-2026.1.0.zip"
       },
       "name": "cognitivecomplexity"
     },
@@ -1068,17 +1068,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip"
       },
       "name": "vscode-keymap"
     },
@@ -1099,17 +1099,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip"
       },
       "name": "eclipse-keymap"
     },
@@ -1130,17 +1130,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip"
       },
       "name": "rainbow-csv"
     },
@@ -1161,17 +1161,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip"
       },
       "name": "visual-studio-keymap"
     },
@@ -1192,17 +1192,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip"
       },
       "name": "indent-rainbow"
     },
@@ -1221,19 +1221,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
+        "252.28238.29": null,
+        "252.28238.7": null,
         "253.28294.432": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip"
       },
       "name": "protocol-buffers"
     },
@@ -1254,17 +1254,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "252.28238.7": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "253.28294.432": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.30387.127": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
+        "261.22158.273": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.274": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.277": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.283": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.284": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.291": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.331": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.335": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.340": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "261.22158.354": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
       },
       "name": "darcula-pitch-black"
     },
@@ -1285,17 +1285,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "252.28238.7": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "253.28294.432": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.30387.127": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar"
+        "261.22158.273": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.274": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.277": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.283": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.284": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.291": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.331": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.335": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.340": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "261.22158.354": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar"
       },
       "name": "mario-progress-bar"
     },
@@ -1316,17 +1316,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "252.28238.7": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "253.28294.432": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.30387.127": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar"
+        "261.22158.273": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.274": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.277": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.283": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.284": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.291": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.331": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.335": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.340": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "261.22158.354": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar"
       },
       "name": "which-key"
     },
@@ -1345,19 +1345,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip"
       },
       "name": "extra-toolwindow-colorful-icons"
     },
@@ -1376,19 +1376,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip"
       },
       "name": "github-copilot--your-ai-pair-programmer"
     },
@@ -1409,17 +1409,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
       },
       "name": "netbeans-6-5-keymap"
     },
@@ -1440,17 +1440,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip"
       },
       "name": "catppuccin-theme"
     },
@@ -1471,17 +1471,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip"
       },
       "name": "codeglance-pro"
     },
@@ -1500,19 +1500,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "252.28238.7": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.28294.432": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
-        "253.30387.127": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar"
+        "252.28238.29": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "253.28294.432": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.273": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.274": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.277": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.283": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.284": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.291": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.331": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.335": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.340": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar",
+        "261.22158.354": "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar"
       },
       "name": "gerry-themes"
     },
@@ -1533,17 +1533,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip"
       },
       "name": "better-direnv"
     },
@@ -1564,17 +1564,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip"
       },
       "name": "mermaid"
     },
@@ -1595,17 +1595,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip"
       },
       "name": "ferris"
     },
@@ -1626,17 +1626,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip"
       },
       "name": "code-complexity"
     },
@@ -1657,17 +1657,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip"
       },
       "name": "developer-tools"
     },
@@ -1682,13 +1682,13 @@
         "webstorm"
       ],
       "builds": {
-        "253.28294.337": "https://plugins.jetbrains.com/files/21962/899641/clouds-docker-gateway-253.28294.218.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip"
       },
       "name": "dev-containers"
     },
@@ -1698,8 +1698,8 @@
         "rust-rover"
       ],
       "builds": {
-        "253.29346.139": "https://plugins.jetbrains.com/files/22407/932616/intellij-rust-253.29346.361.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/22407/932616/intellij-rust-253.29346.361.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/22407/998865/intellij-rust-261.22158.311.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/22407/998865/intellij-rust-261.22158.311.zip"
       },
       "name": "rust"
     },
@@ -1718,19 +1718,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip"
       },
       "name": "continue"
     },
@@ -1751,17 +1751,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/22857/907468/vcs-gitlab-253.28294.325.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/22857/907468/vcs-gitlab-253.28294.325.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip"
       },
       "name": "gitlab"
     },
@@ -1782,17 +1782,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip"
       },
       "name": "catppuccin-icons"
     },
@@ -1813,17 +1813,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip"
       },
       "name": "mermaid-chart"
     },
@@ -1844,17 +1844,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "253.28294.432": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip"
+        "261.22158.273": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip"
       },
       "name": "oxocarbon"
     },
@@ -1873,19 +1873,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip"
       },
       "name": "extra-ide-tweaks"
     },
@@ -1904,19 +1904,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
-        "253.30387.127": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.273": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.274": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.277": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.283": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.284": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.291": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.331": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.335": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.340": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip",
+        "261.22158.354": "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip"
       },
       "name": "extra-tools-pack"
     },
@@ -1932,14 +1932,14 @@
         "webstorm"
       ],
       "builds": {
-        "253.28294.337": null,
-        "253.29346.139": null,
-        "253.29346.140": null,
-        "253.29346.141": null,
-        "253.29346.143": null,
-        "253.29346.144": null,
-        "253.29346.151": null,
-        "253.29346.170": null
+        "261.22158.273": null,
+        "261.22158.274": null,
+        "261.22158.283": null,
+        "261.22158.284": null,
+        "261.22158.291": null,
+        "261.22158.331": null,
+        "261.22158.335": null,
+        "261.22158.354": null
       },
       "name": "nix-lsp"
     },
@@ -1959,121 +1959,128 @@
       "builds": {
         "252.28238.29": null,
         "252.28238.7": null,
-        "253.28294.337": null,
-        "253.29346.138": null,
-        "253.29346.139": null,
-        "253.29346.140": null,
-        "253.29346.141": null,
-        "253.29346.143": null,
-        "253.29346.144": null,
-        "253.29346.151": null,
-        "253.29346.170": null,
-        "253.30387.127": null
+        "261.22158.273": null,
+        "261.22158.274": null,
+        "261.22158.277": null,
+        "261.22158.283": null,
+        "261.22158.284": null,
+        "261.22158.291": null,
+        "261.22158.331": null,
+        "261.22158.335": null,
+        "261.22158.340": null,
+        "261.22158.354": null
       },
       "name": "markdtask"
     }
   },
   "files": {
     "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip": "sha256-g6MZdBpGOsJrwBVh/pUw39zS1746ItKA9H78wKDdQf0=",
-    "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip": "sha256-MOW8OwMdeBKr9jsc2lWnuiRRkmbg7rSUsKbZMftKzHU=",
+    "https://plugins.jetbrains.com/files/10080/983875/intellij-rainbow-brackets-2025.3.8.zip": "sha256-bIpyFfw25qtvgpYM9NXRLvR7A0KRxUE4zgPXM0L9KJM=",
     "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip": "sha256-25vtwXuBNiYL9E0pKG4dqJDkwX1FckAErdqRPKXybQA=",
     "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip": "sha256-GO0bXJsHx9O1A6M9NUCv9m4JwKHs5plwSssgx+InNqE=",
-    "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip": "sha256-UepvdlZMZcL16JHnyvAZXS+5Xr/a6xZgSz4vDmJLKA0=",
+    "https://plugins.jetbrains.com/files/10481/979340/intellij-hocon-2026.1.2.zip": "sha256-f4YbklAW3ewE3qLX13iB6legFjzGTz3YU8BDHjSzH+4=",
     "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip": "sha256-XKv4jEKOk2O++VdHycGoLgICsusULbWRlQ0J5p+KgAE=",
     "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip": "sha256-L5Minmw5GvCvf2axo6+jLoQj8i8pOlW+wEz79MvrQ9g=",
-    "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip": "sha256-WTCjgK4L5PXgoaLqBbKe/hJ8tvgJxbPDdPRd5qENoMk=",
-    "https://plugins.jetbrains.com/files/11349/934124/aws-toolkit-jetbrains-standalone-3.102.252.zip": "sha256-lOwW3xCZ4uIm8smEb4ALcHF6saFXLFH7LcLHAziY03Q=",
-    "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip": "sha256-Eumob1qcXErt0nRUMW3JbJjQOLfhjBDU7hmNmninh0A=",
-    "https://plugins.jetbrains.com/files/12024/899101/ReSharperPlugin.CognitiveComplexity-2025.3.0.zip": "sha256-KNhVP1oRU8qj96EK8UxafLtPWcnRdJwQXmsgmQ82Pbc=",
+    "https://plugins.jetbrains.com/files/10581/989111/go-template-261.22158.185.zip": "sha256-FZgsQwSvg3bnUDBL9Jw/TMnhrwsSlh/MbYi8Jlv/imc=",
+    "https://plugins.jetbrains.com/files/11058/1003006/Extra_Icons_subscription_2026.1.5.zip": "sha256-xXqG9L1aUcgM4AD5HfpoFKkwppCbYbs8YLS33XAlZPA=",
+    "https://plugins.jetbrains.com/files/11349/997671/aws-toolkit-jetbrains-standalone-3.108.252.zip": "sha256-5K3IR7H7nFFGHMmWmRGwF//pyVH1897/4xL2b8jBwgs=",
+    "https://plugins.jetbrains.com/files/11349/997673/aws-toolkit-jetbrains-standalone-3.108.253.zip": "sha256-4GIkV7UtaXD8VWTTMRsrfmV3fZG8AKy47uEM7ab2sdA=",
+    "https://plugins.jetbrains.com/files/12024/1003056/ReSharperPlugin.CognitiveComplexity-2026.1.0.zip": "sha256-FmjJMW6t8EMcwN8nEdBfMVsZ2uSlFNkVAFSgPaZGx8M=",
     "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip": "sha256-V3Vk6UYLUSiSmypD+g0DCX1sPw3/wZqvLxFhbkTqY34=",
     "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip": "sha256-rJI9k6Cqj89aWmTrZ6Eozf8Qv2cMdYuC3/yXBdRPwHY=",
+    "https://plugins.jetbrains.com/files/12062/989245/keymap-vscode-261.22158.180.zip": "sha256-O6HjdhTi23YjxFRQYbquVddwZxd7KBtHLPVOaLjDMVE=",
     "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip": "sha256-VotPAC/wcz5QveJMlgzGZktKHRpqW/KalckEMRU66cU=",
     "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip": "sha256-NpIXoB6PZe8L9uJDmA53btQ8AHQMyaDbtR40j5czb5s=",
+    "https://plugins.jetbrains.com/files/12559/990233/keymap-eclipse-261.22158.195.zip": "sha256-vyBVveEddyPGhjEEGc2BlnxCXK+G18jiVCQSDuyw/kI=",
     "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip": "sha256-Q+gqKG/2bHD49Xtn9MNlYJQGtNF/7tIay9F7ndi8uwA=",
     "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip": "sha256-5qDjLRMNwn+1QVN8cKUYlakQ8aBRiTyGuA7se3l9BI0=",
     "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip": "sha256-PFlgX7R2/mN62tQZWPaGORRHwdpGyiRAhw95ybReZCc=",
+    "https://plugins.jetbrains.com/files/13017/990239/keymap-visualStudio-261.22158.195.zip": "sha256-SFyfuxM+T2XwQ53g52xQdkYsaCel8wWFT/YnK6cUu5o=",
     "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip": "sha256-eKwDE+PMtYhrGbDDZPS5cimssH+1xV4GF6RXXg/3urU=",
     "https://plugins.jetbrains.com/files/1347/918482/scala-intellij-bin-2025.2.51.zip": "sha256-VDP5+x7UcdD6Jw8rablIEpD8RWGB7LfKeDXtgTauSPA=",
-    "https://plugins.jetbrains.com/files/1347/943891/scala-intellij-bin-2025.3.28.zip": "sha256-2s2xmbSaL1OzObeXMipdc3HEaJRgoQk6leLUrs6mUOc=",
-    "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip": "sha256-WK9ukN6g2tCmeljFXwv3F+xFI/VZKlIeFs8DXqPcIKA=",
+    "https://plugins.jetbrains.com/files/1347/991557/scala-intellij-bin-2026.1.16.zip": "sha256-wCcYf7jqQLoaRe/VUKnUYQI9FaBu3720RoRwpikAKu0=",
     "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip": "sha256-XFngadW3SnrxxO4BYogZZfsMjjEu4MBLSmF5Wm9ETrk=",
+    "https://plugins.jetbrains.com/files/14004/989165/protoeditor-261.22158.185.zip": "sha256-bSjR6VRpNMatomLBDJHZyUZdU4yCwLZntyvHIl4w3zY=",
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
     "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar": "sha256-mB09zvUg1hLXl9lgW1NEU+DyVel1utZv6s+mFykckYY=",
     "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar": "sha256-Qujmu2j8nrgkbsRc+ei/musrNAI1UPC3vhwIjv53zxY=",
     "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip": "sha256-upipz12aBnfW5I+IpO7FFmrSyQNTqNWxYn4Bghu4LV4=",
-    "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip": "sha256-8aSvrmyLOnHt2s/9KIeiVSRhOhVIXkZ8/1aBbvmKcWQ=",
-    "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip": "sha256-EndOcECQl1W3G7JnTCD0UcKt5OxbFsSCbzZ1+dLoJow=",
-    "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip": "sha256-ZVFOggoRj1Qy0yF6DKg+2FvqIueJa84YvFPoGxBgg4c=",
+    "https://plugins.jetbrains.com/files/164/964697/IdeaVIM-2.30.0.zip": "sha256-grGwGo04YuK5oe6/ogzOU/doauKFRbtLSEtgPhXC1CI=",
+    "https://plugins.jetbrains.com/files/16604/1003005/Extra_ToolWindow_Colorful_Icons_subscription_2026.1.5.zip": "sha256-Q3+6iKIxErynZuk/jFmIJyLb7oLyXaB8ey63PLHANCI=",
+    "https://plugins.jetbrains.com/files/17718/1001590/github-copilot-intellij-1.7.1-243.zip": "sha256-1SELSy87HzbuRGXjNmkakoeaFKK4/JeY959PDfDrBtE=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
     "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip": "sha256-is29oJbJo8q0cZUQ4L8Q6pUNcIaYDogglOeOqRCQyDg=",
     "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip": "sha256-ht7dEijHexQYEGNuoVjEAMZCDGXt8xlN5zjKnttdJyA=",
-    "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar": "sha256-3bXs8JkMVevtzDCUysxOKw5Io3IblKpU0BAZs3N/bCw=",
+    "https://plugins.jetbrains.com/files/18824/952147/CodeGlancePro-2.0.3-signed.zip": "sha256-SUDXP6aOseLfNqweupInlk0XDflHuWL1bOgPCJVVzTQ=",
+    "https://plugins.jetbrains.com/files/18922/990608/GerryThemes.jar": "sha256-I2tuln6k/qF30zPJbxsj1ZXl+nT2TDRF69aZKI597MU=",
     "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip": "sha256-hoFfIid7lClHDiT+ZH3H+tFSvWYb1tSRZH1iif+kWrM=",
     "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip": "sha256-QTh77pyi4lh7V0DGPFx9kERjFCop219d76wTDwD0SYY=",
+    "https://plugins.jetbrains.com/files/20146/966106/Mermaid-0.0.27_IJ.253.zip": "sha256-k3HxMOramcuvhOeCYD8b/aNpF3a9bNpiF5/LDYNfRWk=",
     "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip": "sha256-N66Bh0AwHmg5N9PNguRAGtpJ/dLMWMp3rxjTgz9poFo=",
     "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip": "sha256-hevU8OwVr5HjMLpROZm3NiZI+PW2f7eNTxD+1aZsC8Q=",
     "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip": "sha256-8agNBVenqaV9DlvRmFP7ul3IZfj9Dij8v/h8QMUb72E=",
     "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip": "sha256-4EFX08ZCfre9DQ/lSw7gp4jtSZMZsmL6w/Bwxn860kU=",
     "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip": "sha256-lOPUSxlbgagD0SuXTw+fEdwTxxfUHP1Kl6L+u/oa4fs=",
-    "https://plugins.jetbrains.com/files/21962/899641/clouds-docker-gateway-253.28294.218.zip": "sha256-qrcvzWEQ9GgnePriIFwdcEDJcCQhz2bjJz1OjomGfkc=",
-    "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip": "sha256-+eNO/llnAOUng1SmMOOi2gd6BvX277tmYwl9rsivOQo=",
-    "https://plugins.jetbrains.com/files/22407/932616/intellij-rust-253.29346.361.zip": "sha256-YxW8Rpy/wLRz6oPG/d4GI0xgPYYlo2R+EG+PBWVa+5A=",
-    "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip": "sha256-rv0DiHRZxxnzCR4krJs04yPW/SRVNFPQX3XSwdQ9E/g=",
+    "https://plugins.jetbrains.com/files/21962/990237/clouds-docker-gateway-261.22158.195.zip": "sha256-g0fuPjEmad08KWbMIHtWO5bxP8dzSbxbeXkWXjrhyxw=",
+    "https://plugins.jetbrains.com/files/22407/998865/intellij-rust-261.22158.311.zip": "sha256-KYgosl6pIxDCSxY/0bUqr/+EEunnndvPuOOCKIzuNb4=",
+    "https://plugins.jetbrains.com/files/22707/999438/continue-intellij-extension-1.0.67.zip": "sha256-csEq8DFiwV787mOmnwzLKUr8uWYhfTltwJqkY6owCOU=",
     "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip": "sha256-OFwBVKhRgxBlNpvDJU/L5rGzuDClFKEkrhpH7g6mY+4=",
     "https://plugins.jetbrains.com/files/22857/907468/vcs-gitlab-253.28294.325.zip": "sha256-E1WbqzQGk3hnasxS+m85r7eHI+QUzRoAZb1OWhMrRbI=",
-    "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip": "sha256-sE+KZViUfMH2s32RrOD2jvFvTxK/pZlx0gMSIT6I2dk=",
+    "https://plugins.jetbrains.com/files/22857/989405/vcs-gitlab-261.22158.182.zip": "sha256-YLmnvSIx6wlNVlhC+qwlSwlwjxaWRN7x0ZvKlxQzuyE=",
     "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip": "sha256-x/4vJKI+Y8LKWhYC7lx73zIAWwppT5Qma+GU/Pb9iYg=",
     "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip": "sha256-ssaSY1I6FopLBgVKHUyjBrqzxHLSuI/swtDfQWJ7gxU=",
     "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip": "sha256-9Wg9In1YeoeIg//jJy1GXEeziFPusKPLMZlIHbFioL0=",
-    "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip": "sha256-qbZmQAXsdmzy+ip+CReQDFGUf0RczfssF7sHeZwEEik=",
-    "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip": "sha256-Ak+6D/P4Q7QaCozcouOGwR/d4vZXZM2HmJP+yKzUDNU=",
+    "https://plugins.jetbrains.com/files/23927/1003009/Extra_IDE_Tweaks_subscription_2026.1.6.zip": "sha256-eLCcIt7HMUkThf/VBgemIfARonA/2rG8z+/+/aAE80Y=",
+    "https://plugins.jetbrains.com/files/24559/1003007/Extra_Tools_Pack_subscription_2026.1.6.zip": "sha256-4d3gtkPUT7UjSRXnySOoKkWTDTbVFn622UreH24wLXg=",
     "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip": "sha256-iWKLgk+eWhUmv/lH9+B2HI97d++EYvLwGgtRsJf4aSE=",
     "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip": "sha256-cBlLj/EjQlntN/tlY+yw+Yp0rxNrQSm8D9+N/gE6+II=",
+    "https://plugins.jetbrains.com/files/6884/989242/handlebars-261.22158.180.zip": "sha256-Afw0Ca9tohGilgrSjbTNMoc5pqqCJVp/5Vgjn5ct62g=",
     "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip": "sha256-ou7v0fFwJiRMCNyQkxcRC3M7bDR0EsXQVXB7vwebtIM=",
     "https://plugins.jetbrains.com/files/6954/907470/Kotlin-253.28294.325-IJ.zip": "sha256-WY8wyDU1Vl9hJbD3+ZNIohh6/iHAI2T2Hxuo/zsWACA=",
-    "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip": "sha256-Lq58RIC1Qrt+6OOTDcXRPVjdpNSR2+kuqHLVBgVRG1M=",
-    "https://plugins.jetbrains.com/files/6954/939222/Kotlin-253.30387.90-IJ.zip": "sha256-sPNGOc6m2uA2uY7jSNxoaqqOFEnrSKTJ4r8MHlK1zXM=",
+    "https://plugins.jetbrains.com/files/6954/995472/Kotlin-261.22158.277-IJ.zip": "sha256-GubuVaByqO04VDcUn8m8XMatcSUhYxJF/MtVH9dgTI4=",
     "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip": "sha256-29ARoz8vHdMjjbv+yxvbzY2/LLbJ6GWwwMjaNT2P2cI=",
     "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip": "sha256-x8lC/XCddoW3W3etNACfAakEopCkku1Nj5u0G92XQ2Q=",
+    "https://plugins.jetbrains.com/files/6981/989135/ini-261.22158.185.zip": "sha256-D9ihXaAE3amxKud7FfqfjaA2mIVcUm07aYHB+JuazCY=",
     "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip": "sha256-BW47ZEUINVnhV0RZ1np7Dkf3lfyrtKoZ9ej/SVct2Xs=",
     "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip": "sha256-KcRoHqvCcC6qRz58DHkQ6AFqnpyqPhETekuMWBQYYw8=",
     "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip": "sha256-ac4h2uwF6h2L5Cax40t36wTBNFzQn38EVGEL2gts8jQ=",
     "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip": "sha256-YeY1oe/PKDIHoAnvwDC6rQbzpUk723TyPX11yWnXe90=",
+    "https://plugins.jetbrains.com/files/7177/989240/fileWatcher-261.22158.180.zip": "sha256-a/9eG7q6rXdJrMfZMzEpae+FmC/AzAi6qKbndyOt+3w=",
     "https://plugins.jetbrains.com/files/7179/922461/MavenHelper-5.0.0-IJ2025.1.zip": "sha256-YNk/opJGeKqxk4/f9MPFzrCrXnOXASi5zUEROi68LZk=",
     "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip": "sha256-yudu3+5U30RpvSW3k/1hlosM+p9tpat/DTMz7ZP78/c=",
     "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip": "sha256-2OA+5HIBQaWDrINu+GpEzZIUQmGO/ShMxQkdjLNWlBI=",
-    "https://plugins.jetbrains.com/files/7212/932646/cucumber-java-253.30387.20.zip": "sha256-KeyBSwDj41M9ed9TOx5OO++NwSXjRYv+sP0ox0HWv8E=",
-    "https://plugins.jetbrains.com/files/7219/941667/Symfony_Plugin-2026.1.286.zip": "sha256-pO4GGc3MYRsyGscbLs9Z3eh9DLLlgTpA6dCTP8T247w=",
+    "https://plugins.jetbrains.com/files/7212/989317/cucumber-java-261.22158.182.zip": "sha256-pl5LO2wxWve/L9gu+p2igFDObKAZ0Be1rF3WccR0x2E=",
+    "https://plugins.jetbrains.com/files/7219/1006423/Symfony_Plugin-2026.1.296.zip": "sha256-RWr/O7+BWz531e9QlxKkev08PHTIvcByU9EVNHvbEJY=",
     "https://plugins.jetbrains.com/files/7320/909205/PHP_Annotations-12.0.2.zip": "sha256-ntG2JdHcGLijDdYCKUsfQgEvvq7ft0qrB3+3C73Lw8U=",
-    "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip": "sha256-yiKr/0dJWFn4nZoaKEUUsGzFif63DX3j8mpAvujDbGQ=",
-    "https://plugins.jetbrains.com/files/7322/908768/python-ce-253.28294.334.zip": "sha256-cJhsssxkD4KEZD+HofJ9Um2PPCRFym19/JfRGa1rTCI=",
-    "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip": "sha256-M0oLD1HFT5ep7jVIxZOSG5IEvAbq76vyXD0vJs+t3cA=",
-    "https://plugins.jetbrains.com/files/7322/939236/python-ce-253.30387.90.zip": "sha256-WITOSCKOt5ZALqXkK4cjwmylYNVe9Wx4i281GdYmM1I=",
+    "https://plugins.jetbrains.com/files/7322/995478/python-ce-261.22158.277.zip": "sha256-MOo+lbzvu9hbAu/294VwL5BM1Np2V0ItIamw7AwUQEk=",
+    "https://plugins.jetbrains.com/files/7391/1007654/asciidoctor-intellij-plugin-0.45.4.zip": "sha256-6u3TuwUlTl4a711PBozIiIs9hgyd3SI2obULRxAAQ5U=",
     "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip": "sha256-k2nL2OupoiqQHkLAauo/bLJ2hQ5HVAXrGEQMkVel0eE=",
-    "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip": "sha256-CKdJiXc5EN5lyJIeuj1TQE6kgqKGER9QW8PTf9QZh6Q=",
-    "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar": "sha256-DobKZKokueqq0z75d2Fo3BD8mWX9+LpGdT9C7Eu2fHc=",
-    "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip": "sha256-GJfaRzhKVqXK1boiqUi6TDfPIJ8YymG/vqbY3jau5sI=",
-    "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip": "sha256-myGeT+v5U7iLBw9PjH4hQ4omge9e7OTJNPjZm/SRePc=",
+    "https://plugins.jetbrains.com/files/7425/994291/WakaTime.jar": "sha256-8XIPP9odvAsinJS62us62slUZvWO0QvldXAjkvy4cBc=",
+    "https://plugins.jetbrains.com/files/7499/1001197/gittoolbox-600.2.6_253-signed.zip": "sha256-58ApElemFSeZyWsTQMZD8i86BmEio8Zo4igsP8Y483I=",
+    "https://plugins.jetbrains.com/files/7499/990268/gittoolbox-600.2.5_251-signed.zip": "sha256-22Ba8AB0fvwOeqclRRNKx9eoAMz6lRFM8eTuMsAzmAQ=",
     "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip": "sha256-fhilgn6yBEgcUzTnXarAMTZ8n4WIKbtNZKVl/UP6rd4=",
     "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip": "sha256-if3/c8ouuohfFsl2h1pMaF8K2M32XqXsvfmMaiLw5gM=",
-    "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip": "sha256-bUIneHULrwHnb4dqiEAuBchZhXrHfygTMkd8JXrlWwA=",
-    "https://plugins.jetbrains.com/files/7724/934041/clouds-docker-impl-253.30387.30.zip": "sha256-PVxwByxWk5o4E4pXFrf59UhJFW8vKjSWBpQMYJCzJsA=",
+    "https://plugins.jetbrains.com/files/7724/997595/clouds-docker-impl-261.22158.299.zip": "sha256-em5vbogCCLwqZZSfIGXgHyyKFAjyK2jAcE150UtxeUs=",
     "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip": "sha256-wN3+7++f6i0MvEmOTiWZgAW1QzM5HiD7jSAMS8jWC5s=",
     "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip": "sha256-DJmS4fPsP2bMtfcl8caAHW5btU8r+loLuVzkLXXyACs=",
+    "https://plugins.jetbrains.com/files/8097/989193/graphql-261.22158.185.zip": "sha256-OfUDJOL9SR+b7e/+cVImgqXeH14WLboVtKOfAgJoSko=",
     "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip": "sha256-/27gkG8jrj1lIaOkNMopb8G/RB1ecvgU4WJJ1iZbXjU=",
     "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip": "sha256-Nu2XUmRjrv3OZ//SS2sCclDJvCkiszZxKdvi5oRkcsc=",
-    "https://plugins.jetbrains.com/files/8327/917193/Minecraft_Development-2025.2-1.8.11.zip": "sha256-HExHiDHxPFDZZgA67F0u3YOqrVRXhoEwzaUi7JNrpt8=",
-    "https://plugins.jetbrains.com/files/8327/917195/Minecraft_Development-2025.3-1.8.11.zip": "sha256-e831b/IcNH/FTbJyi6tbpXbSQE8SztJBbszNiMVqd/0=",
+    "https://plugins.jetbrains.com/files/8195/989161/toml-261.22158.185.zip": "sha256-14GlsN73r2RRf/Uq6BPJsRpr3X7KderEy5iDuFMWL64=",
+    "https://plugins.jetbrains.com/files/8327/1001241/Minecraft_Development-2025.2-1.8.12.zip": "sha256-YGZQe/MX4RO4RoRjYN5opuqMvTL6FLlwEntrR6hRS18=",
+    "https://plugins.jetbrains.com/files/8327/1001243/Minecraft_Development-2026.1-1.8.12.zip": "sha256-MoBUxvh9AG9ZJvHCoqi+ZrqdeF92T+am8tic2vnxmic=",
     "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip": "sha256-3BbZcICo42Qti0t1bBsJOgA6PnXo81iG/u5rINMp3WQ=",
     "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip": "sha256-qi4Jszm01TJ/XsksIc9+PGtEwwylXEvsN/rRf5SJLO0=",
     "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip": "sha256-JShheBoOBiWM9HubMUJvBn4H3DnWykvqPyrmetaCZiM=",
     "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip": "sha256-y66kYTYD+R9Sert2JHWGwFFIgc5UJTssZrjgvzOjljk=",
     "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip": "sha256-oaiOnF8IO/RrFG3d08kg3lsXp9V1M8c6eAir+XIcIS4=",
-    "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip": "sha256-PGIeXCZChYRvj6YXY75J4N9HlRm2JYYuCNrz5yjHJ64=",
-    "https://plugins.jetbrains.com/files/9525/952937/dotenv-253.30387.193.zip": "sha256-47XUN1BH1Oe4Kks37jzs8Rwxd3RuIehRzeFBGajB9e0=",
-    "https://plugins.jetbrains.com/files/9568/902520/go-plugin-253.28294.251.zip": "sha256-d0MAjfOm+B9u/LRldc55QXnIpWrqqjlJaWhNP8rwmSY=",
+    "https://plugins.jetbrains.com/files/9164/989476/gherkin-261.22158.182.zip": "sha256-IDxlD6WjYmXyZZ+LV4Ypw1miVRpft14eof1F4JJ4ByQ=",
+    "https://plugins.jetbrains.com/files/9525/1006403/dotenv-261.22158.354.zip": "sha256-dpy7G4zo+ZVDAcNLR3BU2t5be9sTC7op8fszyh8XmNs=",
+    "https://plugins.jetbrains.com/files/9568/995459/go-plugin-261.22158.277.zip": "sha256-LgSfa6YvvuMGG/zC37ZzHQOoDQZMaFDebGGOzav3eUY=",
     "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar": "sha256-X9aLM7fhdnsDV0A5v5sEHlKQxaCb6YnjvVDe64Lz60o=",
-    "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip": "sha256-Mzmmq0RzMKZeKfBSo7FHvzeEtPGIrwqEDLAONQEsR1M=",
+    "https://plugins.jetbrains.com/files/9707/992704/ANSI_Highlighter_Premium-26.1.1.jar": "sha256-Dcv1L1U0O3V/oW9mc56FR5N1dNZCZTXfjOOfRKRWir4=",
+    "https://plugins.jetbrains.com/files/9707/993008/ANSI_Highlighter_Premium-25.3.1.jar": "sha256-zEQxvIjTVC1u6083piiY4wzANZRhYKHYVDQGcy8rUoQ=",
+    "https://plugins.jetbrains.com/files/9792/1005331/Key_Promoter_X-2026.1.0.zip": "sha256-cQIb5om1vKfJFecPiSY0ISfqL7b7a1DfZC9KxLT7KUg=",
     "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip": "sha256-qs+eQbjszqPuwHcsplyMz5JT46RqEAE4sw9qNuupxFU="
   }
 }
