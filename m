From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rmlint: add changelog
Date: Tue, 09 Jun 2026 14:19:31 +0000
Message-ID: <529961.patch.1eedd1312465@nixpkgs.nixlore.dev>
In-Reply-To: <529961@nixpkgs.nixlore.dev>
References: <529961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529961/commits/1eedd13124659f14845850e15a831a86d35bfedc
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index 68c81f4988d9..7065976458e3 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Extremely fast tool to remove duplicates and other lint from your filesystem";
     homepage = "https://rmlint.readthedocs.org";
+    changelog = "https://github.com/sahib/rmlint/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
