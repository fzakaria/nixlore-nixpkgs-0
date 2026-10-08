From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] emmylua-check: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:19 +0000
Message-ID: <571730.patch.aebd9f89f19a@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/aebd9f89f19aeb7fc848b989259e962884722bb1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmylua-check/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/em/emmylua-check/package.nix b/pkgs/by-name/em/emmylua-check/package.nix
index a9158839db4a..f3835be8c1a7 100644
--- a/pkgs/by-name/em/emmylua-check/package.nix
+++ b/pkgs/by-name/em/emmylua-check/package.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (emmylua-ls) version src cargoHash;
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   nativeBuildInputs = [
     pkg-config
