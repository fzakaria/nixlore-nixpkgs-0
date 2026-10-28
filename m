From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: 1.4.7 -> 1.4.8
Date: Wed, 28 Oct 2026 08:43:02 +0000
Message-ID: <579970.patch.c3626d3eff7f@nixpkgs.nixlore.dev>
In-Reply-To: <579970@nixpkgs.nixlore.dev>
References: <579970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579970/commits/c3626d3eff7f1f88337798ebed95322b4672591a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aristocratos/btop/releases/tag/v1.4.8
Diff: https://github.com/aristocratos/btop/compare/v1.4.7...v1.4.8
(cherry picked from commit 2d9734a249cb9388c3c613ef1a3eae78d393bbb8)
---
 pkgs/by-name/bt/btop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
index 1d52d0885475..6c849ce56144 100644
--- a/pkgs/by-name/bt/btop/package.nix
+++ b/pkgs/by-name/bt/btop/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btop";
-  version = "1.4.7";
+  version = "1.4.8";
 
   src = fetchFromGitHub {
     owner = "aristocratos";
     repo = "btop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3gECGBSWcGTYQkUlD4X2zrxZVvH2x2xfh5zdZ2jJbDQ=";
+    hash = "sha256-NujxQ6d8K+cRlwPfcoJk9XC0GDeh6Omx8x+WkCbxTcs=";
   };
 
   nativeBuildInputs = [
