From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.2.1 -> 2025.2.2
Date: Sat, 20 Sep 2025 12:06:52 +0000
Message-ID: <444615.patch.3c32eda9209c@nixpkgs.nixlore.dev>
In-Reply-To: <444615@nixpkgs.nixlore.dev>
References: <444615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444615/commits/3c32eda9209c12db897e73616c1662dd57e2b723
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.2.1 -> 2025.2.2
jetbrains.gateway: 2025.2.1 -> 2025.2.2
jetbrains.goland: 2025.2.1.2 -> 2025.2.2
jetbrains.idea-community: 2025.2.1 -> 2025.2.2
jetbrains.idea-ultimate: 2025.2.1 -> 2025.2.2
jetbrains.phpstorm: 2025.2.1 -> 2025.2.2
jetbrains.rider: 2025.2.1 -> 2025.2.2
jetbrains.ruby-mine: 2025.2.1 -> 2025.2.2
jetbrains.rust-rover: 2025.2.1 -> 2025.2.2
jetbrains.webstorm: 2025.2.1 -> 2025.2.2
---
 .../editors/jetbrains/bin/versions.json       | 320 +++++++++---------
 1 file changed, 160 insertions(+), 160 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index f149c9f7ef14..c0c83c50f863 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,10 +11,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "f50e1a1e5172f652efdb7d72dc8c2a6222564671983b0c8b03caa68c56630648",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1.tar.gz",
-      "build_number": "252.25557.127"
+      "version": "2025.2.2",
+      "sha256": "47b84f1c853a63586743b28834dfd6b949672f3b0a7a67435907a7ef51730606",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2.tar.gz",
+      "build_number": "252.26199.153"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -35,34 +35,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "bf96140b50e890215104f0806f5f160161a2889ebf7362a3b936ca0eb304bf67",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1.tar.gz",
-      "build_number": "252.25557.133"
+      "version": "2025.2.2",
+      "sha256": "d1e8c8c61da42adcc9300a2a005830db386698912071eace9813a5c170a9fff8",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2.tar.gz",
+      "build_number": "252.26199.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2.1.2",
-      "sha256": "66cb93202b9c4bc34688838a8c39e0d0ed876d01ca651d9f2b0d455139b27169",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2.tar.gz",
-      "build_number": "252.25557.189"
+      "version": "2025.2.2",
+      "sha256": "e5816136312a419b67cdfab203bd30e305cb2f8952eea76445e908c01f3113c0",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.2.tar.gz",
+      "build_number": "252.26199.158"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "fc76fe8b6693b18d5d7385bb005f415287dbd5897b313287b9ef56dd0df9d5bd",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1.tar.gz",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "3f1adc095bf78f0949e3f62f6cf02be0c5c9e6528271f16caa3baa041e637664",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2.tar.gz",
+      "build_number": "252.26199.169"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "ac36d03153894f393fb65c05f57be4722c2a2374d03b7374b37baf856705d5fd",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1.tar.gz",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "7150ece389a4bc8649f68b103018edeeb09205559671549410ded11de523da62",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2.tar.gz",
+      "build_number": "252.26199.169"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,10 +75,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "0cc9235210dc09fb54602f176de881c4f2b6852d7a5f2ae9f7750d83a3ffa8f6",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1.tar.gz",
-      "build_number": "252.25557.128",
+      "version": "2025.2.2",
+      "sha256": "1010c4cfed0d74a0088c80e966c0ea75ed1238dc5b8ae25111e8be3e06bde741",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2.tar.gz",
+      "build_number": "252.26199.163",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -100,34 +100,34 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "bdccdc837ab6683082bef1ab76b7699ee3ed44ec6fe037db5be7161837ca0701",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1.tar.gz",
-      "build_number": "252.25557.182"
+      "version": "2025.2.2",
+      "sha256": "1ebffac91d70f8ce64567955de35738bb52d5e81b45d8c67dd494ff3fa0301df",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.tar.gz",
+      "build_number": "252.26199.154"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "fbed517b4c60623c04b045dd6cfff08105783a56dd1b831b164a72aa2ead6a38",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1.tar.gz",
-      "build_number": "252.25557.135"
+      "version": "2025.2.2",
+      "sha256": "f103c2c5ab074aace1ce4678d32fa80d8521a25bb6497130d1185662244cf46d",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2.tar.gz",
+      "build_number": "252.26199.157"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "19fde47a5c3c8e1b21b402c3351018eed64e2cff575f32a86c884168b522074a",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1.tar.gz",
-      "build_number": "252.25557.134"
+      "version": "2025.2.2",
+      "sha256": "cc2cfd0af3967a5ce65af5064ccac03bfb2ee2a1ed7e18e8a2c1a009a6d3721c",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2.tar.gz",
+      "build_number": "252.26199.159"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "8d03ae22e4bac309edbf58310b4fc758fedaee5dc065467eeda005fac5217d2b",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1.tar.gz",
-      "build_number": "252.25557.126"
+      "version": "2025.2.2",
+      "sha256": "8bb3bed5c670514ced8614b29848c5d3b7ff4f4e86056cf5cdc5930951c87ff6",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2.tar.gz",
+      "build_number": "252.26199.162"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,10 +150,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "7fff28163607d3a6da7eceb788829cb81ac03e90f694d7b2c0a47b2821b47f4a",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.127"
+      "version": "2025.2.2",
+      "sha256": "b8749bbec247544767023a25b9e955a9cd462c573e1d08a24ef68c864d5d6859",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.153"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -174,34 +174,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "8c4a8c0d15f5afbb17f0ea54e4455f4d69407536459d0d4986fce966e8ae9290",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.133"
+      "version": "2025.2.2",
+      "sha256": "331407afc012f97b5a80fcfced59e256222549038bfe028c7d00b0b4793ebc4a",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.2.1.2",
-      "sha256": "c8059924c4e92756905114c6e6806c59d070b332c87bc966237474363f212876",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2-aarch64.tar.gz",
-      "build_number": "252.25557.189"
+      "version": "2025.2.2",
+      "sha256": "5873b53e586c1f376ec6e159c962be3400f0be964f8f0d542b55b4a99ff6c870",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.158"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "ca454bcfe40196adacf12c726d8d44876d8a03c88884f7a08715e5562a45d1a2",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "3ea855820772e36be4b37dd9e503e4fee9b1877dcb614b5baa36819370fa0208",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.169"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "bf292cf0a2822c4b697e4d1e6a7c049c6b91f8cab3d457259d52fd65bbdcdea9",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "d40c5fa210a28a23b9e1d736057a711b41c785e32841f5a27969074feee5df4d",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.169"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,10 +214,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "68f4d7f3ca81e25023a08a34d1163fdcf0ef8f803cbdd9bc81efdcadd2ccf7ae",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.128",
+      "version": "2025.2.2",
+      "sha256": "edc147816c4fed704206d3ca03e7fcdefde23208599d7732eb0a22af2af6f2ff",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.163",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -239,34 +239,34 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "14c5cc877b213d7da53eea0585c1ebd13c5f43316a39ed9e6a1a745246fe42cb",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.182"
+      "version": "2025.2.2",
+      "sha256": "36523ab3b94d1ee1b92794476870727faa1ca29fbd365b7c3239f199399f6dbe",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.154"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "2dc93b1eb3d40eea193eb313632f13440fa34add912a1ab0ad201349811bbcb8",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.135"
+      "version": "2025.2.2",
+      "sha256": "f75616b41eff86d75f51dadb49f1033ff9af021f1d9ca354fc8f99eca251c4ac",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.157"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "60d22c93e3924f3defa51ace317fc6f715a6a5ef4e8ec18f1f361e6aa1d2a9d5",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.134"
+      "version": "2025.2.2",
+      "sha256": "d76cb3f3d7affbd9cab937e813f44bafdd2675160b909f27baa7fac042de0765",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.159"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "ce335848f4771392c971d054b4a378a98ee6f77347c1e64d0631981715a034e3",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.126"
+      "version": "2025.2.2",
+      "sha256": "aa8eaa8bb200a6fce42582cb37235f3abf77ca7bcad2c9b98c318686c45772e1",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.162"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,10 +289,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "1cc896ae584c51009674f12d9c43d481b108b8e59243e60b094e7a967bb64652",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1.dmg",
-      "build_number": "252.25557.127"
+      "version": "2025.2.2",
+      "sha256": "f9c42a3417db66bc88fc039829840662a650fdf79fc02619c5d6fd8a633f6606",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2.dmg",
+      "build_number": "252.26199.153"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -313,34 +313,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "4f48557a9a1ded6a88bc6bf17d65879f54b2314142c65e65d844df92d770de03",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1.dmg",
-      "build_number": "252.25557.133"
+      "version": "2025.2.2",
+      "sha256": "1be3476dc9065e9b95f399cb24ff2e5793e09a390bf541695bc932a9f46a2321",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2.dmg",
+      "build_number": "252.26199.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.2.1.2",
-      "sha256": "e3c8195cbf54ac77d6f715b1d6ed3c91f3b5288c0bdd67b254ebb938019e4271",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2.dmg",
-      "build_number": "252.25557.189"
+      "version": "2025.2.2",
+      "sha256": "d23f16afaa67f120ce987b59280805f01025e5b971d85544f33f0960035f3a1c",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.2.dmg",
+      "build_number": "252.26199.158"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "48d3f6523cc6fe94ad8020357b6de5e977fb2a49c8041773ffae7f946d418224",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1.dmg",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "112bfa1e1c065ec641f1a242e95b63d4fed1b7dfa1d7b57b6591d8230531adae",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2.dmg",
+      "build_number": "252.26199.169"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "a768de8ff17cfb940d402ed907777e50c669e770ccd7515613086cd6d35f81d4",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1.dmg",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "7e7b672525e29554e503eecc656de025a96b680d1ee223dfbfd762a1ca6430dd",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2.dmg",
+      "build_number": "252.26199.169"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,10 +353,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "8ea7143923c6f18c130e8d85530c423fa4eea5a81543094af9ad4c8155a26215",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1.dmg",
-      "build_number": "252.25557.128",
+      "version": "2025.2.2",
+      "sha256": "60413cba4c4492a51af0dd3a439a615a08ec5fbc31c28ee7bb1af8638708eb05",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2.dmg",
+      "build_number": "252.26199.163",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -378,34 +378,34 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "37feeae3929be95bd6f405c6d5760af7d2e43bff55e03a4256c1232b61714809",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1.dmg",
-      "build_number": "252.25557.182"
+      "version": "2025.2.2",
+      "sha256": "ccc7b35691ceb87e3b3103909617e1616c36dcc69cb73c1f7668591c6256ba35",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.dmg",
+      "build_number": "252.26199.154"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "389d7e790bc745126e838191d14984acaf7f3beae4ef7d669c0fed1219b8a8e6",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1.dmg",
-      "build_number": "252.25557.135"
+      "version": "2025.2.2",
+      "sha256": "9ced0e4a5ebb0e47821d25a7b8d9a2c4a9a8ad821ffefa9b429821379da8486e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2.dmg",
+      "build_number": "252.26199.157"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "9143fa9bfcab98ed2a5215c006bb6bf5521ee5c9a9f08f6f321d0a873cfb39cc",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1.dmg",
-      "build_number": "252.25557.134"
+      "version": "2025.2.2",
+      "sha256": "bcb442e4d22a71cd312cae2821187da82f9c58cdd03e5343a070b12af6a11f85",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2.dmg",
+      "build_number": "252.26199.159"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "38ba2b01c688d838f5cb533eb9d575223135eb753d7f38865aaf4d27b56b5bf5",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1.dmg",
-      "build_number": "252.25557.126"
+      "version": "2025.2.2",
+      "sha256": "74af775f515e7cc847ee572cf7720498e6afec3387af285a6685337272c61611",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2.dmg",
+      "build_number": "252.26199.162"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,10 +428,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "d8256fee77311192ffcb45d9efa5fa57fb2ea83a22925f49bc5880106f7b9ee4",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.127"
+      "version": "2025.2.2",
+      "sha256": "4dceb6ba2ae1d2fcaaa7f76090bbb18664da30d371d2e950afdffb0f9589ce7e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.153"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -452,34 +452,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "94bb0fb41eaaea744173fe321b7e17cac898088eb7738c68b8d271ca437dee80",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.133"
+      "version": "2025.2.2",
+      "sha256": "1d9be57de8075eeefcc81ef249b15a60762f82909ca4002846dce13acedba56d",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.160"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.2.1.2",
-      "sha256": "2c174e4fbd1485f3e402b9e0b693d196b8e38bc7b7bba2c33896391181c92940",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2-aarch64.dmg",
-      "build_number": "252.25557.189"
+      "version": "2025.2.2",
+      "sha256": "38dd5a302eba4ee5f92c5c5aa810b449b72301c89d209139e75c0efb6bdff919",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.158"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "dcafd8e623819b0696044d23874423f905224462844155a3c282fd4f62a7d578",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "cc83bbb9531522085d2892499ddb5cb87909291d58ee3e34c06b131aeb2413fe",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.169"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "96523081d1d686425b166698870a4467600724faac060a938a05838b0b9f8a9c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.131"
+      "version": "2025.2.2",
+      "sha256": "c93ef0205c18f8b9fd127df2d5f3486e3ad190a0408c374e1795aeaa7899dc8a",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.169"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,10 +492,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "9da242618b2f540d8fc34937743e2ebcd71af6341420474b0bf9285464a81a68",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.128",
+      "version": "2025.2.2",
+      "sha256": "08c30cee02829ebca2956a5dc84221322cbd0ce02f33fb023d3d340cdcc2dac3",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.163",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -517,34 +517,34 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "80f3f99311e8f225a6475b81dab014b13dd1782a59c6dc8abe5e5d3e614489b3",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.182"
+      "version": "2025.2.2",
+      "sha256": "f6d1a148123519c33d2ec8822e7d83856af68cbb518ac822c638bbd4b1127ad2",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.154"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "27c6648ec738e29bdd22fab0ed46a321ed6c8354348cb39ac3ae863c4ffe4c78",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.135"
+      "version": "2025.2.2",
+      "sha256": "4fa2260b6ca45a3e21bd3aa64517cb5216113a4177ec2b7808f9883cf4a071b5",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.157"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "469b4b7c42aa808a5f9d94315f4cc412ad74ef76ff51654d441ef16c5063dc27",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.134"
+      "version": "2025.2.2",
+      "sha256": "a673c45f2183d28ac6ac37df9a8cd7084af432793f505589164096a425fa7801",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.159"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "dd3220a9458cd1574a96a75922e5439689f494516af9f5e76c5b74ffb37ec488",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.126"
+      "version": "2025.2.2",
+      "sha256": "68fbdbb3abd2ef5ae69d8371f72fd61e39f4331e7b9aacb792a7b6b7b6d05e8f",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.162"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
