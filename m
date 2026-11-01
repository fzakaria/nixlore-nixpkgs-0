From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-layer-shell: fix license
Date: Sun, 01 Nov 2026 14:09:49 +0000
Message-ID: <581771.patch.2fae2949dbf9@nixpkgs.nixlore.dev>
In-Reply-To: <581771@nixpkgs.nixlore.dev>
References: <581771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581771/commits/2fae2949dbf95098334a8d3f586afc9c6aab07bc
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/gt/gtk-layer-shell/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtk-layer-shell/package.nix b/pkgs/by-name/gt/gtk-layer-shell/package.nix
index 94a801f73aca..729e5cc52150 100644
--- a/pkgs/by-name/gt/gtk-layer-shell/package.nix
+++ b/pkgs/by-name/gt/gtk-layer-shell/package.nix
@@ -66,7 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library to create panels and other desktop components for Wayland using the Layer Shell protocol";
     mainProgram = "gtk-layer-demo";
     homepage = "https://github.com/wmww/gtk-layer-shell";
-    license = lib.licenses.lgpl3Plus;
+    license =
+      with lib.licenses;
+      AND [
+        lgpl3Plus
+        mit
+      ];
     maintainers = with lib.maintainers; [
       eonpatapon
       donovanglover
