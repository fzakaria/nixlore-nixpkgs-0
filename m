From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstflint: 4.34.0-1 -> 4.34.0-2
Date: Thu, 20 Nov 2025 05:18:24 +0000
Message-ID: <463380.patch.1999af8a1b35@nixpkgs.nixlore.dev>
In-Reply-To: <463380@nixpkgs.nixlore.dev>
References: <463380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463380/commits/1999af8a1b35a5afb48377e1542af970774181fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstflint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index b3e6426eedd4..dd76b77d42db 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -28,11 +28,11 @@ stdenv.mkDerivation rec {
   pname = "mstflint";
 
   # if you update the version of this package, also update the input hash in mstflint_access!
-  version = "4.34.0-1";
+  version = "4.34.0-2";
 
   src = fetchurl {
     url = "https://github.com/Mellanox/mstflint/releases/download/v${version}/mstflint-${version}.tar.gz";
-    hash = "sha256-MOFfbrjwnWXVskFCF2pgjf1Z8nkZV0l+CLfGWzxmmIg=";
+    hash = "sha256-py9e/m9ZlyH4bCDgM/NfdVQDQrAnCtRGH6tx3VDn9u8=";
   };
 
   nativeBuildInputs = [
