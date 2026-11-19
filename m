From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-actions-lock: 0.4.1 -> 0.5.1
Date: Thu, 19 Nov 2026 22:55:46 +0000
Message-ID: <590649.patch.d629eab9bfaa@nixpkgs.nixlore.dev>
In-Reply-To: <590649@nixpkgs.nixlore.dev>
References: <590649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590649/commits/d629eab9bfaa6ea6a36250f1d1f9f97830766431
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/github/gh-actions-lock/releases/tag/v0.5.1
---
 pkgs/by-name/gh/gh-actions-lock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
index 79ba9449856a..b2c6ced980c6 100644
--- a/pkgs/by-name/gh/gh-actions-lock/package.nix
+++ b/pkgs/by-name/gh/gh-actions-lock/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gh-actions-lock";
-  version = "0.4.1";
+  version = "0.5.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "github";
     repo = "gh-actions-lock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9jU5NmBFZayhOX8ifc+aMDhaIQ4XVPlLI/dPUoQuzNw=";
+    hash = "sha256-Uc8t/gld8TliEtm6Ns6JMWMezSrIbfmMdmncBpUpbgw=";
   };
 
   # debug.ReadBuildInfo does not provide version information in buildGoModule.
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
       --replace-fail 'return info.Main.Version' 'return "v${finalAttrs.version}"'
   '';
 
-  vendorHash = "sha256-MS0GDAo/COikI5LwfgNPR83MhY6fAFg+Lpmzkv86X3M=";
+  vendorHash = "sha256-nclp2xIDB+icrtLUAyEU8oGVFVDU1/Wrrkp0wMsSsUM=";
 
   ldflags = [
     "-s"
