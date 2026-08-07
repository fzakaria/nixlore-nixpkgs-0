From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] idevicerestore: fix version date
Date: Fri, 07 Aug 2026 01:27:23 +0000
Message-ID: <550063.patch.8b55029ab9bb@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/8b55029ab9bb5763251faeef63989a9d81afe177
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libimobiledevice/idevicerestore/commit/45145e9fdc8458022c61a4b87bd029b866d5bcdc was made at 2026-06-25
---
 pkgs/by-name/id/idevicerestore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/id/idevicerestore/package.nix b/pkgs/by-name/id/idevicerestore/package.nix
index 5174a524df2d..0788387ba625 100644
--- a/pkgs/by-name/id/idevicerestore/package.nix
+++ b/pkgs/by-name/id/idevicerestore/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "idevicerestore";
-  version = "1.0.0-unstable-2026-07-26";
+  version = "1.0.0-unstable-2026-06-25";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
