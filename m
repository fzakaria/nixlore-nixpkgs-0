From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose-desktop: 1.47.0 -> 1.49.0
Date: Mon, 07 Sep 2026 11:50:09 +0000
Message-ID: <560858.patch.42bf24e887ed@nixpkgs.nixlore.dev>
In-Reply-To: <560858@nixpkgs.nixlore.dev>
References: <560858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560858/commits/42bf24e887ed623db3f6391898b5a081c8c94310
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on goose-cli update to 1.49.0 (pnpmDeps hash bumped for new deps).

https://github.com/aaif-goose/goose/releases/tag/v1.49.0

Assisted-by: OpenCode + GLM 5.3 Flash
---
 pkgs/by-name/go/goose-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index d43dad10bd1d..01680a6f7579 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-suVaAsK8bzsb2nNbvlhb/lMjs3Q2fiKRo3TSpome6tI=";
+    hash = "sha256-FpnWCJsytxJ5w9yqWayU2ZNDCm7RgubU34ouIeNWqfA=";
   };
 
   strictDeps = true;
@@ -187,7 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
       exec = "goose-desktop %U";
       icon = "goose-desktop";
       categories = [ "Development" ];
-      startupWMClass = "Goose";
+      startupWMClass = "goose";
       mimeTypes = [ "x-scheme-handler/goose" ];
     })
   ];
