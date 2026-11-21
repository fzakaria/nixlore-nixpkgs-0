From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.etils: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:09:27 +0000
Message-ID: <591501.patch.83972350e1ef@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/83972350e1efa48ca12d08ba59a25c81f15c2a8f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index e02cc4f9200d..4d43efb22d93 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   # build-system
-  flit-core,
+  flit-core_3,
 
   # optional-dependencies
   jupyter,
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TjIjswW+r5LCjv6mzLngKrAXm2uq1Scbus3Rdu/n7MU=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   optional-dependencies = lib.fix (self: {
     array-types = self.enp;
