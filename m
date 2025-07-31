From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: 1.33.2+k3s1 -> 1.33.3+k3s1
Date: Thu, 31 Jul 2025 10:25:54 +0000
Message-ID: <429806.patch.520020f0409a@nixpkgs.nixlore.dev>
In-Reply-To: <429806@nixpkgs.nixlore.dev>
References: <429806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429806/commits/520020f0409a8ee969d296b4fd513aee95854d31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/k3s/1_33/chart-versions.nix        |  4 ++--
 .../cluster/k3s/1_33/images-versions.json      | 18 +++---------------
 .../networking/cluster/k3s/1_33/versions.nix   | 12 ++++++------
 3 files changed, 11 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix
index f511cbde3870..2615b86d5bac 100644
--- a/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_33/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
     url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-34.2.1+up34.2.0.tgz";
-    sha256 = "0bnvkp1bxfsccgdnvpq3ni3p2h8jyvj0iclbqj0rsls8vv1jnp9z";
+    sha256 = "170d6n0zyf6vqg1j7ys5w4csq5ls18bgk3c48nvdasns1hjccpr9";
   };
   traefik = {
     url = "https://k3s.io/k3s-charts/assets/traefik/traefik-34.2.1+up34.2.0.tgz";
-    sha256 = "16ljy2ncn2kc4kr3m93w2kfw4vjk8is3cp3i2lx4b7afbmi75zyw";
+    sha256 = "01wy4g9xd18pr49hk6mj0m61sxmlhpddrr7bk9m623fs5dh6pi3s";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
index 2416e6b26bb1..e581275ca083 100644
--- a/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_33/images-versions.json
@@ -1,18 +1,6 @@
 {
-  "airgap-images-amd64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.2%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "aa52e035f7e2fff17f4cb59cdaa60d117770bfa7b5c67be655c1d1fa4f261137"
-  },
-  "airgap-images-arm": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.2%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "670743ad088ada4a72966e30cbf10c7c3b0cc1fe7775f709647820c32b8d3b05"
-  },
-  "airgap-images-arm64": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.2%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "3f2b8c54702018362c24266daaa39b582742c8612cf16ac53c04fb778193884b"
-  },
-  "images-list": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.33.2%2Bk3s1/k3s-images.txt",
-    "sha256": "637ccb5f5a8f4a7d13991cb3060f05b8c7c46e7351e0edae351f9ad23bb51631"
+  "": {
+    "url": "",
+    "sha256": "f5da2889d47b5d0366043477e95362b29a3451c4a043554a5142759a5eb42583\n64690dc963f6cbff8adb175a1bc41e6bf207734a9a214362544a36361a2d8350\n51b6ddeafa465e542f0707272736100916886dd49abcb1420ee52878dd3638a9\nf03cad6610cf5b2903d8a9ac3d6716690e53dab461b09c07b0c913a262166abc\n\ne4ab063deb50241e60218a3a30ce090a5817daa0f38dacd10651e27b2be28b9e\nc12ec7b122f34eb1f89310b05e66b500a2f49522d7cd4ceb3475a675cab6ebc6\n152c961aae4aa7553865481c21902a3cc8e02550df97587379a409494c3626c4\n\n878d17722dd98e7d88de93a83606e0c9b0d7587c7e4a043559b5236a353fb224\n339dd2b33b40f03bf95ee2e5dcb8e543ab6852e156cb8aaebe3885717a2966b5\n221ba0315d760aab1f0079c7b3c02264e8a086688cea59bf3195a97fbc25d99c"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_33/versions.nix b/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
index d5cad93fd7ce..185a61040575 100644
--- a/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_33/versions.nix
@@ -1,15 +1,15 @@
 {
-  k3sVersion = "1.33.2+k3s1";
-  k3sCommit = "6e38c8b55284c0d68f64a9e603fb645a32ecd232";
-  k3sRepoSha256 = "1s2ibbq2ivy1w3dkqlwnipg6cphiji0ax96fagfxgzwyjhxkyvxh";
-  k3sVendorHash = "sha256-MLntaqh1uwJ4cfvHW4lJxUzxtlq87DWCfhU4X6aRbxI=";
+  k3sVersion = "1.33.3+k3s1";
+  k3sCommit = "236cbf257332b293f444abe6f24d699ff628173e";
+  k3sRepoSha256 = "163brwnz4af1rjv5pcghlzjnwr27b087y73bv6pri0fyqd3mwiim";
+  k3sVendorHash = "sha256-rU+rpExb9LVIROPj3MN924r7Hk8sK/5P8JSssOoIWTU=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
   k3sRootVersion = "0.14.1";
   k3sRootSha256 = "0svbi42agqxqh5q2ri7xmaw2a2c70s7q5y587ls0qkflw5vx4sl7";
   k3sCNIVersion = "1.7.1-k3s1";
   k3sCNISha256 = "0k1qfmsi5bqgwd5ap8ndimw09hsxn0cqf4m5ad5a4mgl6akw6dqz";
-  containerdVersion = "2.0.5-k3s1";
-  containerdSha256 = "1c3hv22zx8y94zwmv5r59bnwgqyhxd10zkinm0jrcvny32ijqdfj";
+  containerdVersion = "2.0.5-k3s2";
+  containerdSha256 = "0011p1905jsswz1zqzkylzjfvi50mc60ifgjnjxwnjrk2rnwbmbz";
   criCtlVersion = "1.31.0-k3s2";
 }
