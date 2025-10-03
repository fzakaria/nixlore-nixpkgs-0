From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.2.1.1 -> 2025.2.4
Date: Fri, 03 Oct 2025 15:19:30 +0000
Message-ID: <448262.patch.76713ab602b5@nixpkgs.nixlore.dev>
In-Reply-To: <448262@nixpkgs.nixlore.dev>
References: <448262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448262/commits/76713ab602b5506d1a3adfcb71533bdfd72f7c88
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.2.2 -> 2025.2.3
jetbrains.datagrip: 2025.2.3 -> 2025.2.4
jetbrains.goland: 2025.2.2 -> 2025.2.3
jetbrains.idea-community: 2025.2.2 -> 2025.2.3
jetbrains.idea-ultimate: 2025.2.2 -> 2025.2.3
jetbrains.phpstorm: 2025.2.2 -> 2025.2.3
jetbrains.pycharm-community: 2025.2.1.1 -> 2025.2.2
jetbrains.pycharm-professional: 2025.2.1.1 -> 2025.2.2
jetbrains.rider: 2025.2.2 -> 2025.2.2.1
jetbrains.ruby-mine: 2025.2.2 -> 2025.2.3
jetbrains.webstorm: 2025.2.2 -> 2025.2.3
---
 .../editors/jetbrains/bin/versions.json       | 352 +++++++++---------
 1 file changed, 176 insertions(+), 176 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index c0c83c50f863..9ceeb3d4bddf 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,18 +11,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "47b84f1c853a63586743b28834dfd6b949672f3b0a7a67435907a7ef51730606",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2.tar.gz",
-      "build_number": "252.26199.153"
+      "version": "2025.2.3",
+      "sha256": "364502648a5f1480bd06a00ee410968d224f96b263c78f5148614063f7bc3961",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.3.tar.gz",
+      "build_number": "252.26830.83"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.2.3",
-      "sha256": "7cac5ce1fc16ee3e7500a675ebf235e3285d6e87c0d61e8370e847f3a48528a7",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3.tar.gz",
-      "build_number": "252.26199.73"
+      "version": "2025.2.4",
+      "sha256": "37d0af4ec30b94c71d3507fe35b3b0bdd389903db7e2f1a8ed73353b22718476",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4.tar.gz",
+      "build_number": "252.26830.46"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -43,26 +43,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "e5816136312a419b67cdfab203bd30e305cb2f8952eea76445e908c01f3113c0",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.2.tar.gz",
-      "build_number": "252.26199.158"
+      "version": "2025.2.3",
+      "sha256": "06d9e18cc840e5bc68db6802ed90cfd5c8629d8c434e51aee6e4a93dad56b3e1",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.3.tar.gz",
+      "build_number": "252.26830.102"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "3f1adc095bf78f0949e3f62f6cf02be0c5c9e6528271f16caa3baa041e637664",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2.tar.gz",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "6b7c671e97b1419ca22ff4c4a32e7ca51577e4177589bfd321bd9a26df16c9ba",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.3.tar.gz",
+      "build_number": "252.26830.84"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "7150ece389a4bc8649f68b103018edeeb09205559671549410ded11de523da62",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2.tar.gz",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "4a54ae8a17d6427f07d2450324132f59391279c6b1094de02f73e408deb5a23c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.3.tar.gz",
+      "build_number": "252.26830.84"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,43 +75,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "1010c4cfed0d74a0088c80e966c0ea75ed1238dc5b8ae25111e8be3e06bde741",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2.tar.gz",
-      "build_number": "252.26199.163",
+      "version": "2025.2.3",
+      "sha256": "b34ddb64cc84b9ca29b7d171c71296aab8bd87d7a6d7eb11c410e0e59a81a51d",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.3.tar.gz",
+      "build_number": "252.26830.95",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2025.2.1.1",
-      "sha256": "3397ebebc3531eca4c6b866e8223a5d53c04794dd847f2bbd7218c2b5d1b9a24",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1.tar.gz",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "1c8977152a96132145b7ca2c3ba99e56f24690659bca14850c29a084b3ee761f",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.2.tar.gz",
+      "build_number": "252.26199.168"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.2.1.1",
-      "sha256": "280da5efe11f17d86e5173fe0cf05af4704b9c858f1c9c2fea6de6b2071ada83",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1.tar.gz",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "6ffd11bc2ab84f57e90683ce5a9c73ff6ec47e5746e7e4d7ce5f2dc335af6481",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.2.tar.gz",
+      "build_number": "252.26199.168"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "1ebffac91d70f8ce64567955de35738bb52d5e81b45d8c67dd494ff3fa0301df",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.tar.gz",
-      "build_number": "252.26199.154"
+      "version": "2025.2.2.1",
+      "sha256": "3b2550f438cc82ad31df42aa639d9c763d7f530942f85571438061c808dfefbb",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.1.tar.gz",
+      "build_number": "252.26199.190"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "f103c2c5ab074aace1ce4678d32fa80d8521a25bb6497130d1185662244cf46d",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2.tar.gz",
-      "build_number": "252.26199.157"
+      "version": "2025.2.3",
+      "sha256": "cf989d2e3851eb19db747eae0ee5cf4898645209397f955ac28870454a2a390e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.3.tar.gz",
+      "build_number": "252.26830.94"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -124,10 +124,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "8bb3bed5c670514ced8614b29848c5d3b7ff4f4e86056cf5cdc5930951c87ff6",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2.tar.gz",
-      "build_number": "252.26199.162"
+      "version": "2025.2.3",
+      "sha256": "00c82eded289fbd6fdb170314b4402d508175dffcbe1d7ffcc8370da6b400e71",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.3.tar.gz",
+      "build_number": "252.26830.93"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,18 +150,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "b8749bbec247544767023a25b9e955a9cd462c573e1d08a24ef68c864d5d6859",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.153"
+      "version": "2025.2.3",
+      "sha256": "e4cc668cb1e0cf5b976ab8eb3997388f1e7cc673e51af3f3c6afa3666a9c47b6",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.83"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.2.3",
-      "sha256": "33caa8e0fb4c76e2704bc2457d0b87209f53861517bb43a1c675811b0703a773",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3-aarch64.tar.gz",
-      "build_number": "252.26199.73"
+      "version": "2025.2.4",
+      "sha256": "7df40778500a599d565ba985d1583f3334903fbb731f53add526b19557208d97",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4-aarch64.tar.gz",
+      "build_number": "252.26830.46"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -182,26 +182,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "5873b53e586c1f376ec6e159c962be3400f0be964f8f0d542b55b4a99ff6c870",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.158"
+      "version": "2025.2.3",
+      "sha256": "09d897264b991a0f63e07b3b34f0878e2967ffbf504748881c43c2b21d638976",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.102"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "3ea855820772e36be4b37dd9e503e4fee9b1877dcb614b5baa36819370fa0208",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "f51d2e9428a7d9c3999cc9dfab5fbcccba73d894098724cc5e35865a21932090",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.84"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "d40c5fa210a28a23b9e1d736057a711b41c785e32841f5a27969074feee5df4d",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "42d0e7c9dbb7c0701883e4801bb77c56415817a41556388373bf71c96b3ab94e",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.84"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,43 +214,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "edc147816c4fed704206d3ca03e7fcdefde23208599d7732eb0a22af2af6f2ff",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.163",
+      "version": "2025.2.3",
+      "sha256": "96840878a9f648642265899459f867bcdd943ff3f420d4c2df4d49ef3381c05a",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.95",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2025.2.1.1",
-      "sha256": "f501a424c1554fb529bc3de3ce7ce49587ef419ebfd85d8ec12ddb5eaf291022",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1-aarch64.tar.gz",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "81058e1fa8cc4e9f075d286a8016a345724e2f454a18f641f3ab0b73ade972a5",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.168"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.2.1.1",
-      "sha256": "97a359d900e4010a1d1ca57a9ae9f496f16bb377798d8fe0ffbfb071bbbc191c",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1-aarch64.tar.gz",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "feb9b98c64739d39ecc9a8a67aeab1249448026f2f21f7d147953c66a99f5fe2",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.26199.168"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "36523ab3b94d1ee1b92794476870727faa1ca29fbd365b7c3239f199399f6dbe",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.154"
+      "version": "2025.2.2.1",
+      "sha256": "9e5cb3f78c985af7b1d9267786265dd7bf5bd918bb98dcd12e66d4b9ad8ded40",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.1-aarch64.tar.gz",
+      "build_number": "252.26199.190"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "f75616b41eff86d75f51dadb49f1033ff9af021f1d9ca354fc8f99eca251c4ac",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.157"
+      "version": "2025.2.3",
+      "sha256": "ed784cb51ab7272fbf6728f896321c039cb07c4979abbda2ea4a1962783c8da8",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.94"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -263,10 +263,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "aa8eaa8bb200a6fce42582cb37235f3abf77ca7bcad2c9b98c318686c45772e1",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.162"
+      "version": "2025.2.3",
+      "sha256": "57c58ac9164ff4450371709063fca141d79bc104d2454442fcc146ccefc0771b",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.93"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,18 +289,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "f9c42a3417db66bc88fc039829840662a650fdf79fc02619c5d6fd8a633f6606",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2.dmg",
-      "build_number": "252.26199.153"
+      "version": "2025.2.3",
+      "sha256": "4763233873139a0adf8c5cb285ace830eb0be363bb132de2f7ac4b4c1a58b2f2",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.3.dmg",
+      "build_number": "252.26830.83"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.2.3",
-      "sha256": "3b14fce3bef29338a4d369e0236f0972cec18cfa1e32563d37cb10bafa782226",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3.dmg",
-      "build_number": "252.26199.73"
+      "version": "2025.2.4",
+      "sha256": "9267cd82c2589f6f2f52f71960a8ba201bd9f02b8c10dede99323b845360de7b",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4.dmg",
+      "build_number": "252.26830.46"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -321,26 +321,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "d23f16afaa67f120ce987b59280805f01025e5b971d85544f33f0960035f3a1c",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.2.dmg",
-      "build_number": "252.26199.158"
+      "version": "2025.2.3",
+      "sha256": "cd99bab6debfbeebfddeba1a431f1b45287b5d78023cca5d09a054c8ffab1012",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.3.dmg",
+      "build_number": "252.26830.102"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "112bfa1e1c065ec641f1a242e95b63d4fed1b7dfa1d7b57b6591d8230531adae",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2.dmg",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "aa7552de772595734f54c0d9fe69dbcba3243d2ae9b05385cad7d488cdc6d9fe",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.3.dmg",
+      "build_number": "252.26830.84"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "7e7b672525e29554e503eecc656de025a96b680d1ee223dfbfd762a1ca6430dd",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2.dmg",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "deff8866b958542d6f91797ae26415aba50f4e15a889eba41557c3c0bca2482b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.3.dmg",
+      "build_number": "252.26830.84"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,43 +353,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "60413cba4c4492a51af0dd3a439a615a08ec5fbc31c28ee7bb1af8638708eb05",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2.dmg",
-      "build_number": "252.26199.163",
+      "version": "2025.2.3",
+      "sha256": "d221d5cd46ba1297925ac8437108339c9153edbb06d406fa2d512c17ec0b62ca",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.3.dmg",
+      "build_number": "252.26830.95",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2025.2.1.1",
-      "sha256": "651d1c0a264e9a4fc8c7e134d42ece4a15fd444cd74424a9ed054659e5346db7",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1.dmg",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "a0954335ed7e09346849353053c883fff352735097c80e867c3d1115a28ed224",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.2.dmg",
+      "build_number": "252.26199.168"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.2.1.1",
-      "sha256": "6d90ba78686a32fdd38a1cc13e06462f6be3490b6611d8c05e6092483161a74b",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1.dmg",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "7cffd30781aba652d5d1378c2b402c6cfd90a78f2f438c1814c8f6ca95dfd55a",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.2.dmg",
+      "build_number": "252.26199.168"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "ccc7b35691ceb87e3b3103909617e1616c36dcc69cb73c1f7668591c6256ba35",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.dmg",
-      "build_number": "252.26199.154"
+      "version": "2025.2.2.1",
+      "sha256": "7d71f89a9fe2ea6360cf889edbb0514e3a125cea11aa399432099c3800f36524",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.1.dmg",
+      "build_number": "252.26199.190"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "9ced0e4a5ebb0e47821d25a7b8d9a2c4a9a8ad821ffefa9b429821379da8486e",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2.dmg",
-      "build_number": "252.26199.157"
+      "version": "2025.2.3",
+      "sha256": "4e8c66fb8914ad107072923ff7d7e71771a5a4a24331e405e9b9a93c1751b7ea",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.3.dmg",
+      "build_number": "252.26830.94"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -402,10 +402,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "74af775f515e7cc847ee572cf7720498e6afec3387af285a6685337272c61611",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2.dmg",
-      "build_number": "252.26199.162"
+      "version": "2025.2.3",
+      "sha256": "69670d0be318ffa64ad00a1d0a4964a171a2557f128cab859f7e6546143957f3",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.3.dmg",
+      "build_number": "252.26830.93"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,18 +428,18 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "4dceb6ba2ae1d2fcaaa7f76090bbb18664da30d371d2e950afdffb0f9589ce7e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.153"
+      "version": "2025.2.3",
+      "sha256": "87d1b9d0188ee540ce26572d648a4a7ef1b2b2d90c18227932a28d9d263b58df",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.83"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.2.3",
-      "sha256": "cfe4b7f9e9ede9fa15c0e0ce16e98ba3595051b5da1510c0085f89ff7bcbdf50",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3-aarch64.dmg",
-      "build_number": "252.26199.73"
+      "version": "2025.2.4",
+      "sha256": "13d41b91c0194078afed78974f5023a793822c46609e6273dfacd831bebecc83",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4-aarch64.dmg",
+      "build_number": "252.26830.46"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -460,26 +460,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "38dd5a302eba4ee5f92c5c5aa810b449b72301c89d209139e75c0efb6bdff919",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.158"
+      "version": "2025.2.3",
+      "sha256": "bb89e8761b5988bf6230cb7e5b79520db4fc5e2a1e9fe31847991e4a108b2071",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.102"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "cc83bbb9531522085d2892499ddb5cb87909291d58ee3e34c06b131aeb2413fe",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "bfee440c818c1ae59f35da858387a7d8fea7b677df157d2c2b29d061328979e2",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.84"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "c93ef0205c18f8b9fd127df2d5f3486e3ad190a0408c374e1795aeaa7899dc8a",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.169"
+      "version": "2025.2.3",
+      "sha256": "c45c1e686793a1b5b8fe61bab25c11164833d312c8431f0038c2576453919f85",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.84"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,43 +492,43 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "08c30cee02829ebca2956a5dc84221322cbd0ce02f33fb023d3d340cdcc2dac3",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.163",
+      "version": "2025.2.3",
+      "sha256": "632306f73bff15b893b0b8b11b3103632d7439a5fe3598f8eb4f0bd74d63a3a0",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.95",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2025.2.1.1",
-      "sha256": "1afba23b5cc19e42b56bcd35ddb173a9e47c643cb27d9f70aa7dccd3675a9082",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1-aarch64.dmg",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "889b404ed93be97876a77a7a0ff592545b086af5261bc746453bebc76469f5b2",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.168"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.2.1.1",
-      "sha256": "cf54ed7c544f5e21bd563da68725431235ea7b91bebad0ce3c5eecabfd6be0bc",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1-aarch64.dmg",
-      "build_number": "252.25557.178"
+      "version": "2025.2.2",
+      "sha256": "9cf03fd2e3d18fc4ddfc7a640e0d0a7aeaf8b61d92eed9c0f13930e84aa855e1",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.2-aarch64.dmg",
+      "build_number": "252.26199.168"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "f6d1a148123519c33d2ec8822e7d83856af68cbb518ac822c638bbd4b1127ad2",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.154"
+      "version": "2025.2.2.1",
+      "sha256": "c04852ec3bfa25d82c41766329ab1fb6901727986208217dd7fa4622588697f4",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.1-aarch64.dmg",
+      "build_number": "252.26199.190"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "4fa2260b6ca45a3e21bd3aa64517cb5216113a4177ec2b7808f9883cf4a071b5",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.157"
+      "version": "2025.2.3",
+      "sha256": "01b07add7a9cca6a09d4ab7f001b03fe1827ba117a3e8d25faed5c787f4f775a",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.94"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -541,10 +541,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "68fbdbb3abd2ef5ae69d8371f72fd61e39f4331e7b9aacb792a7b6b7b6d05e8f",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.162"
+      "version": "2025.2.3",
+      "sha256": "370a43bb2461722eb4e2444ceca083d015991d5a53439cab1863ca9053524f67",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.93"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
