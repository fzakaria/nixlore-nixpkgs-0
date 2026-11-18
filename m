From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-monitors: 0.9.0 -> 0.9.2
Date: Wed, 18 Nov 2026 07:07:51 +0000
Message-ID: <589781.patch.6956c1040b86@nixpkgs.nixlore.dev>
In-Reply-To: <589781@nixpkgs.nixlore.dev>
References: <589781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589781/commits/6956c1040b867566dc6729d349f8533f55a0631b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyprland-monitors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-monitors/default.nix b/pkgs/development/python-modules/hyprland-monitors/default.nix
index c32040664027..3f73a3e27697 100644
--- a/pkgs/development/python-modules/hyprland-monitors/default.nix
+++ b/pkgs/development/python-modules/hyprland-monitors/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hyprland-monitors";
-  version = "0.9.0";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlueManCZ";
     repo = "hyprland-monitors";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7nrLBsU7QacSf5l0Y/LgegfHtx2qHBNCJUBz0cc3dLE=";
+    hash = "sha256-V6v3Sgn10A4dVqFLDXDgCye71Dd7YVGvg7oKr8/g6/w=";
   };
 
   build-system = [ hatchling ];
