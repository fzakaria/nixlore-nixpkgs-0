From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.21.0-Beta -> 0.21.1-Beta
Date: Wed, 01 Jul 2026 11:11:12 +0000
Message-ID: <537371.patch.10e32b246331@nixpkgs.nixlore.dev>
In-Reply-To: <537371@nixpkgs.nixlore.dev>
References: <537371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537371/commits/10e32b246331afe06831b193a11a8f973e7a8bff
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 1584bd32feb6..67473ca2c954 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.21.0-Beta";
+  version = "0.21.1-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-z55eInxpFr+ZjyG2lottTZE9VyD0YVEZfZnjZ32w/c8=";
+    sha256 = "sha256-PXLVRAVsM+Zp+i3LAol9UoITxBE8DwI+qb0U5z6JvD0=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
