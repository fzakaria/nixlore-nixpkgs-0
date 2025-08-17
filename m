From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opshin: 0.24.2 -> 0.24.3
Date: Sun, 17 Aug 2025 00:10:07 +0000
Message-ID: <434340.patch.1008fd6236dc@nixpkgs.nixlore.dev>
In-Reply-To: <434340@nixpkgs.nixlore.dev>
References: <434340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434340/commits/1008fd6236dcac69859d7f4eb0d990efdca21054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opshin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opshin/package.nix b/pkgs/by-name/op/opshin/package.nix
index 2ec2ab1add1d..932d2c00317c 100644
--- a/pkgs/by-name/op/opshin/package.nix
+++ b/pkgs/by-name/op/opshin/package.nix
@@ -17,7 +17,7 @@ in
 
 python3'.pkgs.buildPythonApplication rec {
   pname = "opshin";
-  version = "0.24.2";
+  version = "0.24.3";
 
   format = "pyproject";
 
@@ -25,7 +25,7 @@ python3'.pkgs.buildPythonApplication rec {
     owner = "OpShin";
     repo = "opshin";
     tag = version;
-    hash = "sha256-L0vWEXlghXssT9oUw5AYG3/4ALoB/NH90JV8Kdl2n30=";
+    hash = "sha256-2HfX4yNCVILGuztxwA1L+In+ZiSXLDaO+K9ccgHn3zw=";
   };
 
   propagatedBuildInputs = with python3'.pkgs; [
