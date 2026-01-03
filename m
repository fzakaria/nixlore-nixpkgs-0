From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] polychromatic: move to by-name
Date: Sat, 03 Jan 2026 01:41:58 +0000
Message-ID: <476463.patch.abe9c02e412a@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/abe9c02e412a65159197067ce02d5a545655e149
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polychromatic/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/polychromatic/package.nix b/pkgs/by-name/po/polychromatic/package.nix
index 507d14663f6f..6c81de45df6d 100644
--- a/pkgs/by-name/po/polychromatic/package.nix
+++ b/pkgs/by-name/po/polychromatic/package.nix
@@ -10,7 +10,7 @@
   wrapGAppsHook3,
   libayatana-appindicator,
   libxcb,
-  qt6Packages,
+  qt6,
   ibus,
   usbutils,
   psmisc,
@@ -48,11 +48,11 @@ python3Packages.buildPythonApplication rec {
     ninja
     sassc
     wrapGAppsHook3
-    qt6Packages.wrapQtAppsHook
-    qt6Packages.qtbase
+    qt6.wrapQtAppsHook
+    qt6.qtbase
   ];
 
-  buildInputs = [ qt6Packages.qtwayland ];
+  buildInputs = [ qt6.qtwayland ];
 
   propagatedBuildInputs =
     with python3Packages;
