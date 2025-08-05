From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.1.2 -> 2025.2
Date: Tue, 05 Aug 2025 04:46:51 +0000
Message-ID: <431088.patch.7cccfbddd6a7@nixpkgs.nixlore.dev>
In-Reply-To: <431088@nixpkgs.nixlore.dev>
References: <431088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431088/commits/7cccfbddd6a7ae6dda985cccf825b042d5758619
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.datagrip: 2025.1.3 -> 2025.2
jetbrains.gateway: 2025.1.2 -> 2025.2
jetbrains.idea-community: 2025.1.4.1 -> 2025.2
jetbrains.idea-ultimate: 2025.1.4.1 -> 2025.2
jetbrains.pycharm-community: 2025.1.3.1 -> 2025.2
jetbrains.pycharm-professional: 2025.1.3.1 -> 2025.2
jetbrains.rider: 2025.1.4 -> 2025.1.5
jetbrains.ruby-mine: 2025.1.4.1 -> 2025.2
jetbrains.webstorm: 2025.1.4.1 -> 2025.2
---
 .../editors/jetbrains/bin/versions.json       | 288 +++++++++---------
 1 file changed, 144 insertions(+), 144 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index f099232027a1..8a2ec01a44c6 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,10 +19,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.1.3",
-      "sha256": "b672b2b50e2ae539af24e32ac7678ff32a8b207e6692e12c8b891eaf78200d24",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1.3.tar.gz",
-      "build_number": "251.26094.87"
+      "version": "2025.2",
+      "sha256": "5c44d4cb3e323f6913ef09a50b13028f92a7db6809b08a26763929555186df31",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.tar.gz",
+      "build_number": "252.23892.363"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -35,10 +35,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "666ea22f7bdfdbf327dd77b7292e2abf5a3ac356ae043fe8b35102d78437d7f2",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1.2.tar.gz",
-      "build_number": "251.26094.128"
+      "version": "2025.2",
+      "sha256": "195509b4e35ba3d31f71e3c39ea32e17dbfebddae857691234fc0683802ce448",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.tar.gz",
+      "build_number": "252.23892.437"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -51,18 +51,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "34e0d7d20b6ff303cfbb97c75147b11a437221b96783687d9909adf1d56817ff",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.4.1.tar.gz",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "30e917c55507443c61674d0bdd5cbb40a5b02c628d5073f8a0028ef49e0c50b5",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.tar.gz",
+      "build_number": "252.23892.409"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "d1335bcdcac3746a10d6b3346f06ab6d34c9ad14c4af759322d9a93f7b428894",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.4.1.tar.gz",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "d28d0d647cf5f0d2eedd49602493be4a3182aec83c73df01b887164f56db0ff4",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.tar.gz",
+      "build_number": "252.23892.409"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -84,34 +84,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2025.1.3.1",
-      "sha256": "17899a66ee4261fdb1308ee44d455675aff1e387b24165d11afdea3a88ecb244",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.3.1.tar.gz",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "356dc81511bbd361c7f106fda8597503c6b9797d36a3a04434bbf0ec35a02434",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.tar.gz",
+      "build_number": "252.23892.439"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.1.3.1",
-      "sha256": "c8f5b42843ef21673dd94f0d565cda2d09dae595736e39cf510de9a0a8a07239",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.3.1.tar.gz",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "bc3fbb31ea10e171686b9be8734051382233748502f124393c52848aefe97b32",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.tar.gz",
+      "build_number": "252.23892.439"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.1.4",
-      "sha256": "88dc7c4b6581aab5f6a2713061ea10e7ad0f0735e92258f4a3aaba59964440ee",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.4.tar.gz",
-      "build_number": "251.26927.67"
+      "version": "2025.1.5",
+      "sha256": "b10e21b764e504e33468ee93885fee1102c0b96bd628d1d7c0a19ce6e83910d6",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5.tar.gz",
+      "build_number": "251.27812.87"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "c89dcc2a6e50b3bb9e588a5109a7f1de80c2fd09576199904b386547e585d0e4",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.4.1.tar.gz",
-      "build_number": "251.27812.51"
+      "version": "2025.2",
+      "sha256": "2a9c2a4b4ed222bdf0038553f46424f8bea1a2ebe6542c764d9586d82351381d",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.tar.gz",
+      "build_number": "252.23892.415"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -124,10 +124,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "f10bfc1028350a73928b49dc51db336e9c77c680b9844d29c305218e7d5db192",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.4.1.tar.gz",
-      "build_number": "251.27812.50"
+      "version": "2025.2",
+      "sha256": "85c83e8ed716e9cda03be922fd10d95c482f9f3c27e095dd768ddefd1e69462f",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.tar.gz",
+      "build_number": "252.23892.411"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -158,10 +158,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.1.3",
-      "sha256": "ca0b5a6685e8494311e3276ad22c097ea3a2f8925baff39951a45c467f3c547c",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1.3-aarch64.tar.gz",
-      "build_number": "251.26094.87"
+      "version": "2025.2",
+      "sha256": "fb358605d813007eea7e010cf642a822f04eea60d5808865d153429b4d5784dd",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.363"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -174,10 +174,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.1.2",
-      "sha256": "306a3eea012a9c398d95e1579fab38c5979297390ae048c98bd32026bd0fbe7f",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1.2-aarch64.tar.gz",
-      "build_number": "251.26094.128"
+      "version": "2025.2",
+      "sha256": "f0149112bf8813cd37cdf65fa098b2261914263854b025001cfffd0592fc2e69",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.437"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -190,18 +190,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "e47ce26c036a7aabd4467c561bf0c9d85997f82f65b810bac314ef704a59ebac",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.4.1-aarch64.tar.gz",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "dead5589e78a10e5b6df76c484139679c80c94d1ce9c9c5778721ced1ee02b5d",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.409"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "5c0ba5189e4dcf114fb1b03e176780613422a71226412ea78204d1ae46bc2f52",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.4.1-aarch64.tar.gz",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "eb6b322db2679b45d9d362fc4579b5ddbd1b7510b9f407ea8c34d18b90f62e7b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.409"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -223,34 +223,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2025.1.3.1",
-      "sha256": "3a648570ed0627333e7e2ef4ad0514d4b97faa4c8ed9d551ddd51c6d2b9d4482",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.3.1-aarch64.tar.gz",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "2aab469f976c4aa7d6686c8cc81d647960a9496ea2f3aed01f1c09448b443efb",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.439"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.1.3.1",
-      "sha256": "00aeea43e6a056244d278502b538babd6444c9db0e93c9a7336d20a09129ed3f",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.3.1-aarch64.tar.gz",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "27a88a70b8c97be56cdc759cdd7612e55156d67c8bed5a5e23a5af42776bade9",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.439"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.1.4",
-      "sha256": "42b89bf470e74807f72bab76c4a2a5e651c69d469b8d8c9b28e8763e7bc2e461",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.4-aarch64.tar.gz",
-      "build_number": "251.26927.67"
+      "version": "2025.1.5",
+      "sha256": "15b70a589a0827c6408e15eb8e20dfc2e378df66bb528514a577eeae22079553",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5-aarch64.tar.gz",
+      "build_number": "251.27812.87"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "8a52fb75a9ec3a02b1351a531fcf029b97b48e7d86035fb4f0dac59e719ac6a5",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.4.1-aarch64.tar.gz",
-      "build_number": "251.27812.51"
+      "version": "2025.2",
+      "sha256": "2e657e0fc3458a4bef226fba0ed48f5a5997794efae5b0dc7dc6237e258b8fd9",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.415"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -263,10 +263,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.1.4.1",
-      "sha256": "198a70343a39ebfd07cff55f60fa8bf68ea8486d74a279a32c22fa52caedcf7a",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.4.1-aarch64.tar.gz",
-      "build_number": "251.27812.50"
+      "version": "2025.2",
+      "sha256": "e7d22b83e0ca89d9aa7663c5444382d77296e7b71ec3e73133f85e83363c0a45",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.411"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -297,10 +297,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.1.3",
-      "sha256": "006fb7a0875c8fd205cd1d4204dee3be87d1fe359375b75e20ee6e0d21ca7d00",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1.3.dmg",
-      "build_number": "251.26094.87"
+      "version": "2025.2",
+      "sha256": "241a87b39b88b1e6e03ee3296f7839807ae926cc5bef9d1783bbab17d5951299",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.dmg",
+      "build_number": "252.23892.363"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -313,10 +313,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.1.2",
-      "sha256": "b4e45266159352598d0cbd7b03283cb53260d20866ca77d57a43150e81cf3d09",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1.2.dmg",
-      "build_number": "251.26094.128"
+      "version": "2025.2",
+      "sha256": "637f096b34e8fb4425c570c3140de464ee96884b222cec5df1f630ea7aed833f",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.dmg",
+      "build_number": "252.23892.437"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -329,18 +329,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "c4adb3c4cac8ff7ae1f86898c73f4946410af849df056e6dc05e8e9fc2943c49",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.4.1.dmg",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "ded2e2b6ade9040a8a32a690c34e1c1c90daa35ec6c3956217cf780c38380445",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.dmg",
+      "build_number": "252.23892.409"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "d3ee0f157d3a342efe067d7dd782b0c6ca6ca4bd3c253f93e47a7c713c8de94f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.4.1.dmg",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "a142bd47516ee184d3d76676d78451f3e9e05a32ba8fdf8778ac04579b3accab",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.dmg",
+      "build_number": "252.23892.409"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -362,34 +362,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2025.1.3.1",
-      "sha256": "cfef4f5a640ed3f3edf61d8b4b4d0f6cc1d0696b2764da32e1d8b507260dcbad",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.3.1.dmg",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "ee808240caab0d50932fe25cd3d93aeeb8a531bfbc5b034f0eff72716c3eb6a5",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.dmg",
+      "build_number": "252.23892.439"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.1.3.1",
-      "sha256": "c90758075f01428a69c18f9962762d069a9a982d2f483c3834d7f2a2cee11117",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.3.1.dmg",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "66c6ae1e9e6531bc87f7527221d06647ce18fea15484ad9f371cc51f99a271a0",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.dmg",
+      "build_number": "252.23892.439"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.1.4",
-      "sha256": "e0eb853c15bcf4eab5f06a009090fa83697cc513fbd0d68d6639d88ecd850630",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.4.dmg",
-      "build_number": "251.26927.67"
+      "version": "2025.1.5",
+      "sha256": "ed39b7f3770bb186014e8cdd6e314b4dfbb0f90e8d24be8b175fbf71ef7957ac",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5.dmg",
+      "build_number": "251.27812.87"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "80ac67a3f982b66abdae447f361c974dd2b3b086ca52ba62dc538df7002df60a",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.4.1.dmg",
-      "build_number": "251.27812.51"
+      "version": "2025.2",
+      "sha256": "b3a959fd9b08d9f21db1d1970f3786705090f334bd05e108cb6206be9d6e753a",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.dmg",
+      "build_number": "252.23892.415"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -402,10 +402,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "d77d8a8547cd0ca8a97dc8e4164f169e470d26bfe51274d0a4456ed4d856d226",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.4.1.dmg",
-      "build_number": "251.27812.50"
+      "version": "2025.2",
+      "sha256": "c748bf829295f1d431c032ccbe88d3bcaf771699c8e654ea4bc9f419fb87b576",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.dmg",
+      "build_number": "252.23892.411"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -436,10 +436,10 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.1.3",
-      "sha256": "83da07ddd46fe95aed36d98cbb61c7f81097dc38abe5515933653746859b396c",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.1.3-aarch64.dmg",
-      "build_number": "251.26094.87"
+      "version": "2025.2",
+      "sha256": "86a4851e0ab9a74bb1c12c829752dc04b1e15b1ba668f7712ea6a0ecb5be058b",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2-aarch64.dmg",
+      "build_number": "252.23892.363"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
@@ -452,10 +452,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.1.2",
-      "sha256": "1cf7dcdbb5408c9c7711a436e4c763df147ce332ce2e1f260fa246af87b0a58e",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.1.2-aarch64.dmg",
-      "build_number": "251.26094.128"
+      "version": "2025.2",
+      "sha256": "d8be067bdd845c3c61e8e9c214b1591c2658e0a59ba5e0a45f3b1129f9c6fa63",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2-aarch64.dmg",
+      "build_number": "252.23892.437"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -468,18 +468,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "656f9fb857afbfc56494b005fad390f1c4cb69deb911cc0ffcf5bb94c52e2f94",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.1.4.1-aarch64.dmg",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "a77e9808be00c2225504cd4710fca625027e46ab3d131b3cdfceb982286f4d94",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2-aarch64.dmg",
+      "build_number": "252.23892.409"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "dd36c36e7ef1bd14db16bfd9feb85ae37a7eb8bd11e532689567de168adc61dd",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.1.4.1-aarch64.dmg",
-      "build_number": "251.27812.49"
+      "version": "2025.2",
+      "sha256": "1055a85e2524a67cafa0aa51e75a6d7adf14e7e05a5e52d833a60de5112b60d7",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2-aarch64.dmg",
+      "build_number": "252.23892.409"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -501,34 +501,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2025.1.3.1",
-      "sha256": "177359e1861e691eef0c64bec343212453d3e2cd72eeb1ccee05477dcb74aadb",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.3.1-aarch64.dmg",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "9fd11b6e5fe28d5e3cac86cac554b4e04f775254d141f3c7ec07ee9801ce8a00",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2-aarch64.dmg",
+      "build_number": "252.23892.439"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.1.3.1",
-      "sha256": "850b9336d1d41600a0a9e53924c98abf30a138c9d6085b9a5a16b6c47727906a",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.3.1-aarch64.dmg",
-      "build_number": "251.26927.90"
+      "version": "2025.2",
+      "sha256": "54b761294795146c575a22ea5d53bc7c0a05ab906836b544ff6b830b4b79b41b",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2-aarch64.dmg",
+      "build_number": "252.23892.439"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.1.4",
-      "sha256": "b42644a5fcf1c107d8582eb0f74a8a54e03fb88f029b5d5eb53902721c305ec0",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.4-aarch64.dmg",
-      "build_number": "251.26927.67"
+      "version": "2025.1.5",
+      "sha256": "74decd2d7fb0ee97587e9de165b1630bac8a9ba8ad55aa8a64e9c5e173551adb",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5-aarch64.dmg",
+      "build_number": "251.27812.87"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "859f72e3acab761bc5ddd2c8cb9d16d8497494dbd41873dd883981fa9a24bdcd",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.1.4.1-aarch64.dmg",
-      "build_number": "251.27812.51"
+      "version": "2025.2",
+      "sha256": "770651a99845dcf8f31ddab0a99e4c74df19a5adb1cfb776c7cf178ac2b8067e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2-aarch64.dmg",
+      "build_number": "252.23892.415"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -541,10 +541,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.1.4.1",
-      "sha256": "6840c346c133f3d1ed0eb41ba2f0195b32a70eb69884c66af408c51ebdb6825a",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.1.4.1-aarch64.dmg",
-      "build_number": "251.27812.50"
+      "version": "2025.2",
+      "sha256": "5f29ca9472c068f8086cb05c4ef3b0fb2b88d4888ef1c5430a0e1f2c771ccbce",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2-aarch64.dmg",
+      "build_number": "252.23892.411"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
