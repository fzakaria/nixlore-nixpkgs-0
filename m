From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umpire: 2025.12.0 -> 2026.07.2
Date: Wed, 05 Aug 2026 19:21:53 +0000
Message-ID: <549642.patch.c1182e22ba34@nixpkgs.nixlore.dev>
In-Reply-To: <549642@nixpkgs.nixlore.dev>
References: <549642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549642/commits/c1182e22ba34d15504a947096e3d499201909dd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umpire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umpire/package.nix b/pkgs/by-name/um/umpire/package.nix
index 862e916fde63..4f12dd9f9fa9 100644
--- a/pkgs/by-name/um/umpire/package.nix
+++ b/pkgs/by-name/um/umpire/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "umpire";
-  version = "2025.12.0";
+  version = "2026.07.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "LLNL";
     repo = "umpire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9lGI5SKpDIIzZvsG/yKopfXS1PuHOQB9bwSuML2Xh/8=";
+    hash = "sha256-ZYF0/O+TkeqWhxSNvJFSAav778zSLml8rANcgadNNx8=";
     fetchSubmodules = true;
   };
 
