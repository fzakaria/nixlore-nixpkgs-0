From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron-mail: 5.3.0 -> 5.3.3
Date: Sat, 20 Sep 2025 11:43:08 +0000
Message-ID: <444606.patch.6694aafa16e2@nixpkgs.nixlore.dev>
In-Reply-To: <444606@nixpkgs.nixlore.dev>
References: <444606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444606/commits/6694aafa16e20ac9c5bd70fc2abb67b2f45cfea9
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vladimiry/ElectronMail/releases/tag/v5.3.3
Diff: https://github.com/vladimiry/ElectronMail/compare/v5.3.0...v5.3.3

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/el/electron-mail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 490165cf6d7a..8e09a9993a41 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "electron-mail";
-  version = "5.3.0";
+  version = "5.3.3";
 
   src = fetchurl {
     url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
-    hash = "sha256-QGYsD8Ec6/G4X2dGZfH7LwT6o6X599kP6V34y6WxP64=";
+    hash = "sha256-i1oJ/DNGspE7ELuN7MI0e8/69SZwirqahBa7Jf5kP7s=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
