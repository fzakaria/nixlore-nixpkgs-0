From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topgrade: 17.17.0 -> 18.0.0
Date: Tue, 08 Dec 2026 12:16:28 +0000
Message-ID: <599216.patch.433be77851cf@nixpkgs.nixlore.dev>
In-Reply-To: <599216@nixpkgs.nixlore.dev>
References: <599216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599216/commits/433be77851cfe241ed82a281e5034889f63f3037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topgrade/package.nix b/pkgs/by-name/to/topgrade/package.nix
index 769c9294d758..9e5a63c9acd7 100644
--- a/pkgs/by-name/to/topgrade/package.nix
+++ b/pkgs/by-name/to/topgrade/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topgrade";
-  version = "17.17.0";
+  version = "18.0.0";
 
   src = fetchFromGitHub {
     owner = "topgrade-rs";
     repo = "topgrade";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0erAUiCOl2w6HUPmY1Hj9uwcXc7RAFN1dW+BPKBFnRA=";
+    hash = "sha256-Mgt4adhsbbMWtVCeB3DO843Hkwj8j1PK1j2MMJ5z+d0=";
   };
 
-  cargoHash = "sha256-FSU/o+vRDUMMjywwoRBZBXTjYDwRv4qQIjvv0HXD3zs=";
+  cargoHash = "sha256-YftPxkmmAs5LsmUQ2PlO0ozQXpKBQSnnpwOVvBlwADg=";
 
   nativeBuildInputs = [
     installShellFiles
