From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] hyprpwcenter: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:07 +0000
Message-ID: <586289.patch.eb16400d821c@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/eb16400d821cb9b041c4f7706322269b4dab6316
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpwcenter/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpwcenter/package.nix b/pkgs/by-name/hy/hyprpwcenter/package.nix
index 473fb57b5c86..fd32d80d1227 100644
--- a/pkgs/by-name/hy/hyprpwcenter/package.nix
+++ b/pkgs/by-name/hy/hyprpwcenter/package.nix
@@ -4,14 +4,8 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  aquamarine,
-  cairo,
-  hyprgraphics,
   hyprtoolkit,
-  hyprutils,
-  libdrm,
   pipewire,
-  pixman,
 }:
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
@@ -31,14 +25,8 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    aquamarine
-    cairo
-    hyprgraphics
     hyprtoolkit
-    hyprutils
-    libdrm
     pipewire
-    pixman
   ];
 
   meta = {
