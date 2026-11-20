From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf-bin: 3.12.1 -> 3.14.0
Date: Fri, 20 Nov 2026 23:39:52 +0000
Message-ID: <591070.patch.7486f9f16305@nixpkgs.nixlore.dev>
In-Reply-To: <591070@nixpkgs.nixlore.dev>
References: <591070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591070/commits/7486f9f16305299f8684c364c63550047c61e761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/werf-bin/package.nix b/pkgs/by-name/we/werf-bin/package.nix
index 305277b584ae..16c74795bfe0 100644
--- a/pkgs/by-name/we/werf-bin/package.nix
+++ b/pkgs/by-name/we/werf-bin/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "werf-bin";
-  version = "3.12.1";
+  version = "3.14.0";
   __structuredAttrs = true;
 
   src =
@@ -18,15 +18,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     {
       aarch64-darwin = fetchurl {
         url = mkUrl "darwin-arm64";
-        hash = "sha256-mOccviRNa7qXIyD7PtYVLeNlzuWARh7cTEyGaHdGDVY=";
+        hash = "sha256-GHcixvC+SFPGWP0IJxWz5sjFnP318gd798vUDMrMaV8=";
       };
       aarch64-linux = fetchurl {
         url = mkUrl "linux-arm64";
-        hash = "sha256-52jN0fAlFkgGTF7K7JKxM89ZCny9R8Ibc6S2kuYCuaA=";
+        hash = "sha256-J4PgW1aa9zJJkDI9vcItdXm8D3KgRJRbaUSyOO+QIMc=";
       };
       x86_64-linux = fetchurl {
         url = mkUrl "linux-amd64";
-        hash = "sha256-yIvN9jIOc4iH/K++/gYO3C09tPtWYsdmilHTg47Wtvc=";
+        hash = "sha256-jHdV+OYRw2q0ofClP8sGNxeA92UsBRIz9iqTv38Yb84=";
       };
     }
     .${system} or (throw "Unsupported system: ${system}");
