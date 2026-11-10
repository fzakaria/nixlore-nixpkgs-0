From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.16.6 -> 0.17.0
Date: Tue, 10 Nov 2026 06:50:52 +0000
Message-ID: <585951.patch.6cb21981c442@nixpkgs.nixlore.dev>
In-Reply-To: <585951@nixpkgs.nixlore.dev>
References: <585951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585951/commits/6cb21981c442f9969deccc8730257aa003fc6c77
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index b11ce002c811..18e6e5a4a61e 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.16.6";
+  version = "0.17.0";
 
   __structuredAttrs = true;
 
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "screwys";
     repo = "Rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Anm5iV/cd9Qw/xolZUQD3RpOfjaU9GOPwJY4zmoJ+bA=";
+    hash = "sha256-q7QGUUYxcJ20My9J/AIy1N7aagLrkQBXFuhh/BGbf+I=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-s+wUcvssyjL1nHTqAmqTgYe2ECxAqJyhZeD4PQg0Lu0=";
+    hash = "sha256-jvJQ1TP48AGW9g4JSKre+PoYVycwlnukeOrJnJLp7TI=";
   };
 
   strictDeps = true;
