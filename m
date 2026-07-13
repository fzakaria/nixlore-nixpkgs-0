From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yaziPlugins.projects:_0-unstable-2026-05-30_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-11?=
Date: Mon, 13 Jul 2026 16:13:22 +0000
Message-ID: <541517.patch.e52db9ba4db2@nixpkgs.nixlore.dev>
In-Reply-To: <541517@nixpkgs.nixlore.dev>
References: <541517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541517/commits/e52db9ba4db2a229b862f277fd2ef90923b359b2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/projects.yazi/compare/112a2707e9d37c02304449fbc8669d0264841e22...22a4006f531b7c8e71704f64e48feed659164104
---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index 438d1e466ae6..10fea532f4a7 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2026-05-30";
+  version = "0-unstable-2026-07-11";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "112a2707e9d37c02304449fbc8669d0264841e22";
-    hash = "sha256-w7QTVogc7pqVa56fSCl22m8AkOHO5jq+yXLfCRaY1Yg=";
+    rev = "22a4006f531b7c8e71704f64e48feed659164104";
+    hash = "sha256-J3MM4Fc3+6P84OrC4DWqchSPbEOuzhEeO8rzNYXSZXQ=";
   };
 
   meta = {
