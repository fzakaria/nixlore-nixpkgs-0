From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] nebula-de-esser: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:46 +0000
Message-ID: <571730.patch.8d528fab2862@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/8d528fab28627c263dbfdb4a6ea178048664c048
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nebula-de-esser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ne/nebula-de-esser/package.nix b/pkgs/by-name/ne/nebula-de-esser/package.nix
index d9ea155b74eb..919efe3bfc1a 100644
--- a/pkgs/by-name/ne/nebula-de-esser/package.nix
+++ b/pkgs/by-name/ne/nebula-de-esser/package.nix
@@ -31,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-swhj9JQsDCFYzB/+qKffcdcIOAZ1HXmrgZ/Iy/rxG1M=";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   nativeBuildInputs = [
     pkg-config
