From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: Remove unpaper as a direct dependency
Date: Mon, 09 Feb 2026 23:06:21 +0000
Message-ID: <488893.patch.5c94a556d58e@nixpkgs.nixlore.dev>
In-Reply-To: <488893@nixpkgs.nixlore.dev>
References: <488893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488893/commits/5c94a556d58e961c63b9af7b9b911966550aa64b
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is only an indirect dependency via ocrmypdf.
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 252e7a0bc612..0b083ecfeec6 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -16,7 +16,6 @@
   pngquant,
   qpdf,
   tesseract5,
-  unpaper,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm,
@@ -69,7 +68,6 @@ let
     pngquant
     qpdf
     tesseract5
-    unpaper
     poppler-utils
   ];
 
