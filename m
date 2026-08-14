From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] calamares-nixos-extensions: use renamed GNOME options
Date: Fri, 14 Aug 2026 14:42:20 +0000
Message-ID: <552667.patch.39cab9b2a1db@nixpkgs.nixlore.dev>
In-Reply-To: <552667@nixpkgs.nixlore.dev>
References: <552667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552667/commits/39cab9b2a1db9ffaae2096843057b6e8c894116f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the newer `services.displayManager.gdm` and
`services.desktopManager.gnome` options instead of the deprecated
`services.xserver.*` options.

(cherry picked from commit 505042a43725350dec24809b5808d68f9b06e33d)
---
 .../ca/calamares-nixos-extensions/src/modules/nixos/main.py   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 3f4794914b81..b7c57c222a87 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -118,8 +118,8 @@ cfglocaleextra = """  i18n.extraLocaleSettings = {
 """
 
 cfggnome = """  # Enable the GNOME Desktop Environment.
-  services.xserver.displayManager.gdm.enable = true;
-  services.xserver.desktopManager.gnome.enable = true;
+  services.displayManager.gdm.enable = true;
+  services.desktopManager.gnome.enable = true;
 
 """
 
