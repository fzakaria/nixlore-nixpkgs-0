From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nodtool: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:49 +0000
Message-ID: <571730.patch.d0338773a3d2@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/d0338773a3d2ebc8951edfdec2333d4d7269652e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodtool/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/no/nodtool/package.nix b/pkgs/by-name/no/nodtool/package.nix
index 1d6e554e48c2..939531f14dd0 100644
--- a/pkgs/by-name/no/nodtool/package.nix
+++ b/pkgs/by-name/no/nodtool/package.nix
@@ -70,7 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   nativeInstallCheckInputs = [
     versionCheckHook
