From: "Linus Vettiger" <lv@vlot.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.1 -> 2025.2.3
Date: Tue, 16 Sep 2025 11:55:02 +0000
Message-ID: <443404.patch.deb3c2a0526f@nixpkgs.nixlore.dev>
In-Reply-To: <443404@nixpkgs.nixlore.dev>
References: <443404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443404/commits/deb3c2a0526f6a381e41c679f868b9218fdd5dab
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.datagrip: 2025.2.2 -> 2025.2.3
jetbrains.dataspell: 2025.2 -> 2025.2.1
jetbrains.goland: 2025.2.0.1 -> 2025.2.1.2
jetbrains.mps: 2025.1 -> 2025.2
jetbrains.pycharm-community: 2025.2.1 -> 2025.2.1.1
jetbrains.pycharm-professional: 2025.2.1 -> 2025.2.1.1
jetbrains.rider: 2025.2.0.1 -> 2025.2.1
jetbrains.ruby-mine: 2025.2 -> 2025.2.1
---
 .../editors/jetbrains/bin/versions.json       | 256 +++++++++---------
 1 file changed, 128 insertions(+), 128 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 6f0b593c3cc2..f149c9f7ef14 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,18 +19,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "59c793fabaa3ae6563c3118939c069f8baddb1bab489bccd7acddd0cf17de107",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2.tar.gz",
-      "build_number": "252.25557.34"
+      "version": "2025.2.3",
+      "sha256": "7cac5ce1fc16ee3e7500a675ebf235e3285d6e87c0d61e8370e847f3a48528a7",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3.tar.gz",
+      "build_number": "252.26199.73"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "fd37e488b990e3e395a12c3ebbdb2b4df87c58eb9bb6c82fd38a0322b5c2fb2b",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.tar.gz",
-      "build_number": "252.23892.514"
+      "version": "2025.2.1",
+      "sha256": "ea3d1a3539b93850326b0126e32b5d6d02b9530ee86dc0b079877967464316f6",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2.1.tar.gz",
+      "build_number": "252.26199.84"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -43,10 +43,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "6a835b97bfa86938b45c902f3aad8b3c9c5265840473404c1d664149b0bd7434",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1.tar.gz",
-      "build_number": "252.23892.530"
+      "version": "2025.2.1.2",
+      "sha256": "66cb93202b9c4bc34688838a8c39e0d0ed876d01ca651d9f2b0d455139b27169",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2.tar.gz",
+      "build_number": "252.25557.189"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -67,10 +67,10 @@
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2025.1",
-      "sha256": "0b6d8c0964dc18785437c14bd2ac7e000e07e39865680227d201cd9cad0ff8a8",
-      "url": "https://download.jetbrains.com/mps/2025.1/MPS-2025.1.tar.gz",
-      "build_number": "251.23774.423"
+      "version": "2025.2",
+      "sha256": "619bfe35ee4f922582e9ebb12ff11b0374eddffa570f7f9abe480f50226b5788",
+      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.tar.gz",
+      "build_number": "252.23892.529"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
@@ -84,34 +84,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "fda3fef97cbc6591cee64fdc7e48bb7a5634be63e527293cd5146537dc562493",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.tar.gz",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "3397ebebc3531eca4c6b866e8223a5d53c04794dd847f2bbd7218c2b5d1b9a24",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1.tar.gz",
+      "build_number": "252.25557.178"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "2d62753a2c77dcc268593c28fb965bed6e6e6e89f9739c54e21b01024f91a2c0",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.tar.gz",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "280da5efe11f17d86e5173fe0cf05af4704b9c858f1c9c2fea6de6b2071ada83",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1.tar.gz",
+      "build_number": "252.25557.178"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "6564e426e74e760409c39c475cbb3d2d39265574346e1387b7f359d3fcad85fd",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1.tar.gz",
-      "build_number": "252.23892.537"
+      "version": "2025.2.1",
+      "sha256": "bdccdc837ab6683082bef1ab76b7699ee3ed44ec6fe037db5be7161837ca0701",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1.tar.gz",
+      "build_number": "252.25557.182"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "2a9c2a4b4ed222bdf0038553f46424f8bea1a2ebe6542c764d9586d82351381d",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.tar.gz",
-      "build_number": "252.23892.415"
+      "version": "2025.2.1",
+      "sha256": "fbed517b4c60623c04b045dd6cfff08105783a56dd1b831b164a72aa2ead6a38",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1.tar.gz",
+      "build_number": "252.25557.135"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -158,18 +158,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.2.2",
-      "sha256": "cb5a8e32343f56bb33721edb8488d74198a5a9b738610a0ed97c0e0a636910fe",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2-aarch64.tar.gz",
-      "build_number": "252.25557.34"
+      "version": "2025.2.3",
+      "sha256": "33caa8e0fb4c76e2704bc2457d0b87209f53861517bb43a1c675811b0703a773",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3-aarch64.tar.gz",
+      "build_number": "252.26199.73"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "3c4261682f54a283ce693315dde5f2a472fec91887cf37b8c6b87c73ce245d2c",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.514"
+      "version": "2025.2.1",
+      "sha256": "5568a7fb516694b4b2434454192f7525b8699e7852bda3caaba684ae455dc788",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.26199.84"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -182,10 +182,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "377439d9cae41631624c848c61fcb91f1034c6997582346388d8d9f806b6e72f",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1-aarch64.tar.gz",
-      "build_number": "252.23892.530"
+      "version": "2025.2.1.2",
+      "sha256": "c8059924c4e92756905114c6e6806c59d070b332c87bc966237474363f212876",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2-aarch64.tar.gz",
+      "build_number": "252.25557.189"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -206,10 +206,10 @@
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2025.1",
-      "sha256": "0b6d8c0964dc18785437c14bd2ac7e000e07e39865680227d201cd9cad0ff8a8",
-      "url": "https://download.jetbrains.com/mps/2025.1/MPS-2025.1.tar.gz",
-      "build_number": "251.23774.423"
+      "version": "2025.2",
+      "sha256": "619bfe35ee4f922582e9ebb12ff11b0374eddffa570f7f9abe480f50226b5788",
+      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.tar.gz",
+      "build_number": "252.23892.529"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
@@ -223,34 +223,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "6d078405b94e984a4306c81c1ce73a8e95b3bcead176ee8f830ee9928d8e5df5",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "f501a424c1554fb529bc3de3ce7ce49587ef419ebfd85d8ec12ddb5eaf291022",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1-aarch64.tar.gz",
+      "build_number": "252.25557.178"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "39400c3134a74ae653df31e9dae3b464d9bb6970110e9028e81d22175c40f407",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "97a359d900e4010a1d1ca57a9ae9f496f16bb377798d8fe0ffbfb071bbbc191c",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1-aarch64.tar.gz",
+      "build_number": "252.25557.178"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "a6dcbd1e824cdd8aeb537ea40325350e997f6768305eb65b6d8be138954f32b8",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1-aarch64.tar.gz",
-      "build_number": "252.23892.537"
+      "version": "2025.2.1",
+      "sha256": "14c5cc877b213d7da53eea0585c1ebd13c5f43316a39ed9e6a1a745246fe42cb",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.182"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "2e657e0fc3458a4bef226fba0ed48f5a5997794efae5b0dc7dc6237e258b8fd9",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.415"
+      "version": "2025.2.1",
+      "sha256": "2dc93b1eb3d40eea193eb313632f13440fa34add912a1ab0ad201349811bbcb8",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.135"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -297,18 +297,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.2.2",
-      "sha256": "7e3993f6fbf4254e81ce7b19fd173ac6a3f93a7d60b4d897f3fd73136ff7dc2e",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2.dmg",
-      "build_number": "252.25557.34"
+      "version": "2025.2.3",
+      "sha256": "3b14fce3bef29338a4d369e0236f0972cec18cfa1e32563d37cb10bafa782226",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3.dmg",
+      "build_number": "252.26199.73"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "36bd810a0ab4fab0edcc135ef472a731f55c25af80d40b1e6d36a833302d525c",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.dmg",
-      "build_number": "252.23892.514"
+      "version": "2025.2.1",
+      "sha256": "f02bbae2d0f33b46cd5c7c2d21600851aa58b15665739df7bdcb4c333d12cda0",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2.1.dmg",
+      "build_number": "252.26199.84"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -321,10 +321,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "67056fa41a9e72b0d0a268f648d3dae6ba0304beae8883cf97bf95ab875195cd",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1.dmg",
-      "build_number": "252.23892.530"
+      "version": "2025.2.1.2",
+      "sha256": "e3c8195cbf54ac77d6f715b1d6ed3c91f3b5288c0bdd67b254ebb938019e4271",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2.dmg",
+      "build_number": "252.25557.189"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -345,10 +345,10 @@
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
-      "version": "2025.1",
-      "sha256": "1ddae8569c8a96beeb5e85d20f1eed9115ace532a1154b5624f526cb49ddeaa8",
-      "url": "https://download.jetbrains.com/mps/2025.1/MPS-2025.1-macos.dmg",
-      "build_number": "251.23774.423"
+      "version": "2025.2",
+      "sha256": "7fd49bfac7e9150e2827d7c6b9f1ad24405963b50efa948492e3ec3202b0ac84",
+      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2-macos.dmg",
+      "build_number": "252.23892.529"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
@@ -362,34 +362,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "34399746d564baf5c15a7e4be8e37c4146de7e27efe965afba1344d3aaceae2a",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.dmg",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "651d1c0a264e9a4fc8c7e134d42ece4a15fd444cd74424a9ed054659e5346db7",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1.dmg",
+      "build_number": "252.25557.178"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "52b9c5b8b6fc8cf6a460e5a57c231f052c690e0b5a10f566ab9f380460daff4f",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.dmg",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "6d90ba78686a32fdd38a1cc13e06462f6be3490b6611d8c05e6092483161a74b",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1.dmg",
+      "build_number": "252.25557.178"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "88e356f3d6c862c77368a9c034f3a895560f468b79f45af87daa410b5737f451",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1.dmg",
-      "build_number": "252.23892.537"
+      "version": "2025.2.1",
+      "sha256": "37feeae3929be95bd6f405c6d5760af7d2e43bff55e03a4256c1232b61714809",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1.dmg",
+      "build_number": "252.25557.182"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "b3a959fd9b08d9f21db1d1970f3786705090f334bd05e108cb6206be9d6e753a",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.dmg",
-      "build_number": "252.23892.415"
+      "version": "2025.2.1",
+      "sha256": "389d7e790bc745126e838191d14984acaf7f3beae4ef7d669c0fed1219b8a8e6",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1.dmg",
+      "build_number": "252.25557.135"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
@@ -436,18 +436,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.2.2",
-      "sha256": "eec04b3602062cf5dd6be20b0c77ce4a384c0727bd43403d1eb9646b268439f6",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2-aarch64.dmg",
-      "build_number": "252.25557.34"
+      "version": "2025.2.3",
+      "sha256": "cfe4b7f9e9ede9fa15c0e0ce16e98ba3595051b5da1510c0085f89ff7bcbdf50",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.3-aarch64.dmg",
+      "build_number": "252.26199.73"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "484c6889a929c3ec572711164600ad93c927b57a3487636d672db77a1e9483f5",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2-aarch64.dmg",
-      "build_number": "252.23892.514"
+      "version": "2025.2.1",
+      "sha256": "819e671e9928b7e7e5c46bd51d94464a79972ceb85e8d0922306120c6f87959a",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2.1-aarch64.dmg",
+      "build_number": "252.26199.84"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -460,10 +460,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "e35b7f2ec7e63c0c348e172ddf10410ff108189c4a4a1e4dcfc75c757908b12b",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1-aarch64.dmg",
-      "build_number": "252.23892.530"
+      "version": "2025.2.1.2",
+      "sha256": "2c174e4fbd1485f3e402b9e0b693d196b8e38bc7b7bba2c33896391181c92940",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.1.2-aarch64.dmg",
+      "build_number": "252.25557.189"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -484,10 +484,10 @@
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
-      "version": "2025.1",
-      "url": "https://download.jetbrains.com/mps/2025.1/MPS-2025.1-macos-aarch64.dmg",
-      "sha256": "cb2aaa6311252a655ef55f813d3dff78890c2a10cf0aeff885018c316390486b",
-      "build_number": "251.23774.423"
+      "version": "2025.2",
+      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2-macos-aarch64.dmg",
+      "sha256": "5f1822a639b199ec3c2ca7f2352277bfc1727e4e46976bdab71fabf7fe62a280",
+      "build_number": "252.23892.529"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
@@ -501,34 +501,34 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "01a969ec274754d93e4a85b5033cd1ebc368ce3a2d664753744ebfd6d8e1d8cf",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "1afba23b5cc19e42b56bcd35ddb173a9e47c643cb27d9f70aa7dccd3675a9082",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.1-aarch64.dmg",
+      "build_number": "252.25557.178"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "eeb571d345eb52af2ed92e7217aa5b9469e5d9074b7a98c23a227bedf54ab834",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1-aarch64.dmg",
-      "build_number": "252.25557.130"
+      "version": "2025.2.1.1",
+      "sha256": "cf54ed7c544f5e21bd563da68725431235ea7b91bebad0ce3c5eecabfd6be0bc",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.1-aarch64.dmg",
+      "build_number": "252.25557.178"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "4c618255221b8569f04fd6e4ad6050ba2288d2aba13f5f10a12063638ef166ee",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1-aarch64.dmg",
-      "build_number": "252.23892.537"
+      "version": "2025.2.1",
+      "sha256": "80f3f99311e8f225a6475b81dab014b13dd1782a59c6dc8abe5e5d3e614489b3",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.182"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "770651a99845dcf8f31ddab0a99e4c74df19a5adb1cfb776c7cf178ac2b8067e",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2-aarch64.dmg",
-      "build_number": "252.23892.415"
+      "version": "2025.2.1",
+      "sha256": "27c6648ec738e29bdd22fab0ed46a321ed6c8354348cb39ac3ae863c4ffe4c78",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.135"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
