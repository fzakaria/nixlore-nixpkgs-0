From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fittrackee: 1.3.6 -> 1.3.8
Date: Sun, 01 Nov 2026 16:51:43 +0000
Message-ID: <581830.patch.3a97efd7fd3d@nixpkgs.nixlore.dev>
In-Reply-To: <581830@nixpkgs.nixlore.dev>
References: <581830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581830/commits/3a97efd7fd3d42e74857157adff9bead93965111
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index ba024c58d314..4176082aedb5 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -12,14 +12,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fittrackee";
-  version = "1.3.6";
+  version = "1.3.8";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "FitTrackee";
     repo = "FitTrackee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bDhjz95gEyfTYxT6XOAvF3I0xqgKCojIz16SXLSGBbo=";
+    hash = "sha256-wuNaclwnGYpqSlgtVasvoJPbO5k/zFzFREpaBEJKnhY=";
   };
 
   makeCacheWritable = true;
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-hbiNdpQz7OJ7zz0uRr+q/5t969zBB8GLfBktY+9ownw=";
+    hash = "sha256-TALvLIFL1sj/k8wOHbn1AkdXU3khnykPL63pH77Ws20=";
     sourceRoot = "${finalAttrs.src.name}/fittrackee_client";
   };
 
