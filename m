From: "Andrew Shuttleworth Fowler" <ashuttleworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linecast: 2.1.0 -> 2.2.0
Date: Mon, 31 Aug 2026 22:56:44 +0000
Message-ID: <558608.patch.d299ae042965@nixpkgs.nixlore.dev>
In-Reply-To: <558608@nixpkgs.nixlore.dev>
References: <558608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558608/commits/d299ae042965b29d81ffb48ac8d4f4904b9e6f61
X-GitHub-Login: ashuttl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ashuttl/linecast/blob/v2.2.0/CHANGELOG.md

Also adds the upstream author as a co-maintainer.

Assisted-by: Claude Code (Claude Fable 5, claude-fable-5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01NZASK72nW5CSqygTZXx8bM
---
 pkgs/by-name/li/linecast/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 271a56056efe..e175cf7a426d 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linecast";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ashuttl";
     repo = "linecast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9y84PWXiwRh+yXN5rkM3K4269+qNer94oQ1SPpBbI4c=";
+    hash = "sha256-NjuA/WNUi+4NcPiFr3R0Nl163IHQwaMHfK71QTSAYsk=";
   };
 
   build-system = [
@@ -67,6 +67,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
         version = finalAttrs.version;
       };
     };
-    maintainers = with lib.maintainers; [ KristijanZic ];
+    maintainers = with lib.maintainers; [
+      KristijanZic
+      ashuttl
+    ];
   };
 })
