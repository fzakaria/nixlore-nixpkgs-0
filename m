From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestral: 1.9.5 -> 1.9.6.dev1
Date: Mon, 27 Oct 2025 06:50:24 +0000
Message-ID: <456101.patch.fb4ad7d1adbb@nixpkgs.nixlore.dev>
In-Reply-To: <456101@nixpkgs.nixlore.dev>
References: <456101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456101/commits/fb4ad7d1adbbe9f0d7556dd886d066a421f51e48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/maestral/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index de2b186f348c..938b7c380c6c 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "maestral";
-  version = "1.9.5";
+  version = "1.9.6.dev1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "SamSchott";
     repo = "maestral";
     tag = "v${version}";
-    hash = "sha256-xFSnJPKTAPXYa4FuqkFF5gLzGZ9TltNVDhyBnswiut4=";
+    hash = "sha256-8Oi5UJXzo+Ld/TF0NzHSAMfPPBo2ZZ3JYkNi23WWueg=";
   };
 
   build-system = [ setuptools ];
