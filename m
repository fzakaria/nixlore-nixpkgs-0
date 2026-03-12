From: "Ernst Solms" <es@powl.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: 6.15.0 -> 6.17.0
Date: Thu, 12 Mar 2026 15:14:08 +0000
Message-ID: <499281.patch.e7a847d2cd5c@nixpkgs.nixlore.dev>
In-Reply-To: <499281@nixpkgs.nixlore.dev>
References: <499281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499281/commits/e7a847d2cd5c623456eaef5b706e877bfe2b8423
X-GitHub-Login: swarzarossa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubemx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index 4e542ddbdf3b..3724ca671753 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -14,13 +14,13 @@ let
   iconame = "STM32CubeMX";
   package = stdenvNoCC.mkDerivation rec {
     pname = "stm32cubemx";
-    version = "6.15.0";
+    version = "6.17.0";
 
     src = fetchzip {
       url = "https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${
         builtins.replaceStrings [ "." ] [ "" ] version
       }-lin.zip";
-      hash = "sha256-50P+/uvNH3NN1UN+T3RxGgR8QYBIgBDA56mAEU4BipI=";
+      hash = "sha256-OroIcdvNzCm7lyL62zNm4sbDgUb+GgJW50mqE1M1KT4=";
       stripRoot = false;
     };
 
