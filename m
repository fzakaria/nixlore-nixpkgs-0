From: "swarzarossa" <14350773+swarzarossa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: 6.17.0 -> 6.18.1
Date: Fri, 21 Aug 2026 16:55:22 +0000
Message-ID: <555139.patch.d9766271fe68@nixpkgs.nixlore.dev>
In-Reply-To: <555139@nixpkgs.nixlore.dev>
References: <555139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555139/commits/d9766271fe680e0feeeb588672ab94ec779caf0c
X-GitHub-Login: swarzarossa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubemx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index 3724ca671753..4796b9e8653a 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -14,13 +14,13 @@ let
   iconame = "STM32CubeMX";
   package = stdenvNoCC.mkDerivation rec {
     pname = "stm32cubemx";
-    version = "6.17.0";
+    version = "6.18.1";
 
     src = fetchzip {
       url = "https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${
         builtins.replaceStrings [ "." ] [ "" ] version
       }-lin.zip";
-      hash = "sha256-OroIcdvNzCm7lyL62zNm4sbDgUb+GgJW50mqE1M1KT4=";
+      hash = "sha256-Enpc4HFLjQRwovk8/9xCpDZZrmcRLlblY/RNqXbMbsM=";
       stripRoot = false;
     };
 
