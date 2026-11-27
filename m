From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] med: 4.0.1 -> 4.0.2
Date: Fri, 27 Nov 2026 02:13:56 +0000
Message-ID: <593943.patch.305ae4d22996@nixpkgs.nixlore.dev>
In-Reply-To: <593943@nixpkgs.nixlore.dev>
References: <593943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593943/commits/305ae4d22996d569139878f57def5d9a469817d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/med/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/med/package.nix b/pkgs/by-name/me/med/package.nix
index bc88a5eb8404..f0c12e3e5e3d 100644
--- a/pkgs/by-name/me/med/package.nix
+++ b/pkgs/by-name/me/med/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "med";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "allencch";
     repo = "med";
     rev = finalAttrs.version;
-    hash = "sha256-4NWpP/J35bomvQ7qDw1pGMMCQC7dU5TnAB+32BtnB7E=";
+    hash = "sha256-qLSOCJTJLZgleFXQ7U8qaUSGAOPp06T21KU6BMqGIGw=";
   };
 
   nativeBuildInputs = [
