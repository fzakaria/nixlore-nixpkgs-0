From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clevercsv: fix build error
Date: Sun, 13 Sep 2026 09:58:20 +0000
Message-ID: <562842.patch.1329745f8927@nixpkgs.nixlore.dev>
In-Reply-To: <562842@nixpkgs.nixlore.dev>
References: <562842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562842/commits/1329745f8927dc0be872c25cf82a562780eda359
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clevercsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
index 4fe573c00257..0a77a9e04a11 100644
--- a/pkgs/development/python-modules/clevercsv/default.nix
+++ b/pkgs/development/python-modules/clevercsv/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 
   # dependencies
-  chardet,
+  chardet_5,
   regex,
   packaging,
 
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    chardet
+    chardet_5
     regex
     packaging
   ];
