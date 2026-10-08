From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vastai: 1.8.2 -> 1.8.3
Date: Thu, 08 Oct 2026 03:44:46 +0000
Message-ID: <571599.patch.2d614ad9bec6@nixpkgs.nixlore.dev>
In-Reply-To: <571599@nixpkgs.nixlore.dev>
References: <571599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571599/commits/2d614ad9bec62bd15e021c565e977b0fccc1ab60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vastai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vastai/package.nix b/pkgs/by-name/va/vastai/package.nix
index e103959fac1d..0311046ab27b 100644
--- a/pkgs/by-name/va/vastai/package.nix
+++ b/pkgs/by-name/va/vastai/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "vastai";
-  version = "1.8.2";
+  version = "1.8.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "vast-ai";
     repo = "vast-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vkw1DKITaFW/TzLmabn+07LS6/qsL9JrYZFGGHkPUnw=";
+    hash = "sha256-+JDDzc002lSFay2TEXzaxsfbJpLJTMdw1WI1EzJBOmU=";
   };
 
   patches = [
