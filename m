From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] jellyfin-mpv-shim, python3Packages.python-mpv-jsonipc: add connor-grady as maintainer
Date: Fri, 30 Oct 2026 15:49:59 +0000
Message-ID: <581026.patch.8119f6121730@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026/commits/8119f6121730d81df63257fd66d7e3d983d17bcc
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix                | 5 ++++-
 .../python-modules/python-mpv-jsonipc/default.nix            | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index f466652c34d1..b33c7084c676 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -116,7 +116,10 @@ python3Packages.buildPythonApplication rec {
       # Static Grain
       unlicense
     ];
-    maintainers = with lib.maintainers; [ jojosch ];
+    maintainers = with lib.maintainers; [
+      connor-grady
+      jojosch
+    ];
     mainProgram = "jellyfin-mpv-shim";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
index 735eb655469a..50ab98a643a2 100644
--- a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
+++ b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/iwalton3/python-mpv-jsonipc";
     description = "Python API to MPV using JSON IPC";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ connor-grady ];
   };
 })
