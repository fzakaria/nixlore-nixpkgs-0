From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/pantheon: Do not install onboard by default
Date: Sat, 15 Nov 2025 12:55:44 +0000
Message-ID: <461908.patch.ff28035782d6@nixpkgs.nixlore.dev>
In-Reply-To: <461908@nixpkgs.nixlore.dev>
References: <461908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461908/commits/ff28035782d6212fa57c91feb8db3481c7331d4c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/pantheon.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 9eca235f8740..adbda8212e8c 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -226,7 +226,6 @@ in
             gnome-menus
             adwaita-icon-theme
             gtk3.out # for gtk-launch program
-            onboard
             sound-theme-freedesktop
             xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
           ])
