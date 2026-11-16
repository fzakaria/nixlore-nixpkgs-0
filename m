From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.preshed: 3.0.13 -> 3.0.15
Date: Mon, 16 Nov 2026 05:19:18 +0000
Message-ID: <588899.patch.c8c6ab468dba@nixpkgs.nixlore.dev>
In-Reply-To: <588899@nixpkgs.nixlore.dev>
References: <588899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588899/commits/c8c6ab468dba97f9ccab376d0fd2f302b57350e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/preshed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
index dff6b8941e9c..0d51c8b30ae3 100644
--- a/pkgs/development/python-modules/preshed/default.nix
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "preshed";
-  version = "3.0.13";
+  version = "3.0.15";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-119xi7/ZfpkveCfg+n+vapG92cki1bqktQ1icxOWy4k=";
+    hash = "sha256-R8bM2eK1Y59Zg6FkW7Jw6IEpZMA/I+mJ7nmWxkaR/cg=";
   };
 
   nativeBuildInputs = [ cython_3_2 ];
