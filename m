From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: 2.7.0 -> 2.9.2
Date: Wed, 30 Sep 2026 10:07:50 +0000
Message-ID: <568558.patch.24f3671262d8@nixpkgs.nixlore.dev>
In-Reply-To: <568558@nixpkgs.nixlore.dev>
References: <568558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568558/commits/24f3671262d89e402332331b10317e4221d4561e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linecast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 7eb4016533df..d8db8e609d4c 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -9,7 +9,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linecast";
-  version = "2.7.0";
+  version = "2.9.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ashuttl";
     repo = "linecast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mZqcI9Um5CwTNw5KDyFxSb1BvSeo1yyOHotTOIQeAiI=";
+    hash = "sha256-/+LPNmfpLvAPC6xxQRXx/rOrcpZixyCJ/VCvKW9hI18=";
   };
 
   build-system = [
