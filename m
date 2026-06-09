From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] AriaNg: fix build failure
Date: Tue, 09 Jun 2026 16:20:32 +0000
Message-ID: <529998.patch.3ab2bae30630@nixpkgs.nixlore.dev>
In-Reply-To: <529998@nixpkgs.nixlore.dev>
References: <529998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529998/commits/3ab2bae306302376b3d49f6bb9feb0bcde3bb9a7
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ariang/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 45ec0b597869..5979df1dd350 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -6,6 +6,7 @@
   imagemagick,
   xdg-utils,
   makeDesktopItem,
+  nodejs_22,
 }:
 
 buildNpmPackage rec {
@@ -28,6 +29,8 @@ buildNpmPackage rec {
     imagemagick
   ];
 
+  nodejs = nodejs_22;
+
   installPhase = ''
     runHook preInstall
 
