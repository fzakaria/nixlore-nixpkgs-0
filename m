From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: update dependency
Date: Mon, 17 Nov 2025 10:37:21 +0000
Message-ID: <462542.patch.37e416ca8c03@nixpkgs.nixlore.dev>
In-Reply-To: <462542@nixpkgs.nixlore.dev>
References: <462542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462542/commits/37e416ca8c033b5237ad0007629154308cadf375
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index c505bdb229b2..49e11a10cba4 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   gsettings-desktop-schemas,
   adwaita-icon-theme,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   gdk-pixbuf,
   makeDesktopItem,
   copyDesktopItems,
@@ -62,7 +62,7 @@ python3Packages.buildPythonApplication rec {
   dontWrapGApps = true;
   nativeBuildInputs = [
     python3Packages.pyinstaller
-    wrapGAppsHook3
+    wrapGAppsHook4
     copyDesktopItems
   ];
 
