From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakechroot: 2.20.1 -> master/2.20.1
Date: Tue, 18 Aug 2026 14:56:34 +0000
Message-ID: <553959.patch.cee6ed9f01aa@nixpkgs.nixlore.dev>
In-Reply-To: <553959@nixpkgs.nixlore.dev>
References: <553959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553959/commits/cee6ed9f01aa49c011fbbc12dc20ffdb067fe64e
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakechroot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fakechroot/package.nix b/pkgs/by-name/fa/fakechroot/package.nix
index c3a625c905ae..621fba590dcb 100644
--- a/pkgs/by-name/fa/fakechroot/package.nix
+++ b/pkgs/by-name/fa/fakechroot/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fakechroot";
-  version = "2.20.1";
+  version = "master/2.20.1";
 
   src = fetchFromGitHub {
     owner = "dex4er";
     repo = "fakechroot";
     rev = finalAttrs.version;
-    sha256 = "0xgnwazrmrg4gm30xjxdn6sx3lhqvxahrh6gmy3yfswxc30pmg86";
+    sha256 = "sha256-i6FIkX1+UBUOuVxtML3MRa9lYsA65MJT/khnjfjo7Ws=";
   };
 
   # Use patch from https://github.com/dex4er/fakechroot/pull/46 , remove once merged!
