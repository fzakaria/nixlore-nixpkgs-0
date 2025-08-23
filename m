From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.virtualenv: 20.33.1 -> 20.34.0
Date: Sat, 23 Aug 2025 08:21:26 +0000
Message-ID: <436121.patch.470953dcff4d@nixpkgs.nixlore.dev>
In-Reply-To: <436121@nixpkgs.nixlore.dev>
References: <436121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436121/commits/470953dcff4d915c579f88953e8b2bc76e810a30
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/virtualenv/blob/20.34.0/docs/changelog.rst
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/virtualenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 5d26d7d54820..81861e0b5e5c 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "virtualenv";
-  version = "20.33.1";
+  version = "20.34.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-G0RHjZ4mGz+4uqXnSgyjvA4F8hqjYWe/nL+FDlQnZbg=";
+    hash = "sha256-RIFbLJ3ufthuOHuEKoTyC5P39Bf5WIbKGZanKkE46xo=";
   };
 
   nativeBuildInputs = [
