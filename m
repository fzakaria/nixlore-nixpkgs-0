From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rke2_1_34: 1.34.11+rke2r1 -> 1.34.13+rke2r1
Date: Wed, 18 Nov 2026 09:38:53 +0000
Message-ID: <589851.patch.33b5b0e64c0f@nixpkgs.nixlore.dev>
In-Reply-To: <589851@nixpkgs.nixlore.dev>
References: <589851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589851/commits/33b5b0e64c0f0682f828fad0676373185629ddc2
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.34.13%2Brke2r1

(cherry picked from commit 82695684c126fbf078d20a0730bc37f9a3b8e449)
---
 .../cluster/rke2/1_34/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_34/versions.nix |  18 +--
 2 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
index e6e254043045..1b7c924a4fbf 100644
--- a/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "bf01280d541d3b836a582313eac3d7657ea3d5102cbba829e153d9d73f68d9e1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "a4ea64d17371171d8fa0357b235ca475269b81c00b268d83ef514d0e277ae5c4"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "ad9f490fabd8686710221994f697a538f75c374d41198d8be4dddd2b8ab20964"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "f6bf5bc3cc3e3f339f30144fc777ae9941161ef466db2b18aae37946022e71e3"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "04a3b7c7d04597a892c693b46082220de96fe23c2ba08862ae99798aa3eaa68d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "a9ccb0de2bd35b3b7516f0c9c1e71fa14e814fa51e8c1e2bd0394d190cac2894"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "0b5f3c70a24377ebc395676ed13bb7dc258c545f2ab7bdba0d74ed150ad7a5f8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "281855e063a16b0c49c231519bb4a39c2ae0bd2b78a192e25d76a753d6dc7378"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "2a934cd0eb1e736628c30722a514ece6c9c66dbc4463ee3e00392acd9316db26"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "e1b5b82a3f69c22d98c86a84a4aff74150eb821f5094af49351f77341236cca3"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "4359b651bfdec8f3bcc01b351b33a55ff21f06b18a767366db6f3800d5750871"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "18728448092a4578358910a818ad10f9eb3c1f2e45abd1cdc301633c2d011ee6"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "21f22228f27848816c7f5fb21b078dfa842ac2e716a8310fb7a306218a8d79e4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "56a9d5581783a552475b40736a376e6bdbbbe5c92e0831c06b16efa26bb73253"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "fdb78292756a38d2136fa2be014d77f29b06d5ffbdfe8e379d9688614abf89e2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "47874793503c69566c1bc5029014aec986fc10f15a5d56c39f08eca625382f20"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "db9220609c897176878efe3aff65abc8b32a76ecaac5a80c1c7d61f8ec4f800d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "ad9e126afc4ea1a70a0067487fadd0e2773a46f00a1fce69f035369265be0fb4"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "3f3835bd55f7b02b4365c12b69902fb6943cde22014ed9c91ebfce4386d4d458"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "c861ffbeb26bff711385925ca683068e99d30868d4caedfdd40fd32d0f661c23"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "9ecf145d7ced82287354cab8313ee588bce98f81715eaf5e42c6fee1b1d40c0b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "25b5af5b7a5b027b18ba3045eeb529cc73089f102546a90e84c5d7c817b676b9"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "b97c53104b876a7494abd7108573000701766fc1ccfee779a47d021f879d349a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "f7865dfadbb7627d08cf503fd617db92d87e431cbebb77a47fcff526da180827"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "81945ab99e039dc5f78083b30ec79ad46503bf1897007cb297dc7dc72e0523d5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "dcc06a166c5d198fdc26ff97dcd13b0912d4e7e1c096653c9381a5da0104d7c7"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "7a07540b2fa9cefd87ab9d2598e78ef7a7b8a2aa8e12dfb3bf34fa7aa7eedcbf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "dc6aa466cc9976b0643541f5f5e2ca27aa9e2426d8b19822b34a8709ffdeb973"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "d52a0baaa2fad9ea031b6a55231167a1cee0135df0d9e7ec456fcdd571db45b4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "0c089f67d47b7b9172362970d5fe1e1c186200b63e6d67eb77eec153e89c940d"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "276d52eb5d612558fb796d07a78d6a5acd994335be4c5273adc1b1e010feb5bd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "e6092628e7f7a3ef8e24169f0fadc57d67665406ed1f707f1e9b8f9914ec9361"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "55b6af3347987a16d592b814790724c869663ec015088bc8aaaecc3732ee592e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "d2068576c1ea7a417a37ed95197312460687a71e221998f35c47ae0916d0418c"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "8205dd4dc70b3f2fdb34f4e92c9c46b76ba33ab0953f3852518ee805fdbca905"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "15ae6906a8177b8b7829edf35f228fa5791e2993941d3335a59bb4ce985ea6fb"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "622a1e28901cef95718863eb497c437ce1b77d83b94b2e73c4e6592eccae7dd9"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "d833c1d1e13063b25c3d0013a653b1f137b4a020fd97ccfa5519d251f158c69c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "b72890e493a00eec15f2f041ac9285bd29a46f6fabb194e482f374202f3ebd1e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "bae4b38c12c41968c678f711e0c83d6c258eff1f51cc9ee67a39842aeb24e0e1"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "74a4b8fda0882d61859eb6fb0a4783f798f60d211e32dd2e4f75efc4fe8d805c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "bbc832972e546957577d704fdd02e65fa99ea37eec7821380868066b4c82cee3"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "e1f0f5a57dc055fd8f7d49e196dbcd5cb1054dc8015fd2cfd5bc6f9946340320"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "50ecfe8b121fd9d6797ab8190b15aef95294a9112ad272f7664a714330c6c274"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "3d034060ca80754c86ce34519682c5f6f69e28d5bdaedd81d33efbe714824142"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "51c9b9477baca3ca0f620f1c2a7e866aa592152ec84718bfd4b71e7ca224b266"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "884ad55eb6d4d068ee1de58889f17b2a151bf1c18791c67fad22d0a84f16015b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "769a0e53cd14764bf1432a83abf28d3635a80ec3b0b0262be9800187d82bde79"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "1e107e9b71db928d4328332aeaf9ed760e43960839fbdb2a90499fcf6dbec27e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "7ac040e8ad02dbd031b788dcb1e8a06d81f2ef8a7997887c08cbf5197f5ca86c"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "548d328ff86381c416dced6fad23f8ceb065d0eacc8815590bb84addf21cf377"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "898875e3f58ddb2de29be1aada3d3938b11e6e26974ff02fb9acb253cf578d79"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "ddd3887b811ded657376843714675a306b2036955d6106e996fd475a92a447ea"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "27b787006bf9e2c6c4eac877eea3b66ce10aad91202e118ca9c1f78442823fd4"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "18506df7d42dee9215adb3e116c59202578e6ef75809a4abc7b42753bc2c7a90"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "1fd5a10dd23fcf302692039f3adcc1aef6c5c56be3c4b62c2a85805a8fbc2861"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "2734dba5228db1b23c73efef73a7e6a762a3135547a173b769a2060cafb277a2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "b0f3ecd052cc37a52bcd87ba22cd5bc3da3c1328800b3171d1f656c1b8da260e"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "a4034ce89c2fa2dc0761db6453e063b4deb5b63ddade5a99c46a67a4c8e2402b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "f76ef9b12f506d69d26a62527a66fbab88e85f758292ff40cda3ae91d7a5517c"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "de2bcbe1cbe5c2e55f2c23961d3f55017db04a99fc03da294f0a4c18860d14c2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "159504ec178c580959e7e3bb4035c7cc6095a6d40da73f9d2ab9b59be54b74e3"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "7074a9bae6fb6b0fa39099a8e31fe8d97daddc1b677a9bbec62132ecc8a5cf7a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "ecc5b4b16d75c2f2c15b66ce4991e3625da8ca43a529f45a83c48f9f55ff36ee"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.34.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "f5a6fd0224a60693fa23cb917fed3d2c9e8ef80dfb3d18b23b70077c007e9ead"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.13%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "e51a16457c824e737ee2bb2cefe6699a70645679c69154312c38de7407513637"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
index 43600d4eee58..15f26e9b9fd7 100644
--- a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.34.11+rke2r1";
-  rke2Commit = "2506fee512985398ca0b50d875c3df73069763ce";
-  rke2TarballHash = "sha256-jrXi8KZmq+yGSKaVUUsZ+mNKzV1cSTOLPkPFye+OdpI=";
-  rke2VendorHash = "sha256-AYsoVlykxpyIeVpuXpEY4uKJ3NyzRlOdOiJJl22m8VA=";
-  k8sImageTag = "v1.34.11-rke2r1-build20260821";
-  etcdVersion = "v3.6.14-k3s1-build20260819";
+  rke2Version = "1.34.13+rke2r1";
+  rke2Commit = "5f4b3c5ba1c67b5aee95dbf055faecdb261872fb";
+  rke2TarballHash = "sha256-tFh5lewXdc0XJuO0AwCVjYO8hqO1kgFNby3TGfOeXl8=";
+  rke2VendorHash = "sha256-ydqVPQ+Pp6OCFWaCQ0de+IoV+udJ8fHgMtjElLlAmD8=";
+  k8sImageTag = "v1.34.13-rke2r1-build20261029";
+  etcdVersion = "v3.6.14-k3s3-build20261020";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.34.11-0.20260817193950-75826e8afefa-build20260820";
-  dockerizedVersion = "v1.34.11-rke2r1";
-  helmJobVersion = "v0.13.3-build20260820";
+  ccmVersion = "v1.34.13-0.20261016153036-a722e6511b81-build20261021";
+  dockerizedVersion = "v1.34.13-rke2r1";
+  helmJobVersion = "v0.13.3-build20261021";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
