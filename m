From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thaw: 1.2.0 -> 2.1.0
Date: Sat, 14 Nov 2026 06:59:59 +0000
Message-ID: <587990.patch.f4e1bfb641a8@nixpkgs.nixlore.dev>
In-Reply-To: <587990@nixpkgs.nixlore.dev>
References: <587990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587990/commits/f4e1bfb641a8a13191a5a859fd4460d3c41c6d1b
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch downloads and homepage to thaw-app/Thaw.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/th/thaw/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/th/thaw/package.nix b/pkgs/by-name/th/thaw/package.nix
index 75b88e6409fd..439e97c0b615 100644
--- a/pkgs/by-name/th/thaw/package.nix
+++ b/pkgs/by-name/th/thaw/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "thaw";
-  version = "1.2.0";
+  version = "2.1.0";
 
   src = fetchurl {
-    url = "https://github.com/stonerl/Thaw/releases/download/${finalAttrs.version}/Thaw_${finalAttrs.version}.zip";
-    hash = "sha256-1n9NMe+foFeEmphUC4EM+kLgvGYBnTYFq9CORcaaoG8=";
+    url = "https://github.com/thaw-app/Thaw/releases/download/${finalAttrs.version}/Thaw_${finalAttrs.version}.zip";
+    hash = "sha256-I/6FDda24/girwCi2nbG1GE1wvqKDe746PoJ0e/T7sE=";
   };
 
   __structuredAttrs = true;
@@ -31,8 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Menu bar manager for macOS 26";
-    homepage = "https://github.com/stonerl/Thaw";
+    description = "Open source menu bar manager for macOS";
+    homepage = "https://github.com/thaw-app/Thaw";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ Br1ght0ne ];
     platforms = lib.platforms.darwin;
