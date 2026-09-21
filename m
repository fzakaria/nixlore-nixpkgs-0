From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_yaziPlugins.projects:_0-unstable-2026-07-11_?= =?utf-8?q?=E2=86=92_0-unstable-2026-09-19?=
Date: Mon, 21 Sep 2026 18:37:19 +0000
Message-ID: <565620.patch.081fa90ed8c8@nixpkgs.nixlore.dev>
In-Reply-To: <565620@nixpkgs.nixlore.dev>
References: <565620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565620/commits/081fa90ed8c872f11cc8abd9b56a1912ad09f40f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/projects.yazi/compare/22a4006f531b7c8e71704f64e48feed659164104...181ebafba6320244ffd132f0e234b2a523b5ee00
---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index 10fea532f4a7..8cfbef554deb 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2026-07-11";
+  version = "0-unstable-2026-09-19";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "22a4006f531b7c8e71704f64e48feed659164104";
-    hash = "sha256-J3MM4Fc3+6P84OrC4DWqchSPbEOuzhEeO8rzNYXSZXQ=";
+    rev = "181ebafba6320244ffd132f0e234b2a523b5ee00";
+    hash = "sha256-pe1ygeaKtSRUkWhxpq3VMoVFUmqBbEGbO2dTbio6bcw=";
   };
 
   meta = {
