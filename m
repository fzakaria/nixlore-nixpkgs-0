From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shap: 0.52.0 -> 0.54.1
Date: Thu, 16 Oct 2025 17:45:27 +0000
Message-ID: <452662.patch.7669432f31d9@nixpkgs.nixlore.dev>
In-Reply-To: <452662@nixpkgs.nixlore.dev>
References: <452662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452662/commits/7669432f31d99d749d1b03b1f5b4975d4e15afbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index 8e010ce39a0b..55b42d059384 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shap";
-  version = "0.52.0";
+  version = "0.54.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     owner = "slundberg";
     repo = "shap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/U/FdJlsLcu4m1X4R5rr4S7Q79L57Q6MKIVQppW/LR0=";
+    hash = "sha256-XEUAHX2zsuFDmR5b634Rb4on9BuTnjq0TDcoRGcQ6v8=";
   };
 
   build-system = [
