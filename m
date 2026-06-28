From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] calamares-nixos-extensions: use renamed GNOME options
Date: Sun, 28 Jun 2026 09:20:26 +0000
Message-ID: <536241.patch.505042a43725@nixpkgs.nixlore.dev>
In-Reply-To: <536241@nixpkgs.nixlore.dev>
References: <536241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536241/commits/505042a43725350dec24809b5808d68f9b06e33d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the newer `services.displayManager.gdm` and
`services.desktopManager.gnome` options instead of the deprecated
`services.xserver.*` options.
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
 
