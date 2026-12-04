From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] ocamlPackages.cmdliner: 2.1.1 -> 2.1.2
Date: Fri, 04 Dec 2026 11:45:15 +0000
Message-ID: <597473.patch.62e72a3c30f2@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/62e72a3c30f20d35b9b5ed6fd86b5737944d356f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114515.T9ADtcYV67VD6k0pFP9_93f5MdAiVJr1E7w2D5yp07c@z>

(cherry picked from commit b24fa6318cba3d58d393ba857fb1bcb6082b3deb)
---
 pkgs/development/ocaml-modules/cmdliner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
index 3c8900103c7c..fe17d9d50d5f 100644
--- a/pkgs/development/ocaml-modules/cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/cmdliner/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   ocaml,
-  version ? "2.1.1",
+  version ? "2.1.2",
 }:
 
 stdenv.mkDerivation {
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
       {
         "1.0.4" = "sha256-XCqT1Er4o4mWosD4D715cP5HUfEEvkcMr6BpNT/ABMA=";
         "1.3.0" = "sha256-joGA9XO0QPanqMII2rLK5KgjhP7HMtInhNG7bmQWjLs=";
-        "2.1.1" = "sha256-Bbk40d709UxHgXjxmCgig0UQQx7ZjyrGfLTZCqEg1rY=";
+        "2.1.2" = "sha256-g5XmIAViTDHJ9y0OaITVyW/sa/LF6N6L9+hLddZii50=";
       }
       ."${version}";
   };
