From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] manifold: 3.1.1 -> 3.2.0
Date: Tue, 15 Jul 2025 21:58:32 +0000
Message-ID: <425590.patch.fecfe143d770@nixpkgs.nixlore.dev>
In-Reply-To: <425590@nixpkgs.nixlore.dev>
References: <425590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425590/commits/fecfe143d77075bd87d0f2f756cf915cbbc9eb57
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elalish/manifold/compare/v3.1.1...v3.2.0
---
 pkgs/by-name/ma/manifold/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 119fc497c73c..2dc418ed4d60 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "manifold";
-  version = "3.1.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "elalish";
     repo = "manifold";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-dCCTjWRjXSyuEDxGI9ZS2UTmLdZVSmDOmHFnhox3N+4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tcEjgOU90tYnlZDedHJvnqWFDDtXGx64G80wnWz4lBI=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Geometry library for topological robustness";
     homepage = "https://github.com/elalish/manifold";
+    changelog = "https://github.com/elalish/manifold/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       hzeller
