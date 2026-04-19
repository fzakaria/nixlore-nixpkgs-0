From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snapraid: more precise license
Date: Sun, 19 Apr 2026 18:21:22 +0000
Message-ID: <511511.patch.fa740049c61a@nixpkgs.nixlore.dev>
In-Reply-To: <511511@nixpkgs.nixlore.dev>
References: <511511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511511/commits/fa740049c61a647bea7efeed154b3818834f7567
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/511511/changes#r3107911432
---
 pkgs/by-name/sn/snapraid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snapraid/package.nix b/pkgs/by-name/sn/snapraid/package.nix
index a46e87fae43a..967e1a71cb7c 100644
--- a/pkgs/by-name/sn/snapraid/package.nix
+++ b/pkgs/by-name/sn/snapraid/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/amadvance/snapraid/releases";
     changelog = "https://github.com/amadvance/snapraid/blob/v${finalAttrs.version}/HISTORY";
     description = "Backup program for disk arrays";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.makefu ];
     platforms = lib.platforms.unix;
     mainProgram = "snapraid";
