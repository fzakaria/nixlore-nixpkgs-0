From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: 1.10 -> 1.11.1
Date: Tue, 25 Nov 2025 19:34:28 +0000
Message-ID: <465035.patch.964f91a1cd0a@nixpkgs.nixlore.dev>
In-Reply-To: <465035@nixpkgs.nixlore.dev>
References: <465035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465035/commits/964f91a1cd0afb924fe8d61abcf5693a346b509c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/devenv/releases/tag/v1.11
https://github.com/cachix/devenv/releases/tag/v1.11.1
---
 pkgs/by-name/de/devenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 68bb00547367..6549f573011d 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  version = "1.10";
+  version = "1.11.1";
   devenvNixVersion = "2.30.4";
 
   devenv_nix =
@@ -43,10 +43,10 @@ rustPlatform.buildRustPackage {
     owner = "cachix";
     repo = "devenv";
     tag = "v${version}";
-    hash = "sha256-rsb+6Wca43guzLL4Czoc89L394ZW9JZF2MShxaz2Sx4=";
+    hash = "sha256-xfvW7aF2bDXDXzUeaSOXE+bARfcDbf4YCMVfNp8DTv0=";
   };
 
-  cargoHash = "sha256-Wt47YdBEtFXQACk1ByDwQyXzHU4/nGVQKY7gaZeQrQ4=";
+  cargoHash = "sha256-jv/JwSdVMvL5ymO/1NxLNGbJ2Ly2QrVLGQHNTnSPpc0=";
 
   buildAndTestSubdir = "devenv";
 
