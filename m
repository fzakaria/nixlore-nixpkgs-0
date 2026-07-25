From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astropy-healpix: 1.1.3 -> 2.0.1
Date: Sat, 25 Jul 2026 21:02:58 +0000
Message-ID: <545755.patch.2c3fdcee2750@nixpkgs.nixlore.dev>
In-Reply-To: <545755@nixpkgs.nixlore.dev>
References: <545755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545755/commits/2c3fdcee27506eecf89ba0df322ff652e38b05bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy-healpix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
index 82131eb28075..688540ea70dc 100644
--- a/pkgs/development/python-modules/astropy-healpix/default.nix
+++ b/pkgs/development/python-modules/astropy-healpix/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "astropy-healpix";
-  version = "1.1.3";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "astropy_healpix";
-    hash = "sha256-9SDYOr6CFdPo4aN7K9kRce42pvVfEQ1aLbhj112Bs7c=";
+    hash = "sha256-Dj8clAZMRdp3mQDLkMk433rvmakkq7I+64k7FlQOd+Y=";
   };
 
   build-system = [
