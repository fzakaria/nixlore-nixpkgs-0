From: "JacquesHumule" <github@jakumule.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.2.1.1 -> 2025.2.4 jetbrains.clion: 2025.2.2 -> 2025.2.3 jetbrains.datagrip: 2025.2.3 -> 2025.2.4 jetbrains.gateway: 2025.2.2 -> 2025.2.3 jetbrains.goland: 2025.2.2 -> 2025.2.3 jetbrains.idea-community: 2025.2.2 -> 2025.2.3 jetbrains.idea-ultimate: 2025.2.2 -> 2025.2.3 jetbrains.phpstorm: 2025.2.2 -> 2025.2.3 jetbrains.pycharm-community: 2025.2.1.1 -> 2025.2.3 jetbrains.pycharm-professional: 2025.2.1.1 -> 2025.2.3 jetbrains.rider: 2025.2.2 -> 2025.2.3 jetbrains.ruby-mine: 2025.2.2 -> 2025.2.3 jetbrains.rust-rover: 2025.2.2 -> 2025.2.3 jetbrains.webstorm: 2025.2.2 -> 2025.2.3
Date: Sat, 11 Oct 2025 19:55:50 +0000
Message-ID: <451104.patch.58a3f2e464d4@nixpkgs.nixlore.dev>
In-Reply-To: <451104@nixpkgs.nixlore.dev>
References: <451104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451104/commits/58a3f2e464d45ddbde9917b4657bbdd68e1ad1cd
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/bin/versions.json       | 416 +++++++++---------
 1 file changed, 208 insertions(+), 208 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index c0c83c50f863..0d796db6a6d7 100644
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
@@ -35,34 +35,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "d1e8c8c61da42adcc9300a2a005830db386698912071eace9813a5c170a9fff8",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2.tar.gz",
-      "build_number": "252.26199.160"
+      "version": "2025.2.3",
+      "sha256": "2f698af2112fe1e7172c0602916d401dd9d3a34942fc80dc151d587924325684",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.3.tar.gz",
+      "build_number": "252.26830.122"
     },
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
@@ -75,59 +75,59 @@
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
+      "version": "2025.2.3",
+      "sha256": "c56b987c2ddec9fadfb77db7a920a86bf933cec0ed3acd72b0f34ead53f7b5a0",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.3.tar.gz",
+      "build_number": "252.26830.99"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.2.1.1",
-      "sha256": "280da5efe11f17d86e5173fe0cf05af4704b9c858f1c9c2fea6de6b2071ada83",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1.tar.gz",
-      "build_number": "252.25557.178"
+      "version": "2025.2.3",
+      "sha256": "58f6165ea8ace65e708c607bec49d20d46b8d5908045ae31703353a184e59a05",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.3.tar.gz",
+      "build_number": "252.26830.99"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "1ebffac91d70f8ce64567955de35738bb52d5e81b45d8c67dd494ff3fa0301df",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.tar.gz",
-      "build_number": "252.26199.154"
+      "version": "2025.2.3",
+      "sha256": "1cfc4e756007c5a8b749c0848e4c050303aeeaabc0917f19732d908201b69446",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.3.tar.gz",
+      "build_number": "252.26830.109"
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
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "cc2cfd0af3967a5ce65af5064ccac03bfb2ee2a1ed7e18e8a2c1a009a6d3721c",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2.tar.gz",
-      "build_number": "252.26199.159"
+      "version": "2025.2.3",
+      "sha256": "b96846e7257d14ef38154017cdbe9c63c66d19b59e94ad096db2c9ae2380103b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.3.tar.gz",
+      "build_number": "252.26830.136"
     },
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
@@ -174,34 +174,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "331407afc012f97b5a80fcfced59e256222549038bfe028c7d00b0b4793ebc4a",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.160"
+      "version": "2025.2.3",
+      "sha256": "c8a585a24709231223c7c2cc0a44978bf6c0973e7f8a8a40a4a3b0f66481959b",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.122"
     },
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
@@ -214,59 +214,59 @@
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
+      "version": "2025.2.3",
+      "sha256": "c22683d0e88bfe0b377055197398d62a56e99269de600b28c0100e79400562a5",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.99"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.2.1.1",
-      "sha256": "97a359d900e4010a1d1ca57a9ae9f496f16bb377798d8fe0ffbfb071bbbc191c",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1-aarch64.tar.gz",
-      "build_number": "252.25557.178"
+      "version": "2025.2.3",
+      "sha256": "41bcc2549f3f60d35d1d3bd0e16edd5b3614f23df499b30cd649bb4ba6148314",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.99"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "36523ab3b94d1ee1b92794476870727faa1ca29fbd365b7c3239f199399f6dbe",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.154"
+      "version": "2025.2.3",
+      "sha256": "bd03e42b3a04cc1e1b234333285873746bd4d04bf3746fb62b171334a168e976",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.109"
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
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "d76cb3f3d7affbd9cab937e813f44bafdd2675160b909f27baa7fac042de0765",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.26199.159"
+      "version": "2025.2.3",
+      "sha256": "5ffdff2a6617fcc75b68a145bc9dce14a71d0d9dc31a1adde5c8630d954a370d",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26830.136"
     },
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
@@ -313,34 +313,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "1be3476dc9065e9b95f399cb24ff2e5793e09a390bf541695bc932a9f46a2321",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2.dmg",
-      "build_number": "252.26199.160"
+      "version": "2025.2.3",
+      "sha256": "71b066de7abd66e3c8934f16a4a0a59c5608e739918c985161874434bcb7decd",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.3.dmg",
+      "build_number": "252.26830.122"
     },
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
@@ -353,59 +353,59 @@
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
+      "version": "2025.2.3",
+      "sha256": "793438a14147ccabf961ca062f8b62d0c4de652f36c46f6ddcce12214d9d6775",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.3.dmg",
+      "build_number": "252.26830.99"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.2.1.1",
-      "sha256": "6d90ba78686a32fdd38a1cc13e06462f6be3490b6611d8c05e6092483161a74b",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1.dmg",
-      "build_number": "252.25557.178"
+      "version": "2025.2.3",
+      "sha256": "1c4ebaf6880dee7af500acb3f05362b70a921894566c9f4c6ab61e6229b10fc6",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.3.dmg",
+      "build_number": "252.26830.99"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "ccc7b35691ceb87e3b3103909617e1616c36dcc69cb73c1f7668591c6256ba35",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2.dmg",
-      "build_number": "252.26199.154"
+      "version": "2025.2.3",
+      "sha256": "09717e33d640052143492fe7e4485c93218c04c9efc1615e8f0d5dbdb4fe5526",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.3.dmg",
+      "build_number": "252.26830.109"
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
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "bcb442e4d22a71cd312cae2821187da82f9c58cdd03e5343a070b12af6a11f85",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2.dmg",
-      "build_number": "252.26199.159"
+      "version": "2025.2.3",
+      "sha256": "7c9e08ded178f233cabc8b0bebdda8504ef10a6afaf1856b33da582d69ca378d",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.3.dmg",
+      "build_number": "252.26830.136"
     },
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
@@ -452,34 +452,34 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "1d9be57de8075eeefcc81ef249b15a60762f82909ca4002846dce13acedba56d",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.160"
+      "version": "2025.2.3",
+      "sha256": "b5577a050a14880c0e9fd8f7e7d7ef51a56d9f3f66770815601aac992d377609",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.122"
     },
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
@@ -492,59 +492,59 @@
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
+      "version": "2025.2.3",
+      "sha256": "3a78b1bae9ff20383686fec267070edacb96640736ce942d915b99a665bf3844",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.99"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.2.1.1",
-      "sha256": "cf54ed7c544f5e21bd563da68725431235ea7b91bebad0ce3c5eecabfd6be0bc",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1-aarch64.dmg",
-      "build_number": "252.25557.178"
+      "version": "2025.2.3",
+      "sha256": "7ace5fcfad27a3fd3274059fbbead5cf1b6890a44a025d81c77c45251b66f939",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.99"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "f6d1a148123519c33d2ec8822e7d83856af68cbb518ac822c638bbd4b1127ad2",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.154"
+      "version": "2025.2.3",
+      "sha256": "67c9c8f73844d9705c8e64f03afc659ef3146caccc079f183a758b0d7666a468",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.109"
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
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "a673c45f2183d28ac6ac37df9a8cd7084af432793f505589164096a425fa7801",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.2-aarch64.dmg",
-      "build_number": "252.26199.159"
+      "version": "2025.2.3",
+      "sha256": "3ebf05feabd5858df21b0215dec39142427b4df50d929c0d94751425478d295d",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.3-aarch64.dmg",
+      "build_number": "252.26830.136"
     },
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
