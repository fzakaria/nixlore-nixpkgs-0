From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: remove inactive maintainer
Date: Sun, 23 Aug 2026 23:24:35 +0000
Message-ID: <555891.patch.ed11b0659357@nixpkgs.nixlore.dev>
In-Reply-To: <555891@nixpkgs.nixlore.dev>
References: <555891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555891/commits/ed11b0659357327e06af95332ac1c5e05f7eafdc
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last nixpkgs interaction for ilys (ilyist) was on 2025-07-31:
https://github.com/NixOS/nixpkgs/pull/429885#issuecomment-3140833146
---
 pkgs/by-name/mo/moonlight/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 3519d39df8c9..5b7a456b65c3 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [
-      ilys
       isabelroses
     ];
   };
