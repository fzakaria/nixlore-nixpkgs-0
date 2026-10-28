From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-desktop-viewer: 0.7.0 -> 0.9.0
Date: Wed, 28 Oct 2026 07:03:15 +0000
Message-ID: <579947.patch.fb62ea9fee3a@nixpkgs.nixlore.dev>
In-Reply-To: <579947@nixpkgs.nixlore.dev>
References: <579947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579947/commits/fb62ea9fee3ab90195d8d3e732070b4444ea714e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index ee092038cb0f..83c182a00e51 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "otel-desktop-viewer";
-  version = "0.7.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "CtrlSpice";
     repo = "otel-desktop-viewer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gw+ltjXfeTc3ky0YJnW1UbC2aw0MVHT7Hq2V4sloZqA=";
+    hash = "sha256-F9kDQ13evMIeI+FHZO8LPKb8WKx1P/4Xoq0+fNKAaRI=";
   };
 
   # NOTE: This project uses Go workspaces, but 'buildGoModule' does not support
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   #
   # cf. https://github.com/NixOS/nixpkgs/issues/203039
   proxyVendor = true;
-  vendorHash = "sha256-UKX62smyNTMW/6vqGNH1we5HS7irtEI/snlXJvzqUkQ=";
+  vendorHash = "sha256-N6PgfZsrJQ9GjzIdZBeavWVVsh3tjhcL6b7BmruN6LM=";
 
   ldflags = [
     "-s"
