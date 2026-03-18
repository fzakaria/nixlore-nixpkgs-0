From: "Myxogastria0808" <r.rstudio.c@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] elmPackages.elm-watch: fix maintainers
Date: Wed, 18 Mar 2026 06:52:29 +0000
Message-ID: <500939.patch.c9d8b936175c@nixpkgs.nixlore.dev>
In-Reply-To: <500939@nixpkgs.nixlore.dev>
References: <500939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500939/commits/c9d8b936175cbdf4596808911236d967e064e37c
X-GitHub-Login: Myxogastria0808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-watch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
index ad4c5583dd46..1290b5325dd5 100644
--- a/pkgs/development/compilers/elm/packages/elm-watch/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
@@ -48,7 +48,7 @@ buildNpmPackage (finalAttrs: {
     description = "`elm make` in watch mode. Fast and reliable";
     homepage = "https://github.com/lydell/elm-watch";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "elm-watch";
     platforms = lib.platforms.all;
   };
