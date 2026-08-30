From: "Thomas Gauthier" <thomas.gauthier.1@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypr-dynamic-cursors: 07-21 -> 08-06
Date: Sun, 30 Aug 2026 20:58:34 +0000
Message-ID: <558162.patch.8479b43d1328@nixpkgs.nixlore.dev>
In-Reply-To: <558162@nixpkgs.nixlore.dev>
References: <558162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558162/commits/8479b43d1328144a0bb9b8d161f60a011628350e
X-GitHub-Login: xdguser1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Thomas Gauthier <thomas.gauthier.1@tuta.com>
---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index 9b76af87d970..9962dddae4f4 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -7,13 +7,13 @@
 
 mkHyprlandPlugin {
   pluginName = "hypr-dynamic-cursors";
-  version = "0-unstable-2026-07-21";
+  version = "0-unstable-2026-08-06";
 
   src = fetchFromGitHub {
     owner = "VirtCode";
     repo = "hypr-dynamic-cursors";
-    rev = "f5ba36c7622098b53bf62ddb8ddf03b914abbdf8";
-    hash = "sha256-HKzJtEkafkWjTx35spDp6pm1oClN7vIipJ2wwU4ocNY=";
+    rev = "5a224284872208b5324759d535d65061043725de";
+    hash = "sha256-BQjuQplkQFA30/7evDxmEAvr2ArIG09JffEBQhuzo80=";
   };
 
   dontUseCmakeConfigure = true;
