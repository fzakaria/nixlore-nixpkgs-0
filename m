From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupdf: xcbuild not required
Date: Tue, 24 Mar 2026 08:02:43 +0000
Message-ID: <502961.patch.0e95b2a61aee@nixpkgs.nixlore.dev>
In-Reply-To: <502961@nixpkgs.nixlore.dev>
References: <502961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502961/commits/0e95b2a61aeeda0b4b3348fa025da991ec2a016f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 8decbcb600dd..0e14f518e7ba 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -35,7 +35,6 @@
   enablePython ? false,
   which,
   swig,
-  xcbuild,
   gitUpdater,
   enableBarcode ? false,
   # for passthru.tests
@@ -135,7 +134,6 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
-    xcbuild
   ];
 
   buildInputs = [
