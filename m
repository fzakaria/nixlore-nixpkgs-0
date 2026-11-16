From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] k3s_1_34: 1.34.11+k3s1 -> 1.34.13+k3s1
Date: Mon, 16 Nov 2026 14:01:14 +0000
Message-ID: <589036.patch.f9932e11359e@nixpkgs.nixlore.dev>
In-Reply-To: <589036@nixpkgs.nixlore.dev>
References: <589036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589036/commits/f9932e11359e1703bb3c5550c333dd6a394c62cb
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.34.13%2Bk3s1

(cherry picked from commit 8185b06361ec6ef9fbb5baec4591eae858650adf)
---
 .../cluster/k3s/1_34/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_34/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_34/versions.nix  | 22 ++++++++---------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix
index d9f782df1b61..9e8a7186e97d 100644
--- a/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.4+up40.1.0.tgz";
-    sha256 = "0g79q6rb3n3i2v1qw3j5259pjfb9y1g4m9r9wpqrijhrsj2qjn6d";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.7+up40.1.0.tgz";
+    sha256 = "0h5h40a8qiahvnpf2fcanw6nhcb5riry3p5ml0xwgcvvymxh0i0f";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.4+up40.1.0.tgz";
-    sha256 = "0rvp9ch1rda4iv79hjc6236ldqv9xvzsfrqixbzz3ffmrppczsx9";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.7+up40.1.0.tgz";
+    sha256 = "1r2s2hlck84hfp7bvnyg96qivljm1cghnafyj5a4g275n9fk6m46";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json
index 5bc57d772387..44300c9e0c0a 100644
--- a/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.11%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "8347931329bd188ecfa7782e7c0b9509813a29f5b6481c7b1ab54238aef1cf1f"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "365e6023502218c85e406a547109096c1c5f7bacd68318d3a6e1647feb9c6a94"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.11%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "807160da9a1b3ec86183a777241a6fe948d27fd6fdf3b88d0da39fa3b1ceeddc"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "c10a9f07c357cfc41488f29c15872621ac8664c9864b3d1148a10155c9a1c2ff"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.11%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "c6c996e5aefd1ffb02f2fd089c29d26ae2b5a24e1c81b32f330e93612d1c38de"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "e39e9f87d159bd5af4fc823f19cf7115561504036cc2cac3493844061ed7efd5"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.11%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "57133711ae21010fd197fb666c631d7ac7c5a3f40533038b9a9d9e51ea066e5f"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "d79880c7ce650238fe937ce8de1e5787e02fb8c326f4120d22a71faed2ba0e1d"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.11%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "1f812132104de93d30d8d1f317e11cb263a8e44f9ef1abba07cf3eb178b8113e"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "802d61dbb16cd8828b5f3be4f66c26ce29eec3dd852a6c8038f0b46b65d40034"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.11%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "18c53139e7ad39009057d5c52ec5501aeea1ada235986e43c7357a3863ff3fdd"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "ca384f1a77aa83024bd82ad26fa4774971adb038e656a3b5b9af926be445a442"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_34/versions.nix b/pkgs/applications/networking/cluster/k3s/1_34/versions.nix
index bee4de84a654..8a8d549318c6 100644
--- a/pkgs/applications/networking/cluster/k3s/1_34/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_34/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.34.11+k3s1";
-  k3sCommit = "9312658016b9e33288b528da68bf88e37e6aeecf";
-  k3sRepoSha256 = "0mk2i1ir93amv9aq37mmnzyj1zzq6nvgg81vfnw4da4ln5kvj878";
-  k3sVendorHash = "sha256-QcGSnYXlG/+PFD+XGeVoCI/bh91YdW8sPUi4B0gFSC0=";
+  k3sVersion = "1.34.13+k3s1";
+  k3sCommit = "b3bd2818fe9d5bee0f257143af6cf41337f21b7b";
+  k3sRepoSha256 = "1xh1l3mqgib5hlhxnq6ppphlamfq6zsqnasb3yyfl20cjcs13s8g";
+  k3sVendorHash = "sha256-JOtoOu30BJK8Ed6FEOZqkxSRfGo+FHUNH5qnQbe13/M=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.2";
-  k3sRootSha256 = "0yxq2jqqb7flm4rs9dl7fqxba3mmwkmjbc8rx7pgai4qa1lzyigy";
+  k3sRootVersion = "0.15.3";
+  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
-  containerdVersion = "2.2.7-k3s1";
-  containerdSha256 = "0zn64g6fzv8knan550ydbkgkaxa8qi2l8dw38w9g3hm8lv43nqyv";
+  containerdVersion = "2.2.10-k3s1";
+  containerdSha256 = "03dilymayij81zl6il9hibhyfm56xlx0sxdqjy1r1lanyi6p85yc";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.34.0-k3s2";
-  flannelVersion = "v0.28.4";
+  flannelVersion = "v0.28.10";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.6.3-k3s1";
+  kubeRouterVersion = "v2.11.1-k3s2";
   criDockerdVersion = "v0.3.19-k3s3";
-  helmJobVersion = "v0.13.3-build20260727";
+  helmJobVersion = "v0.13.3-build20261021";
 }
