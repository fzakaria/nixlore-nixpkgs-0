From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.14.7 -> 1.14.8
Date: Sun, 06 Dec 2026 08:16:47 +0000
Message-ID: <598244.patch.4c392af95ee8@nixpkgs.nixlore.dev>
In-Reply-To: <598244@nixpkgs.nixlore.dev>
References: <598244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598244/commits/4c392af95ee8b6ac799cc9faf8ab60ea2827b45a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SagerNet/sing-box/compare/v1.14.7...v1.14.8
---
 pkgs/by-name/si/sing-box/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 30262167b465..4d226493e15e 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.7";
+  version = "1.14.8";
 
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fyeKsi8t/Cl3vSnNw0gJt97+7aYPt/iidL6lsbrqVzw=";
+    hash = "sha256-KqJyQ0AlfUpP2MW/9857FY16fcx6SPWeep0zppuJsRo=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-dOD9escZgUuaA17Y+SYDeP/IbPvNJ0xdZi+SCQeWfqo=";
+  vendorHash = "sha256-hvqr2E4OeW3fVr22DWKVbNZSaqQeDMi6ABMALTMi1ns=";
 
   tags = [
     "with_gvisor"
