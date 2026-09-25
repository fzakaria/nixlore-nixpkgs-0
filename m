From: "Nova" <mahdi.zrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] throne: add Mahdi-zarei to maintainers
Date: Fri, 25 Sep 2026 04:31:37 +0000
Message-ID: <566708.patch.15438d6ad059@nixpkgs.nixlore.dev>
In-Reply-To: <566708@nixpkgs.nixlore.dev>
References: <566708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566708/commits/15438d6ad05971c5610f5a67ae91cd9e97f5a10c
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/th/throne/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 2e8ccc8d8b74..93d66872fbc0 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       tomasajt
       aleksana
+      Mahdi-zarei
     ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [
