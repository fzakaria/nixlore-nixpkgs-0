From: "Th1nkK1D" <witheep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curtail: add missing scour to runtime PATH for svg compression
Date: Tue, 25 Aug 2026 10:29:09 +0000
Message-ID: <556365.patch.946c407065de@nixpkgs.nixlore.dev>
In-Reply-To: <556365@nixpkgs.nixlore.dev>
References: <556365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556365/commits/946c407065dedfdafa5fe3e2cc303a246d8cd3f6
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cu/curtail/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index b86c9ad5b7c4..b53b91c50579 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -18,6 +18,7 @@
   optipng,
   pngquant,
   oxipng,
+  scour,
   nix-update-script,
 }:
 
@@ -74,6 +75,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
           optipng
           pngquant
           oxipng
+          scour
         ]
       }"
     )
