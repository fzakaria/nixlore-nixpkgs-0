From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] k3s_1_35: 1.35.8+k3s1 -> 1.35.10+k3s1
Date: Mon, 16 Nov 2026 14:01:15 +0000
Message-ID: <589036.patch.65a481d04cfa@nixpkgs.nixlore.dev>
In-Reply-To: <589036@nixpkgs.nixlore.dev>
References: <589036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589036/commits/65a481d04cfa8548fc0544fae0394bb93fb02f47
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.35.10%2Bk3s1

(cherry picked from commit 895e25a240c69687da7f7394e7f1c6004a8ad96a)
---
 .../cluster/k3s/1_35/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_35/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_35/versions.nix  | 22 ++++++++---------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
index d9f782df1b61..9e8a7186e97d 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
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
diff --git a/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
index d54f579310e1..f1835831069e 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.8%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "a2893ea3234e01facd06cdb2ca879b65348fccf6b43be20501d72a949ece45f7"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "0acc2140b72a00d72d160a5551d506f54d5cc57a6153aa66e2da2f426cbd12ca"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.8%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "807160da9a1b3ec86183a777241a6fe948d27fd6fdf3b88d0da39fa3b1ceeddc"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "c10a9f07c357cfc41488f29c15872621ac8664c9864b3d1148a10155c9a1c2ff"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.8%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "08118b95556457b8a191357b329a42298d485b4597f720c14c5625d256f1e656"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "46c4b26405f2e58793a168494637715e3aedd861e5799370b3087298dc6742fa"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.8%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "3f502e7d64a87b5b5afc5ed8ed27febb73e090d81a5b7df9db51cfd5a7a144a1"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "7d55a87cf0c7e0242ecd0d0566d94c8aaac49c567ded9f9221073c063a68bc79"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.8%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "23d82e394d9ad41ea2912afaf0a6ead69bacede819c12678ba5dec22d16784da"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "38499a17bcbfce051fd2950a91a343951e4841bd4472745ce0fedd4fef3e83c0"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.8%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "18c53139e7ad39009057d5c52ec5501aeea1ada235986e43c7357a3863ff3fdd"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "60236f6ff33231eab0572af562d70d2e55a815f9bdb5a13a827d7f7840d6ea54"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_35/versions.nix b/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
index ce3cb92a1f25..003269808648 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.35.8+k3s1";
-  k3sCommit = "e952d68a5a5f8953c4549cf8fb557f3eae417107";
-  k3sRepoSha256 = "07kpi9kl8pw4fyba474dap5hiskxays8qa8mf4qz6ai4wqapzg5c";
-  k3sVendorHash = "sha256-2u9D2HLhiryOi8bwu5Tbv162WEoRbFfgePW7AeefuG8=";
+  k3sVersion = "1.35.10+k3s1";
+  k3sCommit = "6d11235c21acae16300c4aaf996155ac7388277e";
+  k3sRepoSha256 = "18hvjfmw77wa49asr5shzibyfklizmmbj0wdspfs6drr1j1raai0";
+  k3sVendorHash = "sha256-5T/6s2zVL1zFfmSL66YQeKG4aCsR/Kd5M2HFVWCFex0=";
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
   criCtlVersion = "1.35.0-k3s2";
-  flannelVersion = "v0.28.4";
+  flannelVersion = "v0.28.10";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.6.3-k3s1";
+  kubeRouterVersion = "v2.11.1-k3s2";
   criDockerdVersion = "v0.3.19-k3s3";
-  helmJobVersion = "v0.13.3-build20260727";
+  helmJobVersion = "v0.13.3-build20261021";
 }
