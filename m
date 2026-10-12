From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstyle: 0.15.1 -> 0.15.2
Date: Mon, 12 Oct 2026 07:44:43 +0000
Message-ID: <573089.patch.f6080a784afe@nixpkgs.nixlore.dev>
In-Reply-To: <573089@nixpkgs.nixlore.dev>
References: <573089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573089/commits/f6080a784afe72bea63d0ffc11a8df37ec7e8b3b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/typstyle-rs/typstyle/releases/tag/v0.15.2
Diff: https://github.com/typstyle-rs/typstyle/compare/v0.15.1...v0.15.2
---
 pkgs/by-name/ty/typstyle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
index 40669de9bbf2..e8352acd2fdb 100644
--- a/pkgs/by-name/ty/typstyle/package.nix
+++ b/pkgs/by-name/ty/typstyle/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typstyle";
-  version = "0.15.1";
+  version = "0.15.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "typstyle-rs";
     repo = "typstyle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eqE3iHbzu5FBOmf4zZ0NMnvypYOHHoj/8FJBK5t5znQ=";
+    hash = "sha256-eQ6dZPYCI5/a3XhAzUnrlTajsX8KrxYcIKEVTxkkzh8=";
   };
 
-  cargoHash = "sha256-YiQJP+YxSBnMIZvu3dN2CZrz8APMRBJHxZp/Kx+5nfE=";
+  cargoHash = "sha256-KKnKOO4HAH/K3mibZcAOPihnL75Ot145+vz6IHnPX8w=";
 
   # Disabling tests requiring network access
   checkFlags = [
