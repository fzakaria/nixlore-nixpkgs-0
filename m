From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioipp: 0.21.0 -> 0.21.1
Date: Sun, 15 Nov 2026 06:41:25 +0000
Message-ID: <588486.patch.54e8f9df4f29@nixpkgs.nixlore.dev>
In-Reply-To: <588486@nixpkgs.nixlore.dev>
References: <588486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588486/commits/54e8f9df4f29a126834525c115fd25d292de056a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
index 503500b15a6f..d832fccc0252 100644
--- a/pkgs/development/python-modules/aioipp/default.nix
+++ b/pkgs/development/python-modules/aioipp/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioipp";
-  version = "0.21.0";
+  version = "0.21.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "brianegge";
     repo = "aioipp";
     tag = finalAttrs.version;
-    hash = "sha256-v/99CJiQhzUQhwcwBN/SfqL1VDdkJqjEX+j8fzx0EmE=";
+    hash = "sha256-jqOSUYHbf/TonO5fHO+Cy99wIiRxmjRUb+PlQMN9/88=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
