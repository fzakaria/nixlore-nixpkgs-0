From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for Lomiri
Date: Sat, 03 Oct 2026 13:43:00 +0000
Message-ID: <569806.patch.f80d6e482605@nixpkgs.nixlore.dev>
In-Reply-To: <569806@nixpkgs.nixlore.dev>
References: <569806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569806/commits/f80d6e482605a11696921a1a765f325e912172b5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/lomiri/development/lomiri-app-launch/default.nix | 4 ++--
 .../lomiri/services/lomiri-url-dispatcher/default.nix         | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
index bfec47a37e61..1fd5fbfebe0a 100644
--- a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
+++ b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
@@ -19,7 +19,7 @@
   pkg-config,
   properties-cpp,
   python3,
-  systemd,
+  systemdLibs,
   ubports-click,
   validatePkgConfig,
   zeitgeist,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri-api
     lttng-ust
     properties-cpp
-    systemd
+    systemdLibs
     ubports-click
     zeitgeist
   ];
diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
index 786dbeac64fb..57c0cdea8996 100644
--- a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
@@ -24,7 +24,7 @@
   qtwayland,
   runtimeShell,
   sqlite,
-  systemd,
+  systemdLibs,
   wrapQtAppsHook,
 }:
 
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri-app-launch
     lomiri-ui-toolkit
     sqlite
-    systemd
+    systemdLibs
     libxkbcommon
   ];
 
