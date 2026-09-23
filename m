From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.e2b: 2.49.1 -> 2.51.0
Date: Wed, 23 Sep 2026 01:15:35 +0000
Message-ID: <566059.patch.c34a22cca675@nixpkgs.nixlore.dev>
In-Reply-To: <566059@nixpkgs.nixlore.dev>
References: <566059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566059/commits/c34a22cca675266a33c04c1e25a2f56467bfddcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e2b/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index adf253f26d47..6d06c6f399e9 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "2.49.1";
+  version = "2.51.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     owner = "e2b-dev";
     repo = "E2B";
     tag = "@e2b/python-sdk@${finalAttrs.version}";
-    hash = "sha256-sM4/nJbgl3ACLl0WAW51mQVVguvwYuKRJlKMUTeoD1M=";
+    hash = "sha256-Q/DhYn2dyzXytgccC6QNBlvkhM+hxqgmMeKAsVlQJuk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
