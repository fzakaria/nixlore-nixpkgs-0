From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vastai: 1.5.6 -> 1.8.2
Date: Sun, 27 Sep 2026 20:36:32 +0000
Message-ID: <567636.patch.738a39b82d40@nixpkgs.nixlore.dev>
In-Reply-To: <567636@nixpkgs.nixlore.dev>
References: <567636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567636/commits/738a39b82d409ceb2d4568d34f3b22056e6049fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vastai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vastai/package.nix b/pkgs/by-name/va/vastai/package.nix
index 5719427d8cc7..e103959fac1d 100644
--- a/pkgs/by-name/va/vastai/package.nix
+++ b/pkgs/by-name/va/vastai/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "vastai";
-  version = "1.5.6";
+  version = "1.8.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "vast-ai";
     repo = "vast-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ovxFLPBPHJi/DMauS0Yuk9HWfcS+K/gJTAwPf/MLdoA=";
+    hash = "sha256-vkw1DKITaFW/TzLmabn+07LS6/qsL9JrYZFGGHkPUnw=";
   };
 
   patches = [
