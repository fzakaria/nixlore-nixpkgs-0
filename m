From: "Mikael Finstad" <finstaden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] losslesscut-bin: update homepage
Date: Wed, 21 Oct 2026 14:19:04 +0000
Message-ID: <576860.patch.922ba8b26a2f@nixpkgs.nixlore.dev>
In-Reply-To: <576860@nixpkgs.nixlore.dev>
References: <576860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576860/commits/922ba8b26a2ff1a17d203533a03c34353cba2326
X-GitHub-Login: mifi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official website moved from https://mifi.no/losslesscut/ (now a redirect) to https://losslesscut.app/.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/lo/losslesscut-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut-bin/package.nix b/pkgs/by-name/lo/losslesscut-bin/package.nix
index 82ad7eea6f3f..41a79a470162 100644
--- a/pkgs/by-name/lo/losslesscut-bin/package.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/package.nix
@@ -9,7 +9,7 @@ let
   version = "3.69.0";
   metaCommon = {
     description = "Swiss army knife of lossless video/audio editing";
-    homepage = "https://mifi.no/losslesscut/";
+    homepage = "https://losslesscut.app/";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       ShamrockLee
