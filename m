From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] ivpn-service: drop redundant update script
Date: Thu, 22 Oct 2026 22:07:21 +0000
Message-ID: <577550.patch.c24282b91330@nixpkgs.nixlore.dev>
In-Reply-To: <577550@nixpkgs.nixlore.dev>
References: <577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577550/commits/c24282b91330b6337d2f01007f17b43915583a3f
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d633cae73b72cf70737f5f78db3e755dbd83f884)
---
 pkgs/by-name/iv/ivpn-service/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 2a012785f548..5756d53a9da3 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -14,7 +14,6 @@
   gawk,
   util-linux,
   liboqs,
-  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn-service";
@@ -109,8 +108,6 @@ buildGoModule (finalAttrs: {
       }
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Official IVPN Desktop app service daemon";
     homepage = "https://www.ivpn.net/apps";
