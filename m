From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_30: 1.30.14+k3s1 -> 1.30.14+k3s2
Date: Sun, 03 Aug 2025 12:32:47 +0000
Message-ID: <430620.patch.29d9e0a64a9c@nixpkgs.nixlore.dev>
In-Reply-To: <430620@nixpkgs.nixlore.dev>
References: <430620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430620/commits/29d9e0a64a9c65bd07bce5896c455bce7ff1e40d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/k3s/1_30/chart-versions.nix        |  4 ++--
 .../cluster/k3s/1_30/images-versions.json      | 18 +++---------------
 .../networking/cluster/k3s/1_30/versions.nix   |  8 ++++----
 3 files changed, 9 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_30/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_30/chart-versions.nix
index 7f65917312ed..26501d342fec 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_30/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
     url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-27.0.201+up27.0.2.tgz";
-    sha256 = "0vwprcb60y15sc4lmi58gl1zr3yhsq43jlbsfm7gs20ci90frv16";
+    sha256 = "0ppxwp509mfna660ghsznf2fv8g62x23r3jpaxaf2qd3546gjdyn";
   };
   traefik = {
     url = "https://k3s.io/k3s-charts/assets/traefik/traefik-27.0.201+up27.0.2.tgz";
-    sha256 = "12dp1r82qfzqfzs4sfxc54rnw8kv42a3w4gpk5v3qkhqm6fkrnn1";
+    sha256 = "1lp8l112qvvks374lk5h2qqg8rrqf9xwrspbas2y2q1bm70aiivz";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
index 9a4809f6b0bf..f2b756da212c 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_30/images-versions.json
@@ -1,18 +1,6 @@
 {
-  "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.14%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "0517c1a3bec942b78ab456643b614700296aba1bd0ca2399883aadeb22b6de5d"
-  },
-  "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.14%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "d8f77b6121d40ea19c6f0658d82158a782507730ba183ebe76643d90d67f736f"
-  },
-  "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.14%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "7edb77c4c586f661b9bf156aea4f5d35b5b390a315bae11140f425cd3ed729eb"
-  },
-  "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.30.14%2Bk3s1/k3s-images.txt",
-    "sha256": "ebe55bbef8ec772071bf736c9671e444aa31ac259e86bfb65180d2405b314c5e"
+  "": {
+    "url": "",
+    "sha256": "a8866bf06cd55f2c3b2a2d4118fb52bed04fd0e2ef48a7a2f7c6996316d99cf4\nf98a57f7b25a4537096fbe9755f96cfd05bfe6fc6315f111c0f44e1abf4aad6d\n9bda99cde833c4e13fb4d35fa46fd57d4b1a2eefc33e00fa352ce686c871c842\nf078ff0123975cd35d9e7b562b2c850de03969260810f49434112755ea5e494b\n\nbba9c2e417ece797a5ae8bf9346bb35dc8ab163828c801a2cb512d6097610b52\n6561f91f14c8419c9d1c20fb9af7948757d87bd91855b376058d9f2e16010452\nef8e9123de5bf9edf7608ee07797bb568f0b1c15939768d564ed2577f09e1e06\n\n33df3a2b155118198c48e66426a04292a348aa53fef126a3cb8e4fe7aea83ccc\nd40a78ff14b40547bca6d05db3d7e767b272bb9257628ebd3905d1659bc49bd5\ne8985e79cea482c356d6d123c3b92f829bae2626db14cd745c63dc4bcd1bf1ae"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_30/versions.nix b/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
index e4dcaaa65ad0..566c9c352d40 100644
--- a/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_30/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.30.14+k3s1";
-  k3sCommit = "a7f3d379effef5e0979996339172adb4f87d78df";
-  k3sRepoSha256 = "0kgsfv9bva440a79xgwwdjvhqswzx91mzgf8qishvlwrrw1w0vcm";
-  k3sVendorHash = "sha256-y1UCvafEdFozMlWWd0Yunu4oIkLsHnV4IMTq1RLJ87M=";
+  k3sVersion = "1.30.14+k3s2";
+  k3sCommit = "071b1ead43641c6803e0b9fce6473baeb12357cf";
+  k3sRepoSha256 = "0lldw9kgzpr1073zsr5y4jxmh1c8ah4giyxzb10rfcwx06mglmir";
+  k3sVendorHash = "sha256-qEvdBT3noOtKdIdHDJZChowXzQMpVpY/l1ioTJCGVJ4=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.14.1";
