From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: remove yvnth as maintainer
Date: Mon, 16 Nov 2026 15:06:09 +0000
Message-ID: <589056.patch.0c9727218c45@nixpkgs.nixlore.dev>
In-Reply-To: <589056@nixpkgs.nixlore.dev>
References: <589056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589056/commits/0c9727218c453b15b12bd971a9b29a445a949d38
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mango: remove yvnth as maintainer
---
 nixos/modules/programs/wayland/mango.nix | 2 --
 pkgs/by-name/ma/mango/package.nix        | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
index 493e1e82019f..32066a84d703 100644
--- a/nixos/modules/programs/wayland/mango.nix
+++ b/nixos/modules/programs/wayland/mango.nix
@@ -48,8 +48,6 @@ in
       };
     };
 
-    meta.maintainers = with lib.maintainers; [ yvnth ];
-
     # Set up the session for Display Managers (GDM, SDDM, etc.)
     services.displayManager.sessionPackages = [ cfg.package ];
   };
diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 6974c51992f4..38d003f9b87d 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -80,9 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       hustlerone
-      samiser
-      yvnth
       ryand56
+      samiser
     ];
     platforms = lib.platforms.linux;
   };
