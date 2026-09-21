From: =?utf-8?q?Guillaume_Lef=C3=A8vre-Martin?= <91877885+glmlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwl: 0.8 -> 0.9
Date: Mon, 21 Sep 2026 07:05:55 +0000
Message-ID: <565434.patch.5c95172feb49@nixpkgs.nixlore.dev>
In-Reply-To: <565434@nixpkgs.nixlore.dev>
References: <565434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565434/commits/5c95172feb49ccc6582715cf3c93860bdc2e5195
X-GitHub-Login: glmlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index a91f2bedc620..d5b84654c7de 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -14,7 +14,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  wlroots_0_19,
+  wlroots_0_20,
   writeText,
   libxcb-wm,
   xwayland,
@@ -39,13 +39,13 @@
 assert withCustomConfigH -> (configH != null);
 stdenv.mkDerivation (finalAttrs: {
   pname = "dwl";
-  version = "0.8";
+  version = "0.9";
 
   src = fetchFromCodeberg {
     owner = "dwl";
     repo = "dwl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-J76L5ZOCYgfcY08wH5cSLG+UdgDrv50lQyEnJNqDkXI=";
+    hash = "sha256-PYBOi/A9n1611XBEaZW9PolSfjwe1KWoI2VbVrS2s0Q=";
   };
 
   nativeBuildInputs = [
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     wayland
     wayland-protocols
-    wlroots_0_19
+    wlroots_0_20
   ]
   ++ lib.optionals enableXWayland [
     libx11
