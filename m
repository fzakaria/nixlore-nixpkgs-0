From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] k3s_1_33: 1.33.9+k3s1 -> 1.33.10+k3s1
Date: Tue, 31 Mar 2026 09:48:12 +0000
Message-ID: <505249.patch.458e20466d22@nixpkgs.nixlore.dev>
In-Reply-To: <505249@nixpkgs.nixlore.dev>
References: <505249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505249/commits/458e20466d2203bc69bc65de134acc0028f09900
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.33.10%2Bk3s1
---
 .../cluster/k3s/1_33/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_33/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_33/versions.nix  | 22 ++++++++---------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix
index ef1bb654767c..954094232a70 100644
--- a/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-39.0.201+up39.0.2.tgz";
-    sha256 = "0r43kny2kkrlxjniivnivzbqqbiri08cg9qjrl6mx9rjzsxfxqwg";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-39.0.501+up39.0.5.tgz";
+    sha256 = "0h260ldykvkj9rs81ps1wnys2gqs1l7cb43djpn10g8rzpf5n966";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-39.0.201+up39.0.2.tgz";
-    sha256 = "1ci2wns11ibgwf7x4j90vcbrsf63rrz1slsm63iayvkdq3r3ri04";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-39.0.501+up39.0.5.tgz";
+    sha256 = "0ns3vf6c7pby28l0x6w83sx0vcfi4pibwxl04fcr36vnk38fk3c8";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
index be2af337e1d7..c55d21c61400 100644
--- a/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.9%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "93f356bfebfd647b099aed93e9754deade10c38ef081afa858f8483503d480b1"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.10%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "89b65e25a55a25ccb01cc98678e6f6aaf71a7626665c908cb71142b75de5d8e9"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.9%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "e368015a3d3b4d38b23ea2ef31b37c2bcb6e9488628954c33c7976a5f0f09290"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.10%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "0db2a423b805a92d1f637151e223277c04f6e11d66ff5096d3c15c3a8a108c76"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.9%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "4cb0a69d3c7319ee27e2c1a3a93523bbdb9c05fde4698b78187d5fb30b9df791"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.10%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "1b396d7637d58aaa47fdae21b96e546ca4c7d94e6f04d8ad7b4e1af2e5f7c793"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.9%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "b789ea7b1965d630d4d5346af7247da6645fa3b6ef32c9f27a6d44e64af9b5c0"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.10%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "e397badd49ca42bf1d8847e37b47bc1409bece6398a5a6e58331a574b7b33cc3"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.9%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "1cd8c3902f215c861d9a66602df0b28c1a70e292468f6a149b8c6299da1d7cbe"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.10%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "38d41721e1a25e51e264062ff69eda5a7351753c546facb90039bb6d44095501"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.9%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "790c4de411881c0af1d704d566d3832afc2fd91c4820423af1a3796c85b47734"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.10%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "806ccb30058b4103753bc842d819ca67eabf532a80237e3a85a1c0de1587a94c"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_33/versions.nix b/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
index 24e12263752d..791fb8a7366f 100644
--- a/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.33.9+k3s1";
-  k3sCommit = "f93a18d13d956f6c7f1cc6101e6048766df09ebb";
-  k3sRepoSha256 = "006g6spjfqnz5w57hls4iy1b84r9y6i6h0ybfprhsphdk5fblvkn";
-  k3sVendorHash = "sha256-PKEPdSdljMOFxwh/xbfSHziRPxMgfvNGK3fQqiNC0UI=";
+  k3sVersion = "1.33.10+k3s1";
+  k3sCommit = "52978a7f01d46758c472a6f528dcc255c0797578";
+  k3sRepoSha256 = "0an56jm4lchwc2czqjs9z6sp88vacj73v06bngz4xz7v24v2ag4z";
+  k3sVendorHash = "sha256-w8pwAU0q2zYTP0vBwNjNX0XUvFkISnDOB4549tb35Nc=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.15.0";
   k3sRootSha256 = "008n8xx7x36y9y4r24hx39xagf1dxbp3pqq2j53s9zkaiqc62hd0";
-  k3sCNIVersion = "1.9.0-k3s1";
-  k3sCNISha256 = "0naqf3jkxz3rd9ljd40wbm8walgi2bx6d1l9wr6mcvrgj7d5g28c";
-  containerdVersion = "2.1.5-k3s1.33";
-  containerdSha256 = "15iw6px3710rlsx7j933i07qd4a2r7caagfjbhhfcp33m9k19v7h";
-  containerdPackage = "github.com/k3s-io/containerd/v2";
+  k3sCNIVersion = "1.9.1-k3s1";
+  k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
+  containerdVersion = "2.2.2-k3s1";
+  containerdSha256 = "0lqyv4ps1nyjm8fi7znk3r2z3j4ida2h9x1nkzb7c72lz96q1jzs";
+  containerdPackage = "github.com/brandond/containerd/v2";
   criCtlVersion = "1.33.0-k3s2";
-  flannelVersion = "v0.28.0";
+  flannelVersion = "v0.28.2";
   flannelPluginVersion = "v1.9.0-flannel1";
   kubeRouterVersion = "v2.6.3-k3s1";
   criDockerdVersion = "v0.3.19-k3s2";
-  helmJobVersion = "v0.9.14-build20260210";
+  helmJobVersion = "v0.9.14-build20260309";
 }
