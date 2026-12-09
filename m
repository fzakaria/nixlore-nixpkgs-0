From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydralauncher: 4.4.1 -> 4.4.3
Date: Wed, 09 Dec 2026 21:36:31 +0000
Message-ID: <600032.patch.ce47cd809c8d@nixpkgs.nixlore.dev>
In-Reply-To: <600032@nixpkgs.nixlore.dev>
References: <600032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600032/commits/ce47cd809c8d7f4d94ea144102db75ba62813988
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydralauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydralauncher/package.nix b/pkgs/by-name/hy/hydralauncher/package.nix
index 8eaadc51c278..6f1e4d564577 100644
--- a/pkgs/by-name/hy/hydralauncher/package.nix
+++ b/pkgs/by-name/hy/hydralauncher/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "hydralauncher";
-  version = "4.4.1";
+  version = "4.4.3";
   src = fetchurl {
     url = "https://github.com/hydralauncher/hydra/releases/download/v${version}/hydralauncher-${version}.AppImage";
-    hash = "sha256-zRy/rcz/1hP/JnnzwOQrP3M7DBEc3G8sd44QHu1XoKA=";
+    hash = "sha256-2NxZVH9U6tjem/yPz870q0gY86ccmqa6YemXbUXcPdE=";
   };
 
   appimageContents = appimageTools.extract { inherit pname src version; };
