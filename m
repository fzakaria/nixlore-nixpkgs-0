From: "Henry M" <poacherGoneWild@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: Adds `pkgs` attribute to shell extensions
Date: Thu, 25 Sep 2025 02:31:23 +0000
Message-ID: <445927.patch.bf1711c0403c@nixpkgs.nixlore.dev>
In-Reply-To: <445927@nixpkgs.nixlore.dev>
References: <445927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445927/commits/bf1711c0403c51af6604d294575b20a6934c5dab
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This configuration was invalid as none of the packages were prefaced with the `pkgs` attribute.
---
 nixos/modules/services/desktop-managers/gnome.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/gnome.md b/nixos/modules/services/desktop-managers/gnome.md
index 1fa248761ada..114bd9e63124 100644
--- a/nixos/modules/services/desktop-managers/gnome.md
+++ b/nixos/modules/services/desktop-managers/gnome.md
@@ -113,9 +113,9 @@ You can install them like any other package:
 ```nix
 {
   environment.systemPackages = [
-    gnomeExtensions.dash-to-dock
-    gnomeExtensions.gsconnect
-    gnomeExtensions.mpris-indicator-button
+    pkgs.gnomeExtensions.dash-to-dock
+    pkgs.gnomeExtensions.gsconnect
+    pkgs.gnomeExtensions.mpris-indicator-button
   ];
 }
 ```
