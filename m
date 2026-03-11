From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: remove justanotherariel from maintainers
Date: Wed, 11 Mar 2026 08:12:15 +0000
Message-ID: <498768.patch.97fc3eda8ec5@nixpkgs.nixlore.dev>
In-Reply-To: <498768@nixpkgs.nixlore.dev>
References: <498768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498768/commits/97fc3eda8ec58fa002c0c87131acff4878424907
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 9b048ed161a9..c314c3c90bca 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -330,7 +330,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
-      justanotherariel
       mynacol
     ];
   };
