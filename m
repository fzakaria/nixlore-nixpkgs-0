From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] k3s_1_36: 1.36.5+k3s1 -> 1.36.6+k3s1
Date: Mon, 16 Nov 2026 10:44:24 +0000
Message-ID: <588963.patch.119ac993de99@nixpkgs.nixlore.dev>
In-Reply-To: <588963@nixpkgs.nixlore.dev>
References: <588963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588963/commits/119ac993de99cbee7be33204e9940331c3074a36
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.36.6%2Bk3s1
---
 .../cluster/k3s/1_36/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_36/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_36/versions.nix  | 22 ++++++++---------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
index 3b1c218e2f85..9e8a7186e97d 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.5+up40.1.0.tgz";
-    sha256 = "12dlph0qlc6mcv5xqm1x3j4fdm2k20hqx2sp4j80q92k9dl7d5kl";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.7+up40.1.0.tgz";
+    sha256 = "0h5h40a8qiahvnpf2fcanw6nhcb5riry3p5ml0xwgcvvymxh0i0f";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.5+up40.1.0.tgz";
-    sha256 = "0y5p0085hcyvza5wmwy9kyk7jcgv3jdcxpwasdr06cad50cfil6l";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.7+up40.1.0.tgz";
+    sha256 = "1r2s2hlck84hfp7bvnyg96qivljm1cghnafyj5a4g275n9fk6m46";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
index f77595922ccb..859b6236700c 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.5%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "53b76460862db28d81651e5bb1f7d9dbdf32adb25bc35b6db8b1d4c2423efb56"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "e351b57f81be3cc164c9020d97a29f9c873a815f0692a2ba3bba3573916db899"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.5%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "7d939471907df2d4e537a9c308bf94173e453fff4a2e9e77e9ae92a64be3007f"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "b3029b1a682b8597587e89f5b1c48493e579a6ea1d0ec6a9aac718a8c356e5be"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.5%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "7daeb0cdf533acc09df754c1852e362f557b1468ec16b8e9ba05d86043242cdd"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "6ae456378501ba5711787a37575a7d33502b28049408bf242b057b6b334156a1"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.5%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "f271864707e232a0d9f3dda872ba0ad3cd81e4453bbc9be416f476272c78d0c6"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "d05366b73a5faa87c03e07657efd86d4c7148fc3def83e8c5dfc43415d476579"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.5%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "5a1adb9d844283cad8677c27511a128d09e6e29e679962494ae4d71cfedee910"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "792a18486e54c2a13601d8d01d6b40d1c7a70c5a8e86e6c2d3667a90e144c565"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.5%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "aeb7b47b0f0cb1356a5f0bc1c11b7c499deceeeafcd411963064e02bfc77da84"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "881b93edba1b9d91cb0a4ea09ca08298d0f22ec9442ce9a80e697da97945532c"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
index 9c3dba980f03..e2cfe90f94a0 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.36.5+k3s1";
-  k3sCommit = "3dd98cc58ec34991e7e59b93663eee2e26fc1f65";
-  k3sRepoSha256 = "0dqbf4b6whdvwqvmbx71x6nv9mmqld480n2lq45lz860n00hjzsq";
-  k3sVendorHash = "sha256-Iihk9iUsbY3hn8G5ERD4wtOMXPEJke0ub2rI6K3tuvI=";
+  k3sVersion = "1.36.6+k3s1";
+  k3sCommit = "fa45d6a5ad0c9b8fdf90cf6a2eeeafaccfb60709";
+  k3sRepoSha256 = "113829ig3rdfhyw9w1cidg04gx72rwmf38q8fwi8g54a9432xj8z";
+  k3sVendorHash = "sha256-RK5BS+OjOfc3yJTHtn08Qp1lrlAaXevFcizi8FqkuqY=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.2";
-  k3sRootSha256 = "0yxq2jqqb7flm4rs9dl7fqxba3mmwkmjbc8rx7pgai4qa1lzyigy";
+  k3sRootVersion = "0.15.3";
+  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
-  containerdVersion = "2.3.4-k3s1.36";
-  containerdSha256 = "0mlazx89616j90s73953spi4ahcas8w9kb51a7qf02pa9isyz5vi";
+  containerdVersion = "2.3.7-k3s1.36";
+  containerdSha256 = "0y1bcf9wij1ps4n98l0ydpdh4lxrdabmcwwkbis6gvp45v1kaar2";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.36.0-k3s1";
-  flannelVersion = "v0.28.4";
+  flannelVersion = "v0.28.10";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.6.3-k3s1";
+  kubeRouterVersion = "v2.11.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s5";
-  helmJobVersion = "v0.13.3-build20260727";
+  helmJobVersion = "v0.13.3-build20261021";
 }
