From: "bleetube" <github@blee.tube>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lnd: remove bleetube as maintainer
Date: Wed, 02 Sep 2026 19:09:03 +0000
Message-ID: <559248.patch.1a10a8ac909c@nixpkgs.nixlore.dev>
In-Reply-To: <559248@nixpkgs.nixlore.dev>
References: <559248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559248/commits/1a10a8ac909c2f3a25f5690f88e0288d20cb9125
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnd/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index b86528c0c924..fc9a13f49daf 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -48,7 +48,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/lightningnetwork/lnd";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      bleetube
       cypherpunk2140
       prusnak
     ];
