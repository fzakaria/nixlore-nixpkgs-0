From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiounifi: 102 -> 103
Date: Sat, 05 Dec 2026 10:58:54 +0000
Message-ID: <597886.patch.c359b83af0a7@nixpkgs.nixlore.dev>
In-Reply-To: <597886@nixpkgs.nixlore.dev>
References: <597886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597886/commits/c359b83af0a713417f9d37cb8b6b0c8db63594a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiounifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiounifi/default.nix b/pkgs/development/python-modules/aiounifi/default.nix
index 3dc09d3a68d6..9889e8cf7faf 100644
--- a/pkgs/development/python-modules/aiounifi/default.nix
+++ b/pkgs/development/python-modules/aiounifi/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiounifi";
-  version = "102";
+  version = "103";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Kane610";
     repo = "aiounifi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iFt+eJD2Np9/GiJVJFpr+pY7rZFvNwY1e/j7PHUDKVg=";
+    hash = "sha256-AgV0/V5sEqg2QDic857UluWyeB1h+mnQNXBhItPxsS0=";
   };
 
   postPatch = ''
