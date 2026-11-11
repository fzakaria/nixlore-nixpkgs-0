From: "Kaleb Pace" <kaleb.pace@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-desktop-viewer: 0.5.0 -> 0.7.0
Date: Wed, 11 Nov 2026 23:27:59 +0000
Message-ID: <586965.patch.6308494f7393@nixpkgs.nixlore.dev>
In-Reply-To: <586965@nixpkgs.nixlore.dev>
References: <586965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586965/commits/6308494f73933276d357743390bc50d8b3e10ae8
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index 72c01d4efc57..ee092038cb0f 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "otel-desktop-viewer";
-  version = "0.5.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "CtrlSpice";
     repo = "otel-desktop-viewer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lNzipBHrRQWBrFMjT9JZw/w/2xS85I7Fhr/Hdmm1R84=";
+    hash = "sha256-gw+ltjXfeTc3ky0YJnW1UbC2aw0MVHT7Hq2V4sloZqA=";
   };
 
   # NOTE: This project uses Go workspaces, but 'buildGoModule' does not support
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   #
   # cf. https://github.com/NixOS/nixpkgs/issues/203039
   proxyVendor = true;
-  vendorHash = "sha256-ekUbD2qePCrJlIPq82tHZ07hI4CEePZkc2KLrD9Fz5s=";
+  vendorHash = "sha256-UKX62smyNTMW/6vqGNH1we5HS7irtEI/snlXJvzqUkQ=";
 
   ldflags = [
     "-s"
