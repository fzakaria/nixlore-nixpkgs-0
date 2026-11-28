From: "Luna Borowska" <luna@borowska.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove sugar700
Date: Sat, 28 Nov 2026 12:17:38 +0000
Message-ID: <594555.patch.d372338d46bf@nixpkgs.nixlore.dev>
In-Reply-To: <594555@nixpkgs.nixlore.dev>
References: <594555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594555/commits/d372338d46bf13f5e75bb8b2a85c22d0f32bf7e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f6dbe9a6e622e9d5a09712f3ca6bfd573ac0c51)
---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/io/iocaine/package.nix | 1 -
 pkgs/by-name/sn/snes9x/package.nix  | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ad1c7f093c60..af688190b8e4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28816,12 +28816,6 @@
     githubId = 32478597;
     name = "Subin Kim";
   };
-  sugar700 = {
-    email = "sugar@sugar.lgbt";
-    github = "sugar700";
-    githubId = 1297598;
-    name = "sugar";
-  };
   suhr = {
     email = "suhr@i2pmail.org";
     github = "suhr";
diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
index 506a33ce60a8..05bb6ce7800a 100644
--- a/pkgs/by-name/io/iocaine/package.nix
+++ b/pkgs/by-name/io/iocaine/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://git.madhouse-project.org/iocaine/iocaine/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ sugar700 ];
     mainProgram = "iocaine";
   };
 })
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 5539a8e62f20..5b16691a90aa 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -155,7 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
       maintainers = with lib.maintainers; [
         qknight
         thiagokokada
-        sugar700
       ];
       platforms = lib.platforms.unix;
       broken = (withGtk && stdenv.hostPlatform.isDarwin);
