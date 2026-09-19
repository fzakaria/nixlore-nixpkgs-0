From: "mm14141" <278230841+mm14141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: 2.3.3 -> 2.6.1
Date: Sat, 19 Sep 2026 00:14:22 +0000
Message-ID: <564751.patch.292f885b2c37@nixpkgs.nixlore.dev>
In-Reply-To: <564751@nixpkgs.nixlore.dev>
References: <564751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564751/commits/292f885b2c376bfb48e14cb63dba76c9db2f041c
X-GitHub-Login: mm14141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linecast/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 5117bd85955b..58fe54a358ac 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -4,11 +4,12 @@
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
+  bashInteractive,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linecast";
-  version = "2.3.3";
+  version = "2.6.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ashuttl";
     repo = "linecast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4ddHtUpmRw/ed56WwjTrZL/3W6sKqUYbzAN3lL7XAy8=";
+    hash = "sha256-Z8aO32j2em2ctW2cEv5Xxo4rc9gS8dDH8GMYx1yiEps=";
   };
 
   build-system = [
@@ -34,6 +35,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
+    bashInteractive
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
