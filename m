From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rke2_1_36: 1.36.4+rke2r1 -> 1.36.6+rke2r1
Date: Mon, 16 Nov 2026 12:20:42 +0000
Message-ID: <588988.patch.fd0316d02c5a@nixpkgs.nixlore.dev>
In-Reply-To: <588988@nixpkgs.nixlore.dev>
References: <588988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588988/commits/fd0316d02c5a7974e3c397d3fba4ee8e980a3514
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.36.6%2Brke2r1
---
 .../cluster/rke2/1_36/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_36/versions.nix |  18 +--
 2 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
index 7338ce3ce5a9..057ca9138cee 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "b06ffc2ed6d8d31c624900ddfde822f2c99dd763b95939689118fc7612c4464c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "517d85f71233250628aa5fac343cf800f86e56a9e0276bccd2750045e43dd816"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "62e8d4fd3f9710cdaa069fbf5ab9f7766265f8e016e2e64b549cff65226a236f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "84dcf2bf011f60778709397f82b2aa0840af7ef3a3c8d79d24f187024a38cb63"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "ed2fa4a995e3d0a0e27d088542fbf448ce985664e9eff7144fc65c33c5e81ccd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "c6fd7cf7c784cf5e841ea65f99b2d92eef9535be5e7fa5d25bfd6bcac7fea766"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "9acc7a3d9c8f1350ffcb640aa96146b9e5005a7d7d22e7d3b95071d5e3898556"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "a34f79b51b88d628ffb0c32a5b33208f446ebcd33cff62947d9a69de045011e6"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "cc15190ff288f5763c4f4e53f3acaa9296f93488d8d19cae7c7c7ad6c5869573"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "e31fcd893574e0e84b6040aacb8d04d3d1adcb7a52d6083dfb59bd9e2f4e8282"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "4359b651bfdec8f3bcc01b351b33a55ff21f06b18a767366db6f3800d5750871"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "40a09eb8460e27e79dc13247517445c9d94461ef5078ef9e4d7fe1f95aced8b0"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "73bcbdf50c5cb1abbc978a6abcd5769d5fcf0448aaf36bb808d3937213e85b08"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "c63a98e4c510cda25b5b333e3d6082100cee9bf62f0283915fac025d0038609b"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "fdb78292756a38d2136fa2be014d77f29b06d5ffbdfe8e379d9688614abf89e2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "fb9343b772f063c79240892a7b894bfb59eef1bb988a4249481e44b1ffaa0c94"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "a5757f746a1832e5bc9dcd7d9b169d74490999e16f2f3fef2c341d1ac0a941d7"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "6c76903f258b12bc0f322bcb029247ee49544b925170d320409401beeecd41bd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "04aa045621637a45bbbd4bc86b7aeafbf341ab04172801eb50a7d2e1914295be"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "d838b664df5087b7a42e32b0791e2ecf6d5842d8482197ebb07137ee8b84ff46"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "b09938073f8a4683dafdb09c03f9aef0e998c75a329660a351786a235c7629ba"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "4174ecb382950b90e9103d5b264876f5efae0f704ff2e927f36ed4412134c110"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "898496f2146cdc664b3656140ca23a87571c1c969b2323afedfaef02f28dae63"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "0b4e1047104090016494e2d908d5eac4726be5791ae2bf2ace34c0a7c1a865a4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "f29ef6c5e3ffea44022206441b70c5178ad4a0a2fef76e65702786cd52b91a70"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "8988a2eff587dd88b8eab86fe719703e9541a1f08d22771a94cbec446a13db86"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "58c153e94944039fc05b8e23de9e8f489df049519e55dd33e5790bf5ae19a217"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "1ca03103bba3e95a05d5a140688b82ce9881e45442266247c8c38cae65362558"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "db092e294073ad605ef4afa6dc4d03dfd598a2b8a149c389e468cff7fd6d8b1f"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "20f73e4bf666f5c5b6c935a818a1304583a5782027e2ec0b7c304fc909320597"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "ff198bb9d9a0a73d273cf185af30abd03dfd92d5b3b7feec47d7aa34fe0f5563"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "b4402c73e9bf743c1f3bb7542f0c3829c1da03278f2723ee857a835a9f52ff4d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "d9c6c809096dcba6faf7224cf12ac359787215b0798dfa1e41baf274bfe2f38e"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "8205dd4dc70b3f2fdb34f4e92c9c46b76ba33ab0953f3852518ee805fdbca905"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "16016e1c985dbd199be5648969db133e6e50200263e6c22ab0da6eec0b00a260"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "27f2c14e511f01d53fdccb5c5bb05113c46d3b798a08a2ca5ad0507a02154411"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "d833c1d1e13063b25c3d0013a653b1f137b4a020fd97ccfa5519d251f158c69c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "d5c277b8a9bc6c68efe8a299c18bf45230575ac18d7a83d5e54188bfd4372f75"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "1606a06cacb752661ee77aafde942e1ba9669d6c500fdfc0ab9c1556f96d1a65"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "dc3e25c7eefd553bf1aef1b19f3d94334e7a18a9a16c055bce7dfd2f9c71169c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "343f7bb5c7209ba06ff5b8cd7805f7bf8097301bacc751aeea0bf53fcc60bcfa"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "504ddee3e91660e9879c49eb9610389eb53387907ca375d4d71baf4507dbbd99"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "342120cd80579e2364bb9df83eac5ece74eeb325981925d0443a6e9b05682309"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "2a44901076e30e7a85adbc705e83fd27309dc58182ad6b44a782db5b971845ed"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "a362d625c2c62996ded04358b65c2aa51bc5f767973669c3aa3da7e0a7aa07d1"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "11841a3a1791dde1b3e194dd320881e0c7f180fdc4dc047ef1a2f769a90d232b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "f43e2f489d3172d76475c4084ee7b0fa69c953d5b54c744bd77d0796ed758a1a"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
-    "sha256": "d5b7d3f12de0799cebf84fc6260fc4f093f2837c5fef6fc84849d8f1da5cbc22"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "sha256": "81fa115487aeab7cfeb01ff20077dc01f6afc1f2a844c41c9efd05502f81bfd2"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "5a745681f7f502d1d3e7e468b6572010ebdf92e1004e072dbf479a03df25608c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "1719ad1643484434244f22ed543b7f4c0c0608859264cd35f17e6dd70d5068f5"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
-    "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "sha256": "363f42d83118e3398e72996f6b42477230000ffd50d93fdda570140ea020539b"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "bdcd9607d50b2875d3b00cbfa2aee92cbf6b2ef80025a05431e5f9a226add0b3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "544769a33e6e6bb1a58fe7deaf3dba77694d68e923ac871b1d62423d89ba675e"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "6e5795d1367a04ca096cefaececa0f77b180bd343cd806727ce1712b1d28cc98"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "d2d51aff51b71b0149d835e35fc559e99cb8588139ffeb71ca8d7839861c637e"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "3a98ba0bc66a28abca192129ab80310e460676b0a3140807510a149cb3307b38"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "889272971aab973788adfb5714c5bee83065a1c7292288406abfd69590e5e121"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "ddd3887b811ded657376843714675a306b2036955d6106e996fd475a92a447ea"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "40bf97c74961f837623e26a0b77c973ad82ea41145849d77629633a53de84d6f"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "53c4a84f7a1dcff1dd3560d0f87cb6010d3a1ae3a8bc025b5a1767a45a45c421"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "d1d8aff302b22b9f4dad4ccd59950d49483e49b0d155496be696498c96fa11a7"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "7d3862ba7ce25ac00e02b81bf6663899f33b74f6829fe156c276dfdf68e168f4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "5eb684df1f505d215a0d5633c31001bda8bd48bb0d26373911cd899c89dbba3a"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
index 1d1b4b46be70..bc260ae8f31a 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.36.4+rke2r1";
-  rke2Commit = "7479a59cdd2c8ce0b8871699a24daa4b7c28cc64";
-  rke2TarballHash = "sha256-VO7epe6yWZ1RMN/mhJ3ZkERigHW1gEcRw+K/kmtEpA4=";
-  rke2VendorHash = "sha256-Vhyj56qpuSQ5bf1vlbHxZzPxFYykrKfWSyPPaDKf2bs=";
-  k8sImageTag = "v1.36.4-rke2r1-build20260821";
-  etcdVersion = "v3.6.14-k3s1-build20260819";
+  rke2Version = "1.36.6+rke2r1";
+  rke2Commit = "5ee7cd3b0e66d839e5a2dcdca7a5f2020c51ff3c";
+  rke2TarballHash = "sha256-KMMYsNBUj61RFslPEo5GfZs5hOhu2Kl6NRbGiBWDpEU=";
+  rke2VendorHash = "sha256-Uq394zVKm/6uXy3fCx8iOYHqDiwnBhFlj/DeI7TRjjk=";
+  k8sImageTag = "v1.36.6-rke2r1-build20261029";
+  etcdVersion = "v3.6.14-k3s3-build20261020";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.36.4-0.20260817193921-a2fc9574e060-build20260820";
-  dockerizedVersion = "v1.36.4-rke2r1";
-  helmJobVersion = "v0.13.3-build20260820";
+  ccmVersion = "v1.36.6-0.20261016153003-c2fdd7c56c2c-build20261021";
+  dockerizedVersion = "v1.36.6-rke2r1";
+  helmJobVersion = "v0.13.3-build20261021";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
