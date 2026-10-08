From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] emmylua-doc-cli: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:20 +0000
Message-ID: <571730.patch.b650b3b3fdf1@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/b650b3b3fdf1029f9b79ea55be3d488a67167093
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmylua-doc-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/em/emmylua-doc-cli/package.nix b/pkgs/by-name/em/emmylua-doc-cli/package.nix
index 434a6e6e84fd..cd3b822c3dc2 100644
--- a/pkgs/by-name/em/emmylua-doc-cli/package.nix
+++ b/pkgs/by-name/em/emmylua-doc-cli/package.nix
@@ -9,7 +9,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (emmylua-ls) version src cargoHash;
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   buildAndTestSubdir = "crates/emmylua_doc_cli";
 
