From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 3.4.0 -> 3.4.1
Date: Tue, 02 Sep 2025 09:33:03 +0000
Message-ID: <439480.patch.6210584bab19@nixpkgs.nixlore.dev>
In-Reply-To: <439480@nixpkgs.nixlore.dev>
References: <439480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439480/commits/6210584bab194fdebfbd44a9631877f6c34ad30b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pysolfc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index 45db307465d3..fd16517e20ca 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -12,12 +12,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "3.4.0";
+  version = "3.4.1";
   format = "setuptools";
 
   src = fetchzip {
     url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-xMZaRW6NDrKfBaWEZNcvZD/OPOcpL83WLvI8vEK9NFw=";
+    hash = "sha256-jijrrWhj80n/XFKMFLptDZCsclIhdJHiTrX6CGjVju8=";
   };
 
   cardsets = stdenv.mkDerivation rec {
