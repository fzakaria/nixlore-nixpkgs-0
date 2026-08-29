From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] keypunch: remove duplicate maintainer entry
Date: Sat, 29 Aug 2026 16:22:15 +0000
Message-ID: <557740.patch.72402b97d81b@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/72402b97d81b4eef37861f7a107b419167880ca8
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getchoo is already part of the `gnome-circle` so no need to list them twice.
Removing the duplicate following https://github.com/NixOS/nixpkgs/pull/364181.
---
 pkgs/by-name/ke/keypunch/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
index 79037a250f39..d273eb300aa0 100644
--- a/pkgs/by-name/ke/keypunch/package.nix
+++ b/pkgs/by-name/ke/keypunch/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "keypunch";
     maintainers = with lib.maintainers; [
       tomasajt
-      getchoo
     ];
     teams = [ lib.teams.gnome-circle ];
     platforms = lib.platforms.linux;
