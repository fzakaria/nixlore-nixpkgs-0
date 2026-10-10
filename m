From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.systemrdl-compiler: 1.32.2 -> 1.33.0
Date: Sat, 10 Oct 2026 10:57:05 +0000
Message-ID: <572450.patch.e24bd8af7cc9@nixpkgs.nixlore.dev>
In-Reply-To: <572450@nixpkgs.nixlore.dev>
References: <572450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572450/commits/e24bd8af7cc9ad83ee600b3e633b09a83376c382
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/systemrdl-compiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systemrdl-compiler/default.nix b/pkgs/development/python-modules/systemrdl-compiler/default.nix
index 4c655d0df55e..9ab733fc6278 100644
--- a/pkgs/development/python-modules/systemrdl-compiler/default.nix
+++ b/pkgs/development/python-modules/systemrdl-compiler/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "systemrdl-compiler";
-  version = "1.32.2";
+  version = "1.33.0";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SystemRDL";
     repo = "systemrdl-compiler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Dx6WxSzGaZxwRzXR/bjfZSU7TsvTYNVN0NaK3qQ7eo=";
+    hash = "sha256-XlZ54SJGnIjRhRHTbEjSzKxDVwKRGskOJf/jDbEhnM4=";
   };
 
   build-system = [
