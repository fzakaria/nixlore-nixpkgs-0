From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.astropy: add optional dependency uncompresspy
Date: Sat, 15 Nov 2025 20:49:56 +0000
Message-ID: <462040.patch.2cdf5e15b494@nixpkgs.nixlore.dev>
In-Reply-To: <462040@nixpkgs.nixlore.dev>
References: <462040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462040/commits/2cdf5e15b494757b2994a82e15344d2b29007d25
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index d8751b9e6c7d..ebc41c036919 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -40,6 +40,7 @@
   bottleneck,
   fsspec,
   s3fs,
+  uncompresspy,
 
   # testing
   pytestCheckHook,
@@ -112,6 +113,7 @@ buildPythonPackage rec {
       bottleneck
       fsspec
       s3fs
+      uncompresspy
     ]
     ++ self.recommended
     ++ self.ipython
