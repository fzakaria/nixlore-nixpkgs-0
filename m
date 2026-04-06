From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: drop my maintainership
Date: Mon, 06 Apr 2026 12:55:34 +0000
Message-ID: <507263.patch.07118263475d@nixpkgs.nixlore.dev>
In-Reply-To: <507263@nixpkgs.nixlore.dev>
References: <507263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507263/commits/07118263475d4d9b7b1ed7824d930972fb54e1a8
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the Nixpkgs policy says that this expression SHOULD contain a falsehood, drop its maintainership, it still has other committers notified about it anyway.
---
 pkgs/by-name/li/libsodium/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index 070adede4a31..13406c36fd14 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
       mdaniels5757
-      raskin
     ];
     teams = [ lib.teams.security-review ];
     pkgConfigModules = [ "libsodium" ];
