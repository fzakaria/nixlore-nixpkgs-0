From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pngcheck: use shared zlib
Date: Sun, 15 Feb 2026 09:45:09 +0000
Message-ID: <490616.patch.66d19139eb38@nixpkgs.nixlore.dev>
In-Reply-To: <490616@nixpkgs.nixlore.dev>
References: <490616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490616/commits/66d19139eb38e7cea40482cb5dcc061ed37a4c28
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngcheck/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pn/pngcheck/package.nix b/pkgs/by-name/pn/pngcheck/package.nix
index 25f0e50bccf6..3d41663e4347 100644
--- a/pkgs/by-name/pn/pngcheck/package.nix
+++ b/pkgs/by-name/pn/pngcheck/package.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makefile = "Makefile.unx";
-  makeFlags = [ "ZPATH=${zlib.static}/lib" ];
 
   nativeBuildInputs = [ installShellFiles ];
 
