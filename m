From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] immich: add diogotcorreia to maintainers
Date: Thu, 10 Sep 2026 16:57:03 +0000
Message-ID: <561952.patch.c358f8dfc87a@nixpkgs.nixlore.dev>
In-Reply-To: <561952@nixpkgs.nixlore.dev>
References: <561952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561952/commits/c358f8dfc87adf9bba940a5b65ce7de9a6273784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 32de526f3d1f..d24135484f82 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -245,6 +245,7 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-40 # geonames
     ];
     maintainers = with lib.maintainers; [
+      diogotcorreia
       dotlambda
       jvanbruegge
       Scrumplex
