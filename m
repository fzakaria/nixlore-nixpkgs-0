From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-settings: 3.5.1 -> 3.5.2
Date: Fri, 25 Sep 2026 23:15:16 +0000
Message-ID: <566999.patch.54ef68c1622b@nixpkgs.nixlore.dev>
In-Reply-To: <566999@nixpkgs.nixlore.dev>
References: <566999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566999/commits/54ef68c1622b942b95175036c31f721998258d18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ida-settings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-settings/default.nix b/pkgs/development/python-modules/ida-settings/default.nix
index 1dbe81d800a7..d9edb6adf864 100644
--- a/pkgs/development/python-modules/ida-settings/default.nix
+++ b/pkgs/development/python-modules/ida-settings/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-settings";
-  version = "3.5.1";
+  version = "3.5.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "williballenthin";
     repo = "ida-settings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-InMHWKshBwkx1xrr6yW/K6EmmifUzuRFGJZhwpwVYqc=";
+    hash = "sha256-GSBMUmkafioskIjGVP78Jl0lhCgY+Yg7bWVG6bjWn8k=";
   };
 
   postPatch = ''
