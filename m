From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leocad: fix meta attributes
Date: Sun, 26 Apr 2026 02:30:01 +0000
Message-ID: <513560.patch.9d7c37f0692d@nixpkgs.nixlore.dev>
In-Reply-To: <513560@nixpkgs.nixlore.dev>
References: <513560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513560/commits/9d7c37f0692d04fbc832cfabfc76efc25f28855f
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leocad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leocad/package.nix b/pkgs/by-name/le/leocad/package.nix
index 1329142325e5..9f5fd988c3b9 100644
--- a/pkgs/by-name/le/leocad/package.nix
+++ b/pkgs/by-name/le/leocad/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  passthru = {
+  meta = {
     description = "CAD program for creating virtual LEGO models";
     mainProgram = "leocad";
     homepage = "https://www.leocad.org/";
