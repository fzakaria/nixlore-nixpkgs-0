From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ivpn-ui: 3.14.34 -> 3.15.0
Date: Thu, 04 Dec 2025 23:21:14 +0000
Message-ID: <467943.patch.d49f0ca80aad@nixpkgs.nixlore.dev>
In-Reply-To: <467943@nixpkgs.nixlore.dev>
References: <467943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467943/commits/d49f0ca80aad475076a54a921767bebd95502f35
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
index f55e3b12d323..f7d6444e82a8 100644
--- a/pkgs/by-name/iv/ivpn-ui/package.nix
+++ b/pkgs/by-name/iv/ivpn-ui/package.nix
@@ -10,7 +10,7 @@
   ivpn-service,
 }:
 let
-  version = "3.14.34";
+  version = "3.15.0";
 in
 buildNpmPackage {
   pname = "ivpn-ui";
@@ -20,12 +20,12 @@ buildNpmPackage {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${version}";
-    hash = "sha256-Q96G5mJahJnXxpqJ8IF0oFie7l0Nd1p8drHH9NSpwEw=";
+    hash = "sha256-Y+oW/2WDkH/YydR+xSzEHPdCNKTmmsV4yEsju+OmDYE=";
   };
 
   sourceRoot = "source/ui";
 
-  npmDepsHash = "sha256-y/VxvSZUvcIuckJF87639i5pcVJLg8SDAbWmg5bO3/s=";
+  npmDepsHash = "sha256-OOBBUDJwTP2T/KqzJPRV+A9ncRmb14KBoAXqa0T6c58=";
 
   nativeBuildInputs = [
     copyDesktopItems
