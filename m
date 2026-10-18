From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprlandPlugins.hypr-dynamic-cursors: 0-unstable-07-21 -> 0-unstable-10-05
Date: Sun, 18 Oct 2026 01:06:18 +0000
Message-ID: <575456.patch.1324da290fb3@nixpkgs.nixlore.dev>
In-Reply-To: <575456@nixpkgs.nixlore.dev>
References: <575456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575456/commits/1324da290fb3c866f4faba63f81dc867b8a61195
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index 9b76af87d970..8412f33f5f9b 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -7,13 +7,13 @@
 
 mkHyprlandPlugin {
   pluginName = "hypr-dynamic-cursors";
-  version = "0-unstable-2026-07-21";
+  version = "0-unstable-2026-10-05";
 
   src = fetchFromGitHub {
     owner = "VirtCode";
     repo = "hypr-dynamic-cursors";
-    rev = "f5ba36c7622098b53bf62ddb8ddf03b914abbdf8";
-    hash = "sha256-HKzJtEkafkWjTx35spDp6pm1oClN7vIipJ2wwU4ocNY=";
+    rev = "2a8d0b735328d874a78ca93b2f201649f712a74a";
+    hash = "sha256-PSt/SRtemvsoGYNFJ7YLiXGxT8EJe3AhmGwt5Vt79aA=";
   };
 
   dontUseCmakeConfigure = true;
