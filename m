From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rayburst: fix meta.changelog
Date: Thu, 24 Sep 2026 17:29:59 +0000
Message-ID: <566586.patch.46e1c2783508@nixpkgs.nixlore.dev>
In-Reply-To: <566586@nixpkgs.nixlore.dev>
References: <566586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566586/commits/46e1c27835081ce16c8b623cd7d8db850b641b62
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayburst/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 02a6e1709f70..055347d67d55 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -117,7 +117,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Desktop download manager for files, torrents and streams";
     homepage = "https://github.com/AnInsomniacy/rayburst";
-    changelog = "https://github.com/AnInsomniacy/rayburst/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/AnInsomniacy/rayburst/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       mit
       gpl2Plus
