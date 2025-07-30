From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_31: 1.31.10+k3s1 -> 1.31.11+k3s1
Date: Wed, 30 Jul 2025 02:00:28 +0000
Message-ID: <429505.patch.fea646fb9dd4@nixpkgs.nixlore.dev>
In-Reply-To: <429505@nixpkgs.nixlore.dev>
References: <429505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429505/commits/fea646fb9dd4d8fa455275e4dd2c50f89b064bc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/k3s/1_31/chart-versions.nix        |  4 ++--
 .../cluster/k3s/1_31/images-versions.json      | 18 +++---------------
 .../networking/cluster/k3s/1_31/versions.nix   | 12 ++++++------
 3 files changed, 11 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_31/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_31/chart-versions.nix
index 7f65917312ed..26501d342fec 100644
--- a/pkgs/applications/networking/cluster/k3s/1_31/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_31/chart-versions.nix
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
diff --git a/pkgs/applications/networking/cluster/k3s/1_31/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_31/images-versions.json
index be2f8c46f141..2b5c8ba93aeb 100644
--- a/pkgs/applications/networking/cluster/k3s/1_31/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_31/images-versions.json
@@ -1,18 +1,6 @@
 {
-  "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.31.10%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "86fd5e5cceee3ab6743b1257ed39e62ef73b20475c12495888589e68199210a3"
-  },
-  "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.31.10%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "0bb5712817ea3c98c69b51eb5925e37ad47a5b2851a0fd72868502a70ef5c3e6"
-  },
-  "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.31.10%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "4e34adcadba448524851d8b1ea98bc918105eb7b1717c7d8cb8866749373b060"
-  },
-  "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.31.10%2Bk3s1/k3s-images.txt",
-    "sha256": "ebe55bbef8ec772071bf736c9671e444aa31ac259e86bfb65180d2405b314c5e"
+  "": {
+    "url": "",
+    "sha256": "7a1bfa4589119156f5492b77486dfa48b0e1b29d5ce3ad87728592c8ef7a3d19\nfa4f87e7e82c0e613f854eedf8f64d2cdabbd127f3ae84707ed1ca59e2137855\nc98ad7590af33ef7e148920eb809dfd0f8145a623fdd8d32c6efeecab6088412\nf91376dd129ea7a08faee8f98c86d56b2088b729e9b54b33c951eeb5f140baab\n\n6fa41db4ee001c1db8a404dd38f17f2426f27f688f9f7a2a76f4ef336f51c886\n97f0db38f57a2dc63167795620ba34a89348d874ecc91fbf3d8d962dc1392e47\n4ff214ee0b7d5d3561840af5b68db278e6f553590edec3abe1125e5fca733f2b\n\n0b6009407069fdd684d9627c5fa4bdb31ea4644172f1f429a2cce15d2c18631d\nc1bd7557836538592dbd59f798e7a4b91d7aef74c8f9f71631060c96a5288dd6\n553bfd67258c212c64251955e328fd0678608a25d27e79ce8802027aebc41362"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_31/versions.nix b/pkgs/applications/networking/cluster/k3s/1_31/versions.nix
index d96c01cdb6b9..17fabb8925ad 100644
--- a/pkgs/applications/networking/cluster/k3s/1_31/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_31/versions.nix
@@ -1,15 +1,15 @@
 {
-  k3sVersion = "1.31.10+k3s1";
-  k3sCommit = "c02ce139f6409f455775004d235d98fc9bee849b";
-  k3sRepoSha256 = "1ap91j0vwgayis1g7j8rh4dxq4g5fn1kkf1dfa2wg0kxfkcldp0x";
-  k3sVendorHash = "sha256-URczHgCfkg2XoX9XNxW7GxPQcfMraLkFCTEbGafyTEI=";
+  k3sVersion = "1.31.11+k3s1";
+  k3sCommit = "17cfde1c82427535f0d3b6fe15caef1a0e62e82f";
+  k3sRepoSha256 = "17dmk8r1rjv2wv4kfyrsdyb9xp696ckq79lzjkvh89x8g31b6p1h";
+  k3sVendorHash = "sha256-ogyFEWnTBYjpz9clO3v5DyO23mHPhUS+JC587kLJ5Ck=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.14.1";
   k3sRootSha256 = "0svbi42agqxqh5q2ri7xmaw2a2c70s7q5y587ls0qkflw5vx4sl7";
   k3sCNIVersion = "1.7.1-k3s1";
   k3sCNISha256 = "0k1qfmsi5bqgwd5ap8ndimw09hsxn0cqf4m5ad5a4mgl6akw6dqz";
-  containerdVersion = "2.0.5-k3s1.32";
-  containerdSha256 = "1la7ygx5caqfqk025wyrxmhjb0xbpkzwnxv52338p33g68sb3yb0";
+  containerdVersion = "2.0.5-k3s2.32";
+  containerdSha256 = "1q285ijgxhf4w9xgqqg7yi29mb4jqpifk6bqkjih456qxxkiyk2z";
   criCtlVersion = "1.31.0-k3s2";
 }
