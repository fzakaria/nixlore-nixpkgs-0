From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vanillatd: use 0-unstable-* version scheme
Date: Sat, 29 Aug 2026 22:12:37 +0000
Message-ID: <557836.patch.bdf74191599f@nixpkgs.nixlore.dev>
In-Reply-To: <557836@nixpkgs.nixlore.dev>
References: <557836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557836/commits/bdf74191599f263ec4d06c9e661d60b21cf9fdaa
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project doesn't look like it has releases, so let's
use the 0-unstable-* scheme here.

https://github.com/NixOS/nixpkgs/blob/322269c3592f3c46b8847501f2530a19f177f87b/pkgs/README.md#versioning
---
 pkgs/by-name/va/vanillatd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index 88e0392e85e4..ed43dbe8617d 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -33,7 +33,7 @@ assert lib.assertOneOf "appName" appName [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = appName;
-  version = "0.0.0";
+  version = "0-unstable-2024-06-27";
 
   src = fetchFromGitHub {
     owner = "TheAssemblyArmada";
