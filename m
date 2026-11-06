From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-schema: 0.7.2 -> 0.8.2
Date: Fri, 06 Nov 2026 06:59:41 +0000
Message-ID: <583890.patch.c73e00be70f7@nixpkgs.nixlore.dev>
In-Reply-To: <583890@nixpkgs.nixlore.dev>
References: <583890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583890/commits/c73e00be70f7a9f82e04d322c244fd7756d370e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyprland-schema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-schema/default.nix b/pkgs/development/python-modules/hyprland-schema/default.nix
index e1eef5e55b0e..096a052c1b9b 100644
--- a/pkgs/development/python-modules/hyprland-schema/default.nix
+++ b/pkgs/development/python-modules/hyprland-schema/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hyprland-schema";
-  version = "0.7.2";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlueManCZ";
     repo = "hyprland-schema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ynmTlDGreez72X9jVOJ0z999LaefiCCe7REllRH83E=";
+    hash = "sha256-pgQzWJ34IhhEHGv5IAxqQzBNuAn/m3zRZW+Vq3BBXDI=";
   };
 
   build-system = [ hatchling ];
