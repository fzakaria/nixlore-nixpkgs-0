From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gpgme: fix passthru.tests
Date: Tue, 24 Nov 2026 15:08:08 +0000
Message-ID: <592615.patch.50c3b78ff8ab@nixpkgs.nixlore.dev>
In-Reply-To: <592615@nixpkgs.nixlore.dev>
References: <592615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592615/commits/50c3b78ff8abf3865baecc96b4f4f97f4082dea6
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f1ee3220c37af5c8f20f651052e0ffc35658b7f)
---
 pkgs/by-name/gp/gpgme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index 516658b874de..427ff1970109 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       versionCheck = true;
     };
-    python = python3.pkgs.gpgme;
+    python = python3.pkgs.gpg;
     qt5 = libsForQt5.qgpgme;
     qt6 = qt6Packages.qgpgme;
   };
