From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astyle: 3.6.19 -> 3.6.20
Date: Sun, 25 Oct 2026 01:38:28 +0000
Message-ID: <578594.patch.5e9109838bf4@nixpkgs.nixlore.dev>
In-Reply-To: <578594@nixpkgs.nixlore.dev>
References: <578594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578594/commits/5e9109838bf4977f77f68b335b72576a1b0d124e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astyle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index 0596b9013fa7..9fa95d7f9a10 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "astyle";
-  version = "3.6.19";
+  version = "3.6.20";
 
   src = fetchurl {
     url = "mirror://sourceforge/astyle/astyle-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-rl703fH4goi8yPbVMmZwf4CoH8xt7PTaX+XI5CCgqxw=";
+    hash = "sha256-sFjz4XYzTbplR3/RJhBdPfTquelU6rHHa1aM1TcM++k=";
   };
 
   nativeBuildInputs = [ cmake ];
