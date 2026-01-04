From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slinktool: update meta.changelog
Date: Sun, 04 Jan 2026 07:51:55 +0000
Message-ID: <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
In-Reply-To: <476795@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795/commits/262fd5ca58e71d62987277ef9d82b8a25c4e64b8
X-GitHub-Login: BIOS9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slinktool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
index b5c3c010bfb5..b48501bd6eb8 100644
--- a/pkgs/by-name/sl/slinktool/package.nix
+++ b/pkgs/by-name/sl/slinktool/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "SeedLink client for data stream inspection, data collection and server testing";
     homepage = "https://github.com/EarthScope/slinktool";
-    changelog = "https://github.com/EarthScope/slinktool/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/EarthScope/slinktool/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ BIOS9 ];
     platforms = lib.platforms.all;
