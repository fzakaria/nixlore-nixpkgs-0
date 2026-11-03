From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-actions-lock: 0.2.0 -> 0.4.1
Date: Tue, 03 Nov 2026 09:44:37 +0000
Message-ID: <582608.patch.1a6898b9f094@nixpkgs.nixlore.dev>
In-Reply-To: <582608@nixpkgs.nixlore.dev>
References: <582608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582608/commits/1a6898b9f094290a211cb547ecfe772fa0eb91c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-actions-lock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
index 51addddfb833..35425125a9cb 100644
--- a/pkgs/by-name/gh/gh-actions-lock/package.nix
+++ b/pkgs/by-name/gh/gh-actions-lock/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gh-actions-lock";
-  version = "0.2.0";
+  version = "0.4.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "github";
     repo = "gh-actions-lock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EzS0oBdWpmyOI5EEaSVSwwT2FPX3vDz+njZVjx2AtyY=";
+    hash = "sha256-9jU5NmBFZayhOX8ifc+aMDhaIQ4XVPlLI/dPUoQuzNw=";
   };
 
   # debug.ReadBuildInfo does not provide version information in buildGoModule.
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
       --replace-fail 'return info.Main.Version' 'return "v${finalAttrs.version}"'
   '';
 
-  vendorHash = "sha256-3+EtwkvhN42bce978L2t1vP9t0l+zIlf4jDIteWP93A=";
+  vendorHash = "sha256-MS0GDAo/COikI5LwfgNPR83MhY6fAFg+Lpmzkv86X3M=";
 
   ldflags = [
     "-s"
