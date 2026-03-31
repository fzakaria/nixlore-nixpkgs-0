From: "Sapi" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/sway: Fix lint
Date: Tue, 31 Mar 2026 15:03:41 +0000
Message-ID: <505372.patch.100582aac910@nixpkgs.nixlore.dev>
In-Reply-To: <505372@nixpkgs.nixlore.dev>
References: <505372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505372/commits/100582aac9108a4e66db0684bb66d61b3fb4911d
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index ac362bf9ba82..2ed8d2e11762 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -98,7 +98,6 @@ in
 
     enablePortals = lib.mkEnableOption "Enabled GTK and WLR xdg portals";
 
-
     xwayland.enable = lib.mkEnableOption "XWayland" // {
       default = true;
     };
