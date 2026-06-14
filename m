From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 3.4.1 -> 3.6.0
Date: Sun, 14 Jun 2026 12:18:08 +0000
Message-ID: <531638.patch.7bd27efb2347@nixpkgs.nixlore.dev>
In-Reply-To: <531638@nixpkgs.nixlore.dev>
References: <531638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531638/commits/7bd27efb23475246481c9b67b8268f53dc198faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pysolfc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index 38b6787cae30..a8f6511cc7f9 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -12,12 +12,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "3.4.1";
+  version = "3.6.0";
   format = "setuptools";
 
   src = fetchzip {
     url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-jijrrWhj80n/XFKMFLptDZCsclIhdJHiTrX6CGjVju8=";
+    hash = "sha256-4GXPtst2fVxBr11XS7+oma5qeNxQ6O4CQEndvTBFBXM=";
   };
 
   cardsets = stdenv.mkDerivation rec {
