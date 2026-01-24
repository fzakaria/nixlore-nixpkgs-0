From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.astropy-healpix: modernize
Date: Sat, 24 Jan 2026 02:29:25 +0000
Message-ID: <483244.patch.af81598744c8@nixpkgs.nixlore.dev>
In-Reply-To: <483244@nixpkgs.nixlore.dev>
References: <483244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483244/commits/af81598744c8645a2442651cb6a3c474e56c424b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy-healpix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
index b2463f7fecfd..70d57afb49a9 100644
--- a/pkgs/development/python-modules/astropy-healpix/default.nix
+++ b/pkgs/development/python-modules/astropy-healpix/default.nix
@@ -24,14 +24,14 @@ buildPythonPackage rec {
     hash = "sha256-9SDYOr6CFdPo4aN7K9kRce42pvVfEQ1aLbhj112Bs7c=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     extension-helpers
     numpy
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     astropy
   ];
