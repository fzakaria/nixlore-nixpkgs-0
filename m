From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprprop: 0.1-unstable-2025-08-20 -> 0.1-unstable-2025-09-14
Date: Sun, 14 Sep 2025 20:46:25 +0000
Message-ID: <442993.patch.b12680686511@nixpkgs.nixlore.dev>
In-Reply-To: <442993@nixpkgs.nixlore.dev>
References: <442993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442993/commits/b1268068651173a1f2962237fce1438fae8832eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprprop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
index 8d695f0b26cf..0dce3d79aaa6 100644
--- a/pkgs/by-name/hy/hyprprop/package.nix
+++ b/pkgs/by-name/hy/hyprprop/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hyprprop";
-  version = "0.1-unstable-2025-08-20";
+  version = "0.1-unstable-2025-09-14";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "04721247f417256ca96acf28cdfe946cf1006263";
-    hash = "sha256-g7/g5o0spemkZCzPa8I21RgCmN0Kv41B5z9Z5HQWraY=";
+    rev = "9c4057e6f667e7f7cd043bc8ec3ee4a473f360f0";
+    hash = "sha256-2IURDzx2DQQtqCiPIRzuyI8HwGBamQ7USlzB6W1e6u8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hyprprop";
