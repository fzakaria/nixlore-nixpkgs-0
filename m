From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] k3s_1_36: 1.37.1+k3s1 -> 1.37.2+k3s1
Date: Mon, 16 Nov 2026 10:44:25 +0000
Message-ID: <588963.patch.f5c5ede716b2@nixpkgs.nixlore.dev>
In-Reply-To: <588963@nixpkgs.nixlore.dev>
References: <588963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588963/commits/f5c5ede716b25d67c63e447cd0e14810f3892bae
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.37.2%2Bk3s1
---
 .../cluster/k3s/1_37/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_37/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_37/versions.nix  | 22 ++++++++---------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
index 6c42c59cb24f..8039aac6df64 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-41.4.2+up41.4.0.tgz";
-    sha256 = "0dfvh65gilw4z3cyia8gq0hqgcp09cbdihq6g6n93af9lbpwysnf";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-41.6.101+up41.6.1.tgz";
+    sha256 = "0gva0b1qh88i7a9zfzgqij5cbmb04xd4bi91lcmplpcg7p7yq6g5";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-41.4.2+up41.4.0.tgz";
-    sha256 = "1379f54pci4y41szpnw016wr6kkawyyr6sfzijdsz3f8fryhp3xp";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-41.6.101+up41.6.1.tgz";
+    sha256 = "03986iv4w1jlb46fqdm9i658a9qnp2x6b5wrv7n1m65wxk8rdy2q";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
index 990d00a74c07..7bac8eb6be35 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "b4fc2c9bd131aaa390c5dfbe1bfcddf99a24c9a4809f004b71743e6bb9011204"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "e84634a045b48ba5429fa0769987a362ba32a9196c0c2ca0b63be8f28da19d6c"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "865b2a63ad7a63fc0db17b7fc2985bf4ae11d5ae93ca1472be6218d20aeb6b23"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "35a5af1e69b57b8b627a4f6b1c29ea104209b661067b8c97fd40dc3f860bfcd2"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "6ab125d1b0198ce7656f84ad1868a632d6260aaf7db78fbb80275734792fd6f2"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "5b4c007b7e7e4ee7cb645fe9987b00bb5bf8dad5a614bde4c7ddf6594a41dd04"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "166e7cd843d870bf57270746ef430899cacad94941ef139f84ca24c77b96be63"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "91d6e6ee2eecae57542aa65369aadd8c2e02100fca2ea6090c4fe3259dec010a"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "d26ded86189def652dba00532a5b3cd866800e6a450bf194e1431027b6d0aafc"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "6c6f7257a6d568ee3aeb571c60183be1f351b5e65fbc508003661029c7c536cd"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.1%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "b3bd28d3a20144927b25ebb1d255a16ce55bb050b9af5e63abd1bf91c0838fe5"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "ca384f1a77aa83024bd82ad26fa4774971adb038e656a3b5b9af926be445a442"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
index 489b3964852f..63733cfd0ff5 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.37.1+k3s1";
-  k3sCommit = "356c025475bbefaa09cf0d7e48e8e2adbbde57db";
-  k3sRepoSha256 = "0yj5jshbli5nr0rai5lpswqby8jbmdblkszhq7vadqia0rjgas34";
-  k3sVendorHash = "sha256-wnGMzi4b9ooV7jRNrr9GiU5jHZrMzijdVOIoGZSSfuA=";
+  k3sVersion = "1.37.2+k3s1";
+  k3sCommit = "f6973cb850e9b245585363d15bde80904ac862fd";
+  k3sRepoSha256 = "1rm5s428mnzgwssdnzddgzyhqaivgpchg9z3qbw649a83fqbs7wd";
+  k3sVendorHash = "sha256-EQoB6U/pRPJm1RsMo2RdqzeFc2YQ3Lq68b9UDD4shZ4=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.2";
-  k3sRootSha256 = "0yxq2jqqb7flm4rs9dl7fqxba3mmwkmjbc8rx7pgai4qa1lzyigy";
+  k3sRootVersion = "0.15.3";
+  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
-  containerdVersion = "2.3.4-k3s1";
-  containerdSha256 = "18kci7drnlxkn4vk166jijavgwaml1vhlfqirhzljmb4g16ydrah";
+  containerdVersion = "2.3.7-k3s1";
+  containerdSha256 = "01iwvbnxk4bs53gyhk0w5c9gc8wc856jksa0dsm73iskb5fs8dci";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.37.0-k3s1";
-  flannelVersion = "v0.28.4";
+  flannelVersion = "v0.28.10";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.6.3-k3s1";
+  kubeRouterVersion = "v2.11.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s5";
-  helmJobVersion = "v0.13.3-build20260727";
+  helmJobVersion = "v0.13.3-build20261021";
 }
