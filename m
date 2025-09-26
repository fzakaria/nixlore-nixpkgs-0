From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] ente-web: add maintainer iedame
Date: Fri, 26 Sep 2025 00:11:01 +0000
Message-ID: <446194.patch.f1df48c77607@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/f1df48c77607d9d0b755f77985c1d3bcf535d5e0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 925b7e36fffb94f3cf27f4988bdb15b7ec64ccf8)
---
 pkgs/by-name/en/ente-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index 3c8515170b43..a1ba6743af3b 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       pinpox
+      iedame
     ];
     platforms = lib.platforms.all;
   };
