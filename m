From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwc: fix link to changelog
Date: Mon, 04 May 2026 09:56:28 +0000
Message-ID: <516413.patch.f500e41e2268@nixpkgs.nixlore.dev>
In-Reply-To: <516413@nixpkgs.nixlore.dev>
References: <516413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516413/commits/f500e41e2268d048bf45b60405a786a6dfecb8aa
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see issue https://github.com/NixOS/nixpkgs/issues/514132
---
 pkgs/by-name/gw/gwc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gw/gwc/package.nix b/pkgs/by-name/gw/gwc/package.nix
index 1f16c3cb270f..03b8bdfe0e76 100644
--- a/pkgs/by-name/gw/gwc/package.nix
+++ b/pkgs/by-name/gw/gwc/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "GUI application for removing noise (hiss, pops and clicks) from audio files";
     homepage = "https://github.com/AlisterH/gwc/";
-    changelog = "https://github.com/AlisterH/gwc/blob/${finalAttrs.version}/Changelog";
+    changelog = "https://github.com/AlisterH/gwc/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ magnetophon ];
     platforms = lib.platforms.linux;
