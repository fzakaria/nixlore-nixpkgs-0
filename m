From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 3.4.1 -> 3.7.0
Date: Thu, 19 Nov 2026 10:32:15 +0000
Message-ID: <590328.patch.72b97b018daf@nixpkgs.nixlore.dev>
In-Reply-To: <590328@nixpkgs.nixlore.dev>
References: <590328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590328/commits/72b97b018dafe4c47febc9b54fc93ed214128765
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/py/pysolfc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index 38b6787cae30..2b7ae979b270 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -12,12 +12,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "3.4.1";
+  version = "3.7.0";
   format = "setuptools";
 
   src = fetchzip {
-    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-jijrrWhj80n/XFKMFLptDZCsclIhdJHiTrX6CGjVju8=";
+    url = "mirror://sourceforge/pysolfc/PySolFC/PySolFC-${version}/pysolfc-${version}.tar.xz";
+    hash = "sha256-bjEfGb/cdN9ZiP+m639ty5EXb3g4HqpXTEru0ucv4DI=";
   };
 
   cardsets = stdenv.mkDerivation rec {
