From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: nodejs_22 -> nodejs
Date: Mon, 02 Nov 2026 20:00:49 +0000
Message-ID: <582386.patch.2026f3e10507@nixpkgs.nixlore.dev>
In-Reply-To: <582386@nixpkgs.nixlore.dev>
References: <582386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582386/commits/2026f3e105070be580d586b59d51331bc08cc28c
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super-productivity/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 4b9b34ae9c9c..175153a40858 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -10,21 +10,17 @@
   prefetch-npm-deps,
   rsync,
   stdenv,
-  nodejs_22,
   rustPlatform,
   cacert,
   cargo,
 }:
 let
   electron = electron_44;
-  nodejs = nodejs_22;
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
   version = "19.3.1";
 
-  inherit nodejs;
-
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
