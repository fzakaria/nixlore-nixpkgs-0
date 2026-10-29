From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mysql-connector-python: 26.7.0 -> 26.10.0
Date: Thu, 29 Oct 2026 19:38:18 +0000
Message-ID: <580648.patch.7b5215f0a86b@nixpkgs.nixlore.dev>
In-Reply-To: <580648@nixpkgs.nixlore.dev>
References: <580648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580648/commits/7b5215f0a86baac3849370c5778f32817ef858b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mysql-connector-python/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mysql-connector-python/default.nix b/pkgs/development/python-modules/mysql-connector-python/default.nix
index 76b3249ecd32..2e08682d93aa 100644
--- a/pkgs/development/python-modules/mysql-connector-python/default.nix
+++ b/pkgs/development/python-modules/mysql-connector-python/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "mysql-connector-python";
-  version = "26.7.0";
+  version = "26.10.0";
   format = "setuptools";
 
   setupPyBuildFlags = [
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "mysql";
     repo = "mysql-connector-python";
     tag = version;
-    hash = "sha256-om4YSh4pHDjs7VrflkLq2+lY79F9uapJl1ktz40Hmrg=";
+    hash = "sha256-VJgdfGlhl8YPoB3E8hhmQz2hV8JBCQWhZTDzCzyb8zk=";
   };
 
   sourceRoot = "${src.name}/mysql-connector-python";
