From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] cosh: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:13 +0000
Message-ID: <571730.patch.fcc19c29b828@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/fcc19c29b828df2e3d776515a2e1c14abb7e3244
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosh/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index 8abeb32f3aef..43058ac4d7cb 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-TkplRyPkJLcj4ynGB1BfOHdpk2U+MkHV6ctVsLO5Nuw=";
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     pkg-config
