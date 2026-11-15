From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.arcmenu: 69.2 -> 70.0
Date: Sun, 15 Nov 2026 03:45:02 +0000
Message-ID: <588459.patch.e322e702bddf@nixpkgs.nixlore.dev>
In-Reply-To: <588459@nixpkgs.nixlore.dev>
References: <588459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588459/commits/e322e702bddf87be50b8a581f4340df015d6845e
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds GNOME 51 support.

Changelog: https://gitlab.com/arcmenu/ArcMenu/-/releases/v70.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/desktops/gnome/extensions/arcmenu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/arcmenu/default.nix b/pkgs/desktops/gnome/extensions/arcmenu/default.nix
index 185eeabd0e1d..ef253f648a66 100644
--- a/pkgs/desktops/gnome/extensions/arcmenu/default.nix
+++ b/pkgs/desktops/gnome/extensions/arcmenu/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-arcmenu";
-  version = "69.2";
+  version = "70.0";
 
   src = fetchFromGitLab {
     owner = "arcmenu";
     repo = "ArcMenu";
     rev = "v${version}";
-    hash = "sha256-BdvFeoXwGxFlBH1JqcSDAKMzN+wBEmZdsz+gXWxQF6Y=";
+    hash = "sha256-ir+N1SaR8g+b4CUW0VcTE3PLd7aUGz2coCDqgtZVT/A=";
   };
 
   patches = [
