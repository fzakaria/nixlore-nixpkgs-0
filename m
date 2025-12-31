From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] jetbrains: 2025.2.1 -> 2025.3.2
Date: Wed, 31 Dec 2025 10:33:28 +0000
Message-ID: <475552.patch.de3e3aaa7ed1@nixpkgs.nixlore.dev>
In-Reply-To: <475552@nixpkgs.nixlore.dev>
References: <475552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475552/commits/de3e3aaa7ed16179024c58d9675c84a3a0e1f49f
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.2.5 -> 2025.3.1
jetbrains.datagrip: 2025.3 -> 2025.3.2
jetbrains.dataspell: 2025.2.3 -> 2025.3.1
jetbrains.gateway: 2025.2.5 -> 2025.3
jetbrains.goland: 2025.2.5 -> 2025.3
jetbrains.idea: 2025.2.5 -> 2025.3.1
jetbrains.mps: 2025.2.1 -> 2025.3
jetbrains.phpstorm: 2025.2.5 -> 2025.3.1
jetbrains.pycharm: 2025.2.5 -> 2025.3.1
jetbrains.rider: 2025.3.0.3 -> 2025.3.1
jetbrains.ruby-mine: 2025.2.5 -> 2025.3.1
jetbrains.rust-rover: 2025.2.5 -> 2025.3.1
jetbrains.webstorm: 2025.2.5 -> 2025.3.1

(cherry picked from commit 53e910249bca0856b71b1436840842f7a9874966)
---
 .../editors/jetbrains/bin/versions.json       | 416 +++++++++---------
 1 file changed, 208 insertions(+), 208 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 105dec49dd4e..2b6b1ee2f6e4 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,42 +11,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "91474a3c35a9b3d50f43f0549098317b65aa881f2f80c3345f8dee7587d31f9e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.5.tar.gz",
-      "build_number": "252.28238.22"
+      "version": "2025.3.1",
+      "sha256": "44ae3da5358ba010a62d55ab412b72f364c5dcd2c2dcd2004ae34b7463807bbd",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1.tar.gz",
+      "build_number": "253.29346.141"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.3",
-      "sha256": "010ad3a676cfe984e7498d1eb4f84686d7a110acbde4f9d288f53967255340e6",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.tar.gz",
-      "build_number": "253.28294.259"
+      "version": "2025.3.2",
+      "sha256": "cb6ed6475d21eb8d30754131bd24003c114096bfa84ffccf334dc11cf8ac60cc",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2.tar.gz",
+      "build_number": "253.29346.170"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2025.2.3",
-      "sha256": "1e4bc499da1ce8c63e8a4526159c20ef8a797315dc6d3ab4c8eb109f323faba6",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3.tar.gz",
-      "build_number": "252.27397.129"
+      "version": "2025.3.1",
+      "sha256": "37f13426ce4f5d859d7db246f2328ccbad61adf361d43c784cb6932af6644c28",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1.tar.gz",
+      "build_number": "253.29346.157"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "5a84a4dbc5fc1aa03fa1bf142e1eae51e265f6d17ec38c50932b83e629a4366c",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.5.tar.gz",
-      "build_number": "252.28238.6"
+      "version": "2025.3",
+      "sha256": "90c8a54f619245a5435c343f94f39595ab59cd3cbada569e2b1e28bcacdbcb4a",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.tar.gz",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "7b748b7f5af267e8bd4d90d44bbeea8cb58b262115d884d2cd567af8d9d753c1",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.5.tar.gz",
-      "build_number": "252.28238.32"
+      "version": "2025.3",
+      "sha256": "6151856286ea546eb8af9aeb025772cee6bd57134f45494a818e8da20a8691c6",
+      "url": "https://download.jetbrains.com/go/goland-2025.3.tar.gz",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -59,26 +59,26 @@
     "idea": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "dc92cd3850ba256d2cb1c9d884f9579f613f6fa747f628361458d21f66687393",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.5.tar.gz",
-      "build_number": "252.28238.7"
+      "version": "2025.3.1",
+      "sha256": "21e1b90b5ec684767a03498ba424ef3f9acc5dbf759cceefd5edd474f043ad6c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1.tar.gz",
+      "build_number": "253.29346.138"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "cfbe530d0385cf3e9ccc2f18f43db25525e0024abdbcd3203bd66fb77fc6f3b4",
-      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.1.tar.gz",
-      "build_number": "252.26199.587"
+      "version": "2025.3",
+      "sha256": "c4023e52b4e17824d61d2768238619be14e5ae5735db533e3951647f377b6b79",
+      "url": "https://download.jetbrains.com/mps/2025.3/MPS-2025.3.tar.gz",
+      "build_number": "253.28294.432"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "4f102bb85add2527e46695f3b866c0e315423e19bc45e0adb0de0fe577a1efe6",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.5.tar.gz",
-      "build_number": "252.28238.9",
+      "version": "2025.3.1",
+      "sha256": "fd8937ab6b79605cefc9917ffe6a08e05a6b7cc0256fa2178623d24ec322fa29",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1.tar.gz",
+      "build_number": "253.29346.151",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -92,42 +92,42 @@
     "pycharm": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "b1e47419e5844c38e7a7a9be9e5260c75cea6aa8423f2584dc1727f792d5feb4",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.2.5.tar.gz",
-      "build_number": "252.28238.29"
+      "version": "2025.3.1",
+      "sha256": "933fd42d7cc2a76ad4ba23f9112294e4df013fa4c3362435a1e3368051c07391",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.3.1.tar.gz",
+      "build_number": "253.29346.142"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.3.0.3",
-      "sha256": "f09d5e060df110316e8abdedc397e6475e5d46d3f99b422d06de69f6e7025dbc",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.3.tar.gz",
-      "build_number": "253.28294.237"
+      "version": "2025.3.1",
+      "sha256": "ba840f7c48da7f118cf57aa8c22df30120d16f175fbce3bec6a65590ed87f2e8",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1.tar.gz",
+      "build_number": "253.29346.144"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "9d42262fa938e072a83828bd643c6d702b07e4a45c095315500a2a60d7bb805c",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.5.tar.gz",
-      "build_number": "252.28238.3"
+      "version": "2025.3.1",
+      "sha256": "e9eb2011ca2d5694c58c011690bf544d026e3a7c1c0c8de9bb37a18fa0cf8118",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1.tar.gz",
+      "build_number": "253.29346.140"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "01ec30397ec61ac6dcb66cb037ea69b2be8a7e079020e50513f2e1e102ccfc84",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.5.tar.gz",
-      "build_number": "252.28238.28"
+      "version": "2025.3.1",
+      "sha256": "5a1b34e10a1c59eee30694236baa8233c7787580769381be01b4ccb09618ec89",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1.tar.gz",
+      "build_number": "253.29346.139"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "535167a94350f355e8d4b63624df25c9eca58e5f570df596c7ca8ab630f3c485",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.5.tar.gz",
-      "build_number": "252.28238.10"
+      "version": "2025.3.1",
+      "sha256": "08a851d216b741c49ebb6846e178fb823d329fe7b9824a2134b68c8fd25ba2ae",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1.tar.gz",
+      "build_number": "253.29346.143"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,42 +150,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "bff9d778fdfa41dc69019f05b01a9f242caa4406432f63b9d599799790f62655",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.22"
+      "version": "2025.3.1",
+      "sha256": "b96c38c3d2f7ff7b988d75c970fd0e90363e09b8273106defc9ae3defa868ed7",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.141"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.3",
-      "sha256": "52a2e70f8903ee70ceb7fd45216f5d3ac35718ba066b30cb084c6bcacf9a5098",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3-aarch64.tar.gz",
-      "build_number": "253.28294.259"
+      "version": "2025.3.2",
+      "sha256": "1a6feb3aa255dace332cc18b868593181b6ea62c3d9f0d36f90032ca0517d068",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2-aarch64.tar.gz",
+      "build_number": "253.29346.170"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2025.2.3",
-      "sha256": "4bebb406617b4179791d4b6560dc50355760773ef37f6ce9f27bd0d1fd638750",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3-aarch64.tar.gz",
-      "build_number": "252.27397.129"
+      "version": "2025.3.1",
+      "sha256": "40afd38cc704cdff2be89b9f0d67bdbcb1699d7b37b25d34d44d2d52ef6a46d3",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.157"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "62cb3723786e66aec656561cc37f31bf232346be303184e3e73018e85b252430",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.6"
+      "version": "2025.3",
+      "sha256": "204ed3f7262877d0a46aaf30c5bafb7216b4e9736bebee71425c993c18486af8",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "c9bdfe1a106c470ee335d779ab59f61898098d4769dac8c2975113dba6d8dcf5",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.32"
+      "version": "2025.3",
+      "sha256": "c530dd4bcc7a075a040b64859ecb34142c8fc0399625c5a13ae2d7a8f5974340",
+      "url": "https://download.jetbrains.com/go/goland-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -198,26 +198,26 @@
     "idea": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "6203b9dbc2461abc59604a7fb319d8e06948b2886489ae03499e98f4c1a0a57c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.7"
+      "version": "2025.3.1",
+      "sha256": "095711329d1e9c14641ba426e652d4dbd3885b27c9a046e44725ae677491e8c3",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.138"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "cfbe530d0385cf3e9ccc2f18f43db25525e0024abdbcd3203bd66fb77fc6f3b4",
-      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.1.tar.gz",
-      "build_number": "252.26199.587"
+      "version": "2025.3",
+      "sha256": "c4023e52b4e17824d61d2768238619be14e5ae5735db533e3951647f377b6b79",
+      "url": "https://download.jetbrains.com/mps/2025.3/MPS-2025.3.tar.gz",
+      "build_number": "253.28294.432"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "9dbf2ef4f69039f82ed1c4f279a22d5e1cb88051bcf5670e7c4d5bf0263295e9",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.9",
+      "version": "2025.3.1",
+      "sha256": "7648667f85b4c45928b04d4c26f22882a8aa65a787a64fa2f7affe51a1bc2a61",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.151",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -231,42 +231,42 @@
     "pycharm": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "7037672c6913f643ec4979ca5f16791588e001ffd39f830d874587f79e358be2",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.29"
+      "version": "2025.3.1",
+      "sha256": "2b6f5a430132773ea7caf3046f7763ea7a031dbfab6e1be72bdc86f3cc7a758b",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.142"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.3.0.3",
-      "sha256": "eb3727a2c4159e185b839b0ee0c2ee7383d4bc5a8ef3c1f41dbd59ae7cb705d6",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.3-aarch64.tar.gz",
-      "build_number": "253.28294.237"
+      "version": "2025.3.1",
+      "sha256": "19080fcdc48fa0f743ed60927b71975a3c478b805296161cfd8a0aa2c04c8f52",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.144"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "1dd8720dbb32a9ae6ed9856834baf5242aa8296ed179fee3e5b7be432f993155",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.3"
+      "version": "2025.3.1",
+      "sha256": "bf603c6a1ba1e618afdb70589648447cfce53b4daa7a0cc68073c1b77e727d55",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.140"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "8e424e01a38faebbfd7fa36cdae51e233551f921a666e36a0a0a6a04e686fa0a",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.28"
+      "version": "2025.3.1",
+      "sha256": "fb0f81c9d2a2a604718484954b261a642be9ed6f51de98fcdc6cedb32b0a4c9e",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.139"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.5",
-      "sha256": "d4a474c7434878906ed9d3c92572ac61c6fe8eb7dc48653677e2ead1785f4551",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.5-aarch64.tar.gz",
-      "build_number": "252.28238.10"
+      "version": "2025.3.1",
+      "sha256": "fd8bb3ee70c549165d9102437bca03e857fc147281c1d7382249d4690c31dd87",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1-aarch64.tar.gz",
+      "build_number": "253.29346.143"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,42 +289,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "234b93f26fbb411393dbfd7d1084ff8e8d35b745778d4b9ed1ecba670dafe0fb",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.5.dmg",
-      "build_number": "252.28238.22"
+      "version": "2025.3.1",
+      "sha256": "9a8174c9229f9c86f86da1a8e2bdab52ffb369ea0781b57eb245703ebc8307e2",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1.dmg",
+      "build_number": "253.29346.141"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.3",
-      "sha256": "4a92e083ddc6edb7ff1639705d6bd3cf8d47d960659a9aa71e19b95fafad8d07",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.dmg",
-      "build_number": "253.28294.259"
+      "version": "2025.3.2",
+      "sha256": "0383a0a4f2fde583b62ea7d342e5718b0fa306fc8349541c75bec5ae841fb4fc",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2.dmg",
+      "build_number": "253.29346.170"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2025.2.3",
-      "sha256": "7d1a60c4367a1e1bd43aec494177c4c30744cb5bf904a3c71d2a3d13439a7b12",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3.dmg",
-      "build_number": "252.27397.129"
+      "version": "2025.3.1",
+      "sha256": "388d956dd6243697a162c062c76b2fee4098f4f3405badb07a69ce6df7de6017",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1.dmg",
+      "build_number": "253.29346.157"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "a0a4314c5f08331a82420580bf3e26df19b52573cda3ecac354d8ac49caf191d",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.5.dmg",
-      "build_number": "252.28238.6"
+      "version": "2025.3",
+      "sha256": "282fd7f302d95adeed022f8d6c679d3292778f96205394af52dd090f6201f338",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.dmg",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "b900b868b748b78c01c5da949e8bcc0df277caa2e3efcc50898641aadaf485f2",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.5.dmg",
-      "build_number": "252.28238.32"
+      "version": "2025.3",
+      "sha256": "e1df4f10b158c7788736559666244e994500a40db5b08661e2691357d269dbf4",
+      "url": "https://download.jetbrains.com/go/goland-2025.3.dmg",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -337,26 +337,26 @@
     "idea": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "c0d6731d60bdcdaaea5c0474c296e39cc336f424da872c6ed022e8f139d779ee",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.5.dmg",
-      "build_number": "252.28238.7"
+      "version": "2025.3.1",
+      "sha256": "adf5af3839e07ba6387bf0eca94df2f44c829023a1898170eacbc5cbafce0393",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1.dmg",
+      "build_number": "253.29346.138"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
-      "version": "2025.2.1",
-      "sha256": "e0b2644918ffe76b10001fc7904a58b2ec88cda2d317b10508d3bac784a490b2",
-      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.1-macos.dmg",
-      "build_number": "252.26199.587"
+      "version": "2025.3",
+      "sha256": "c216008ca905efd9ab9271df9599ef38ecb66cba2c61482e7a56434ae3eddee6",
+      "url": "https://download.jetbrains.com/mps/2025.3/MPS-2025.3-macos.dmg",
+      "build_number": "253.28294.432"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "2a765be05bd2176899297ba0599735c2a13d1065e9d65895a6ead7ed850f0254",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.5.dmg",
-      "build_number": "252.28238.9",
+      "version": "2025.3.1",
+      "sha256": "11988bcee5d94b271ea67aeacd3e836029595a6cfebfec2659565fc18a4ad2d1",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1.dmg",
+      "build_number": "253.29346.151",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -370,42 +370,42 @@
     "pycharm": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "00eccdeb39bd8eeaed1b98ad99f542fbc3851389f9e7d19355d05dfd979eb669",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.2.5.dmg",
-      "build_number": "252.28238.29"
+      "version": "2025.3.1",
+      "sha256": "586c9eed67da609fc1e565a8bfc36eb155b23e5483d5dc6e9dcf8b5540f47fa5",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.3.1.dmg",
+      "build_number": "253.29346.142"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.3.0.3",
-      "sha256": "e8261d30d549f1809228c84e4b31d2cae337cb7bc35cd6da4e0f801e4d2f52db",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.3.dmg",
-      "build_number": "253.28294.237"
+      "version": "2025.3.1",
+      "sha256": "addd816dbdf130e2ef5e7dc184d7a8087f8bfbf6eba4e32ead2452069a49607d",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1.dmg",
+      "build_number": "253.29346.144"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "7dedc215b849194f8814380a4e622e117346fb52fc3f102bfa53332d33c9433b",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.5.dmg",
-      "build_number": "252.28238.3"
+      "version": "2025.3.1",
+      "sha256": "4fce84983a6ace16d8479150b765280250a260b3d24fb37258d114000c6c1115",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1.dmg",
+      "build_number": "253.29346.140"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "1f149d98d41b3929e3e920d5465eaa9963312d93f106d8821d0c51721ae2609c",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.5.dmg",
-      "build_number": "252.28238.28"
+      "version": "2025.3.1",
+      "sha256": "3899875452a5182db93b132c00dbc84394ffb637430b97f2390be8abb0412537",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1.dmg",
+      "build_number": "253.29346.139"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.2.5",
-      "sha256": "1f3779bf695758e830126a95734360bd640794ec278c250fad9a71969de4ee39",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.5.dmg",
-      "build_number": "252.28238.10"
+      "version": "2025.3.1",
+      "sha256": "a6cb906562f95b37e9c1e34c9bd9561dea653a726c95d02bfa957acbe909b88d",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1.dmg",
+      "build_number": "253.29346.143"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,42 +428,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "b0496540a133c82c64ac959f1d4542fe331bd63403fd230e23adf4bc957c84af",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.22"
+      "version": "2025.3.1",
+      "sha256": "11cae8aeb43d1870d96980f1d927ff545fabed989f3bf4e7327911b441e149f1",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.141"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.3",
-      "sha256": "16a5df01852648a82082fb667bbed6fcb43e15ef9a91e35a0be422dd37d07180",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3-aarch64.dmg",
-      "build_number": "253.28294.259"
+      "version": "2025.3.2",
+      "sha256": "a7224548dc9da3863727b0c11cef9d613fd951d16baa016ca1407c56a9ec6964",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.2-aarch64.dmg",
+      "build_number": "253.29346.170"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2025.2.3",
-      "sha256": "ad8a2d8403c7d44f66d0905ab6d28a3e888e78b9cc140725e7ca744257c6ce58",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3-aarch64.dmg",
-      "build_number": "252.27397.129"
+      "version": "2025.3.1",
+      "sha256": "fe0d8ef15e6e36af0ea4361bd474f204ee5c307ef90af8ec833976a1dae5a5a3",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.157"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "af0a82a46ecad837ee6c86d97623e58d377eed7d5ee56c7af5765071e0b0c12e",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.6"
+      "version": "2025.3",
+      "sha256": "b10cabda93c88d27bcc135a44a1fd98fe60fe8305606d6e75a0d5b736f0df274",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.dmg",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "91faea3e0aff80e16a27cacaec1c39ef13eac2b3da1b0f0aa1af667be96f4c78",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.32"
+      "version": "2025.3",
+      "sha256": "d4ee20b5c3df6151d366d6cc9b06b915499ff0c1eb1184aab53a01078908ec89",
+      "url": "https://download.jetbrains.com/go/goland-2025.3-aarch64.dmg",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -476,26 +476,26 @@
     "idea": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "6ec8cf520556c75e91a3cae1c54f464dee3609c4d7efef3bb307b129c7d9cb63",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.7"
+      "version": "2025.3.1",
+      "sha256": "2137863cc3a5f4acd25ba38a82e004e935d3a94fa566f8e3851d6b8a8ac12777",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.138"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
-      "version": "2025.2.1",
-      "url": "https://download.jetbrains.com/mps/2025.2/MPS-2025.2.1-macos-aarch64.dmg",
-      "sha256": "d409c82b06cab622dc469d6929e291e40b81b21e1e4b784833d07eb7697f5f61",
-      "build_number": "252.26199.587"
+      "version": "2025.3",
+      "url": "https://download.jetbrains.com/mps/2025.3/MPS-2025.3-macos-aarch64.dmg",
+      "sha256": "dc79c41ce851448f4862306173914eee1e63e230410ed65356498efd2d5f0444",
+      "build_number": "253.28294.432"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "8320ce229c03277f53a836bc19b796e9241bb00e3e40d4f048290baa27aa9a90",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.9",
+      "version": "2025.3.1",
+      "sha256": "0453e0a6ee86c3cbf97b8c48f2826751d8085bf8211b541a04752621c5af16bc",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.151",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -509,42 +509,42 @@
     "pycharm": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "71da1283259bc59897e5bb43c6c3771a72d026419ed4d79192889ea3885ac0de",
-      "url": "https://download.jetbrains.com/python/pycharm-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.29"
+      "version": "2025.3.1",
+      "sha256": "ec8e97856f00da902020c72b0f079cc10983de6bb4438292ea5faa1e5b0cb935",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.142"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.3.0.3",
-      "sha256": "ff03408013ce86ffd437204d635401a4ca673ee15596e3d93cd9c69e63e7e7c3",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.3-aarch64.dmg",
-      "build_number": "253.28294.237"
+      "version": "2025.3.1",
+      "sha256": "d7080323412900f5d37270233e5a4c773011c6853d6031ce1f5e635c77511426",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.144"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "8527cb286ea5d9cd612538cb55354dc689b7f7fe5ec0b81a8f1a4a2279e94351",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.3"
+      "version": "2025.3.1",
+      "sha256": "67f1aa674b90ec54ba21f3523ad940218f979befd7429e38ad822bc8146d16a4",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.140"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "7927f48c24ff1e9b235f3f6bbcd74fb1fad907035146a04c55ef62ccdf90c087",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.28"
+      "version": "2025.3.1",
+      "sha256": "103a12ed1c37b6b38cff5d637e7dc7b8dcc78f5c576ba38b8f862c6ba3647d52",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.139"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.2.5",
-      "sha256": "729d519244a4be15add4b0963ebf84fb9c3f3f2f7d1eab3ad925ef79fe359773",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.5-aarch64.dmg",
-      "build_number": "252.28238.10"
+      "version": "2025.3.1",
+      "sha256": "1c21990cee2bbbffdd8f6c90e8071bc03ec7fe5a3662e51931c15222d4b7ccb2",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.1-aarch64.dmg",
+      "build_number": "253.29346.143"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
