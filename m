From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: remove unused dependency pcre
Date: Sun, 31 May 2026 08:03:16 +0000
Message-ID: <526239.patch.5c42ab074f2d@nixpkgs.nixlore.dev>
In-Reply-To: <526239@nixpkgs.nixlore.dev>
References: <526239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526239/commits/5c42ab074f2d404cd12bfa86deab9a8ff96a61cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85d26ae3a5f5b6f74601091ac75eb820331ca627)
---
 pkgs/by-name/we/wesnoth/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index 5f07b6c6f07d..c1b67c128435 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -17,7 +17,6 @@
   fribidi,
   dbus,
   libpng,
-  pcre,
   openssl,
   icu,
   lua5_4,
@@ -71,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     dbus
     libpng
-    pcre
     openssl
     icu
     lua
