From: "Redhawk18" <redhawk@redhawkcodes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] edopro: remove redhawk as a maintainer
Date: Wed, 25 Nov 2026 10:07:42 +0000
Message-ID: <592968.patch.b1437d3893ad@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/b1437d3893ad8b9c1de620379ebb5c2162ae8eea
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65e928c8f411a77afc7362f8b4d8d7d046f325f2)
---
 pkgs/by-name/ed/edopro/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index b1cbf4532474..194289f508e6 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -54,7 +54,6 @@ let
 
   maintainers = with lib.maintainers; [
     OPNA2608
-    redhawk
   ];
 
   deps = import ./deps.nix;
