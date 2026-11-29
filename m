From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray: 2026.07.0 -> 2026.09.0
Date: Sun, 29 Nov 2026 19:10:17 +0000
Message-ID: <595176.patch.f38d8aecef24@nixpkgs.nixlore.dev>
In-Reply-To: <595176@nixpkgs.nixlore.dev>
References: <595176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595176/commits/f38d8aecef24d6895cb5163b018b9b6bdcce73c2
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xarray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 38b494325cd2..dba58f7a2e30 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xarray";
-  version = "2026.07.0";
+  version = "2026.09.0";
   pyproject = true;
   # Needed mainly for pytestFlags with spaces
 
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pydata";
     repo = "xarray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dj6V/HkHRm1kjHlAHUjN7pGCa1ioW11o1fdKUyxI8e0=";
+    hash = "sha256-CnYBZiebBkW+5AlsdQKWsCybwXyrPSokkn6tuiktCGg=";
   };
 
   postPatch = ''
