From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.astropy-healpix: add changelog to meta
Date: Sat, 24 Jan 2026 02:29:24 +0000
Message-ID: <483244.patch.47d695e688bb@nixpkgs.nixlore.dev>
In-Reply-To: <483244@nixpkgs.nixlore.dev>
References: <483244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483244/commits/47d695e688bb1271c1e288abcbc2721e38fda47d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy-healpix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
index f615cb28b932..b2463f7fecfd 100644
--- a/pkgs/development/python-modules/astropy-healpix/default.nix
+++ b/pkgs/development/python-modules/astropy-healpix/default.nix
@@ -52,6 +52,7 @@ buildPythonPackage rec {
   meta = {
     description = "BSD-licensed HEALPix for Astropy";
     homepage = "https://github.com/astropy/astropy-healpix";
+    changelog = "https://github.com/astropy/astropy-healpix/blob/v${version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.smaret ];
   };
