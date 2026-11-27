From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxel: 3.0.1 -> 3.0.4
Date: Fri, 27 Nov 2026 12:14:06 +0000
Message-ID: <594077.patch.4e6e133b512a@nixpkgs.nixlore.dev>
In-Reply-To: <594077@nixpkgs.nixlore.dev>
References: <594077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594077/commits/4e6e133b512a41f6327018e50cfe6ac340219c1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyxel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
index 19111a334687..598582964a79 100644
--- a/pkgs/by-name/py/pyxel/package.nix
+++ b/pkgs/by-name/py/pyxel/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyxel";
-  version = "3.0.1";
+  version = "3.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kitao";
     repo = "pyxel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jMpCfam23zK7qdj8sdYH5V82GY7A8l6DSVJmJRkuhlM=";
+    hash = "sha256-oQtHcws7vUM4ZIiVeN7H6+TCeHuCwzGzhjtiXwEN1w0=";
   };
 
   cargoRoot = "crates";
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       version
       cargoRoot
       ;
-    hash = "sha256-T+AtF9HHJGiA01eVWVlkiTwuipSJV6nTaNkmQvPNfMg=";
+    hash = "sha256-q4lL3PtELEHkNbycxzjm6VbDrTWCHsXTzDghpuvtMTk=";
   };
 
   buildAndTestSubdir = "python";
