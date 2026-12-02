From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.14.6 -> 1.14.7
Date: Wed, 02 Dec 2026 04:03:19 +0000
Message-ID: <596412.patch.2881c1d112d5@nixpkgs.nixlore.dev>
In-Reply-To: <596412@nixpkgs.nixlore.dev>
References: <596412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596412/commits/2881c1d112d55d3affeb80f0ada34257b185ec89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bf9c28bbee31a3dcd51b1baf0933d2143b3f36c)
---
 pkgs/by-name/si/sing-box/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 59833e696577..1cddf5ccd39d 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.6";
+  version = "1.14.7";
 
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ljSllUK2d2cbemUhvdokdC7ULIfWW8o0k076yJ0fedY=";
+    hash = "sha256-fyeKsi8t/Cl3vSnNw0gJt97+7aYPt/iidL6lsbrqVzw=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-Vsqy2G/HJ9Kzoek3yciJPoOqRyH0b24rWNxQXCnjuZw=";
+  vendorHash = "sha256-dOD9escZgUuaA17Y+SYDeP/IbPvNJ0xdZi+SCQeWfqo=";
 
   tags = [
     "with_gvisor"
