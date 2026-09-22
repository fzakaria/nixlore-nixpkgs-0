From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mango: add yvnth as maintainer
Date: Tue, 22 Sep 2026 20:46:03 +0000
Message-ID: <565999.patch.ccd93b75ce0b@nixpkgs.nixlore.dev>
In-Reply-To: <565999@nixpkgs.nixlore.dev>
References: <565999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565999/commits/ccd93b75ce0bef4b84b48705aaa86c09ba5ac9d0
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/mango.nix | 2 ++
 pkgs/by-name/ma/mango/package.nix        | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
index 32066a84d703..493e1e82019f 100644
--- a/nixos/modules/programs/wayland/mango.nix
+++ b/nixos/modules/programs/wayland/mango.nix
@@ -48,6 +48,8 @@ in
       };
     };
 
+    meta.maintainers = with lib.maintainers; [ yvnth ];
+
     # Set up the session for Display Managers (GDM, SDDM, etc.)
     services.displayManager.sessionPackages = [ cfg.package ];
   };
diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 6a24b2fb5ed8..a2251bf3f2cf 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       hustlerone
       samiser
+      yvnth
     ];
     platforms = lib.platforms.linux;
   };
