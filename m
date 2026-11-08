From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: 0.25.0 -> 0.26.0
Date: Sun, 08 Nov 2026 23:17:29 +0000
Message-ID: <585172.patch.23c3e8223a79@nixpkgs.nixlore.dev>
In-Reply-To: <585172@nixpkgs.nixlore.dev>
References: <585172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585172/commits/23c3e8223a792fd9507c79170af0fcc97f94de10
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ramalama/package.nix              | 4 ++--
 pkgs/by-name/ra/ramalama/tests/podman-images.json | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index 4deb67ba3bcd..ba1ccfdcfd1a 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ramalama";
-  version = "0.25.0";
+  version = "0.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "ramalama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AwlB2JeOMFCXoIovqfr9nhy36QWC2m42kHFIGg4dJFo=";
+    hash = "sha256-gjTetIod9cFnFvc0bTrPcMwVh5xo7NvFENVCsMFInzU=";
   };
 
   build-system = with python3Packages; [
diff --git a/pkgs/by-name/ra/ramalama/tests/podman-images.json b/pkgs/by-name/ra/ramalama/tests/podman-images.json
index 4d83358b30f7..aa9b3a8c5fbb 100644
--- a/pkgs/by-name/ra/ramalama/tests/podman-images.json
+++ b/pkgs/by-name/ra/ramalama/tests/podman-images.json
@@ -1,15 +1,15 @@
 {
   "imageName": "quay.io/ramalama/ramalama",
-  "imageTag": "0.25",
-  "imageDigest": "sha256:d60dfda3113e127071d2b2679921c763d0eb7a0733596f68bf93a4ef1ca1216e",
+  "imageTag": "0.26",
+  "imageDigest": "sha256:9a8362e0a9a95df67d8e85cd8197aa25ce7aa3530e9d954b85b76cda152dd8d1",
   "images": {
     "x86_64-linux": {
       "arch": "amd64",
-      "hash": "sha256-CCEvlPHwq4R/gDDJGZS43rU1aEJojutatigGx1KMcSM="
+      "hash": "sha256-yBEbyt4P3yi8U5rvH+JPWQHHJ3mdJx7K3+E9Ysi6/UU="
     },
     "aarch64-linux": {
       "arch": "arm64",
-      "hash": "sha256-lHe+3SDmAcdgZf42JIX+eTv3aJRcwepdz1qhKqr93Ng="
+      "hash": "sha256-id3feYfVBaLewemzJ1vopmiGG84gSgc3jizctlmEX30="
     }
   }
 }
