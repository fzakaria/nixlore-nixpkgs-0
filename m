From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.dvc-webdav: 3.0.0 -> 3.0.1
Date: Fri, 30 Jan 2026 20:40:43 +0000
Message-ID: <485463.patch.a1cab00f2f27@nixpkgs.nixlore.dev>
In-Reply-To: <485463@nixpkgs.nixlore.dev>
References: <485463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485463/commits/a1cab00f2f27263ac35f610fea986b6016d942a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-webdav/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-webdav/default.nix b/pkgs/development/python-modules/dvc-webdav/default.nix
index e6b3dcffcd43..1e6d5d8641bb 100644
--- a/pkgs/development/python-modules/dvc-webdav/default.nix
+++ b/pkgs/development/python-modules/dvc-webdav/default.nix
@@ -10,12 +10,13 @@
 
 buildPythonPackage rec {
   pname = "dvc-webdav";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Zefu8uvINBWo3b3LV5vyGaN5fGfnpi1FaMXILeK2pQg=";
+    pname = "dvc_webdav";
+    inherit version;
+    hash = "sha256-PA0Er7CYWiwVbwtxn0uUN85KzTRmR9j2/uBDtekXx24";
   };
 
   # Prevent circular dependency
