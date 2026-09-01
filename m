From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-mixin: 0.2.3 -> 0.3.0
Date: Tue, 01 Sep 2026 00:11:29 +0000
Message-ID: <558625.patch.ad27dc8c108f@nixpkgs.nixlore.dev>
In-Reply-To: <558625@nixpkgs.nixlore.dev>
References: <558625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558625/commits/ad27dc8c108f01ddc414320a49916581d0d54e34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon-mixin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-mixin/default.nix b/pkgs/development/python-modules/colcon-mixin/default.nix
index d5a7b7bdb4f0..32d76d2ab668 100644
--- a/pkgs/development/python-modules/colcon-mixin/default.nix
+++ b/pkgs/development/python-modules/colcon-mixin/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "colcon-mixin";
-  version = "0.2.3";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-mixin";
     tag = version;
-    hash = "sha256-XQpRDBTtrFOOlCRXKVImUtwrwirO0ELWifUpfQuyrrY=";
+    hash = "sha256-MLK8ogTzlqi/5wgrS0gh9fm/oljk4BGvJwI9JrYj//M=";
   };
 
   build-system = [ setuptools ];
