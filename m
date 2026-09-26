From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: 0.22.0 -> 0.25.0
Date: Sat, 26 Sep 2026 21:13:23 +0000
Message-ID: <567246.patch.c9169291e053@nixpkgs.nixlore.dev>
In-Reply-To: <567246@nixpkgs.nixlore.dev>
References: <567246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567246/commits/c9169291e0532db4ce40da61db207e0ac373b804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ramalama/package.nix              | 4 ++--
 pkgs/by-name/ra/ramalama/tests/podman-images.json | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index 87396ca35f70..ccf6c38060f0 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ramalama";
-  version = "0.22.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "ramalama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k3VfZ9+ATu2Cwx531D0WVagjn1ZMIKR1i3yyq+3IGJ4=";
+    hash = "sha256-AwlB2JeOMFCXoIovqfr9nhy36QWC2m42kHFIGg4dJFo=";
   };
 
   build-system = with python3Packages; [
diff --git a/pkgs/by-name/ra/ramalama/tests/podman-images.json b/pkgs/by-name/ra/ramalama/tests/podman-images.json
index f9fc27251a61..4d83358b30f7 100644
--- a/pkgs/by-name/ra/ramalama/tests/podman-images.json
+++ b/pkgs/by-name/ra/ramalama/tests/podman-images.json
@@ -1,15 +1,15 @@
 {
   "imageName": "quay.io/ramalama/ramalama",
-  "imageTag": "0.22",
-  "imageDigest": "sha256:01f652adb2d7bed7c3eb960ee3fe1dc9b6addff003ed58932048cee01db78302",
+  "imageTag": "0.25",
+  "imageDigest": "sha256:d60dfda3113e127071d2b2679921c763d0eb7a0733596f68bf93a4ef1ca1216e",
   "images": {
     "x86_64-linux": {
       "arch": "amd64",
-      "hash": "sha256-Llykx761YUa50nsckZELxNSbjeDxBElWWshT7KQd5pE="
+      "hash": "sha256-CCEvlPHwq4R/gDDJGZS43rU1aEJojutatigGx1KMcSM="
     },
     "aarch64-linux": {
       "arch": "arm64",
-      "hash": "sha256-9It9EuYxmZ2UThQYr9FD63C/uBVS1ufP7bnZeA9psqI="
+      "hash": "sha256-lHe+3SDmAcdgZf42JIX+eTv3aJRcwepdz1qhKqr93Ng="
     }
   }
 }
