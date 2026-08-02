From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyatspi: 2.58.1 -> 2.58.2
Date: Sun, 02 Aug 2026 12:02:19 +0000
Message-ID: <548399.patch.475379778e69@nixpkgs.nixlore.dev>
In-Reply-To: <548399@nixpkgs.nixlore.dev>
References: <548399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548399/commits/475379778e690490d8d06c90cf1f0c1add30b41d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatspi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyatspi/default.nix b/pkgs/development/python-modules/pyatspi/default.nix
index 651805651b43..76769be723f7 100644
--- a/pkgs/development/python-modules/pyatspi/default.nix
+++ b/pkgs/development/python-modules/pyatspi/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "pyatspi";
-  version = "2.58.1";
+  version = "2.58.2";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/pyatspi/${lib.versions.majorMinor version}/pyatspi-${version}.tar.xz";
-    sha256 = "Px8HmTX5JlhDMQJcdTGFjetCJFyZO2USH09LAeawRTY=";
+    hash = "sha256-JFkOW2D+yN+1n80n0qkN5wNAYL4xjKP3dw4PmE8flOI=";
   };
 
   nativeBuildInputs = [
