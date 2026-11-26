From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: 4.7.0 -> 4.8.1
Date: Thu, 26 Nov 2026 12:51:29 +0000
Message-ID: <593603.patch.b561a001c72c@nixpkgs.nixlore.dev>
In-Reply-To: <593603@nixpkgs.nixlore.dev>
References: <593603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593603/commits/b561a001c72c026e5eb19a9a6f77fc549e098d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpupad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 448e3b779c25..20a4c5bc9519 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -54,13 +54,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpupad";
-  version = "4.7.0";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "gpupad";
     tag = finalAttrs.version;
-    hash = "sha256-B6rcoFcIWFpojOoMiTzYrY2iJY2ywMbafENcP43FPx8=";
+    hash = "sha256-t4UyYVxDT8Tp6A/X08/WF0vSiTuXoKymjEHrhC5sUp4=";
     fetchSubmodules = true;
   };
 
