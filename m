From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: 15.3.rel1 -> 15.3.rel2
Date: Fri, 09 Oct 2026 13:16:58 +0000
Message-ID: <572124.patch.d46ac9718cb5@nixpkgs.nixlore.dev>
In-Reply-To: <572124@nixpkgs.nixlore.dev>
References: <572124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572124/commits/d46ac9718cb59a3732a22e4fdfb8827815c962a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcc-arm-embedded-15/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
index 00c93775a945..97cd1bc25e9a 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcc-arm-embedded";
-  version = "15.3.rel1";
+  version = "15.3.rel2";
 
   src = fetchurl {
     url = "https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolchains-for-arm/packages/generic/gnu-toolchain/${finalAttrs.version}/arm-gnu-toolchain-${finalAttrs.version}-${platform}-arm-none-eabi.tar.xz";
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         aarch64-darwin = "376808a59ca209c1413236f1c6a509e33da4b29857ab28642b9927cf3048af55";
         aarch64-linux = "06979e0c8171de58e5dc2a2b2019330a290f30930f27728af98a83e1a7369b3a";
-        x86_64-linux = "563bebb2b97d53382b956d6ee1fe61e2cae26699901417234a37df505ef9b5fa";
+        x86_64-linux = "sha256-BmKy8B4M2LlR/REJEdM5w1sFmYxooSs1MLu7S/bHh04=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
