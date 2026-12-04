From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tabbyapi: 0-unstable-2026-11-01 -> 0-unstable-2026-12-10
Date: Fri, 04 Dec 2026 18:17:30 +0000
Message-ID: <597598.patch.52e2223f7b48@nixpkgs.nixlore.dev>
In-Reply-To: <597598@nixpkgs.nixlore.dev>
References: <597598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597598/commits/52e2223f7b48133aac2583d34a368ea9793fd06a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabbyapi/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ta/tabbyapi/package.nix b/pkgs/by-name/ta/tabbyapi/package.nix
index f2641121b9df..974e9fea06a9 100644
--- a/pkgs/by-name/ta/tabbyapi/package.nix
+++ b/pkgs/by-name/ta/tabbyapi/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "tabbyapi";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theroyallab";
     repo = "tabbyAPI";
-    rev = "01f939c0ee10f10b5f5350047462effad01a4274";
-    hash = "sha256-Sgn7/WeLuby899gHpGNxnaTxsbYdq2yxpt3fNeLhpn8=";
+    rev = "5c1dcef04a1049481a7f1aad4b27a51f396f51f1";
+    hash = "sha256-vyZw7YR6oESzOZ8VVncehOCYKwk7thG6x9H7Hd8IFSg=";
   };
 
   build-system = with python3Packages; [
@@ -62,11 +62,11 @@ python3Packages.buildPythonApplication {
   '';
 
   optional-dependencies = with python3Packages; {
-    dev = [
-      ruff
-    ];
+    # dev = [
+    #   ruff
+    # ];
     extras = [
-      infinity-emb
+      # infinity-emb
       sentence-transformers
     ];
   };
