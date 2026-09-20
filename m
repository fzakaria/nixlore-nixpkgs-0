From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: 2.6.1 -> 2.7.0
Date: Sun, 20 Sep 2026 11:29:37 +0000
Message-ID: <565215.patch.5054090a1a8e@nixpkgs.nixlore.dev>
In-Reply-To: <565215@nixpkgs.nixlore.dev>
References: <565215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565215/commits/5054090a1a8e6e2cf1f3a6cf0169860f4b2a46d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linecast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 58fe54a358ac..7eb4016533df 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -9,7 +9,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linecast";
-  version = "2.6.1";
+  version = "2.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ashuttl";
     repo = "linecast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z8aO32j2em2ctW2cEv5Xxo4rc9gS8dDH8GMYx1yiEps=";
+    hash = "sha256-mZqcI9Um5CwTNw5KDyFxSb1BvSeo1yyOHotTOIQeAiI=";
   };
 
   build-system = [
