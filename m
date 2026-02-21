From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar: 6.9.5 -> 6.9.7
Date: Sat, 21 Feb 2026 12:32:15 +0000
Message-ID: <492752.patch.bae1d0a02616@nixpkgs.nixlore.dev>
In-Reply-To: <492752@nixpkgs.nixlore.dev>
References: <492752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492752/commits/bae1d0a02616535ebba860eec0b65f135a286f07
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lunar.fyi/changelog#6_9_6
https://lunar.fyi/changelog#6_9_7
---
 pkgs/by-name/lu/lunar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunar/package.nix b/pkgs/by-name/lu/lunar/package.nix
index de5244bfefc4..d14faf6a0b11 100644
--- a/pkgs/by-name/lu/lunar/package.nix
+++ b/pkgs/by-name/lu/lunar/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lunar";
-  version = "6.9.5";
+  version = "6.9.7";
 
   src = fetchurl {
     url = "https://github.com/alin23/Lunar/releases/download/v${finalAttrs.version}/Lunar-${finalAttrs.version}.dmg";
-    hash = "sha256-1Y0SFfGliGf1zf4k9iolotMzoAbBH27R0ablMmfeyDM=";
+    hash = "sha256-CqxhLUL/Vnt665xcZFaXg/MWywca6j/pr03oLoyofYQ=";
   };
 
   sourceRoot = ".";
