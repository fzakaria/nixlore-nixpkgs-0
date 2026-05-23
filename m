From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ivpn-service: drop redundant update script
Date: Sat, 23 May 2026 20:50:41 +0000
Message-ID: <523461.patch.d633cae73b72@nixpkgs.nixlore.dev>
In-Reply-To: <523461@nixpkgs.nixlore.dev>
References: <523461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523461/commits/d633cae73b72cf70737f5f78db3e755dbd83f884
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
