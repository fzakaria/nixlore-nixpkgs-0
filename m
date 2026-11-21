From: "Redhawk18" <redhawk@redhawkcodes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edopro: remove redhawk as a maintainer
Date: Sat, 21 Nov 2026 01:04:40 +0000
Message-ID: <591109.patch.65e928c8f411@nixpkgs.nixlore.dev>
In-Reply-To: <591109@nixpkgs.nixlore.dev>
References: <591109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591109/commits/65e928c8f411a77afc7362f8b4d8d7d046f325f2
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edopro/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index d3970d5dea77..8f9920f34b30 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -55,7 +55,6 @@ let
 
   maintainers = with lib.maintainers; [
     OPNA2608
-    redhawk
   ];
 
   deps = import ./deps.nix;
