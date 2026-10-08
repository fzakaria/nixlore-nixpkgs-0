From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] niri: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:47 +0000
Message-ID: <571730.patch.7e8c642ece7b@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/7e8c642ece7b7ecdbef0e180e88ab4d589448ccf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 7f3c7feab8eb..d75fc064115c 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -49,8 +49,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gfnalA3qI3a9h3PvsxgQLCrzapfjLLkxhTMJpwRh+ro=";
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     installShellFiles
     pkg-config
