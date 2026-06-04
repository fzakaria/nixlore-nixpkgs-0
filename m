From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_yaziPlugins.projects:_0-unstable-2026-02-15_?= =?utf-8?q?=E2=86=92_0-unstable-2026-05-30?=
Date: Thu, 04 Jun 2026 15:25:36 +0000
Message-ID: <528001.patch.920524ca250d@nixpkgs.nixlore.dev>
In-Reply-To: <528001@nixpkgs.nixlore.dev>
References: <528001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528001/commits/920524ca250d5c169d7f4ef8a42d0086d426ed56
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/projects.yazi/compare/198c2ba30e4916ca275d2a08bd329fcf32735866...112a2707e9d37c02304449fbc8669d0264841e22
---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index 865d7d23a9bd..438d1e466ae6 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2026-02-15";
+  version = "0-unstable-2026-05-30";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "198c2ba30e4916ca275d2a08bd329fcf32735866";
-    hash = "sha256-Grvtx+N1DpdpMaVuDwaHu3S7zu6pQtmu1twvFIowbLM=";
+    rev = "112a2707e9d37c02304449fbc8669d0264841e22";
+    hash = "sha256-w7QTVogc7pqVa56fSCl22m8AkOHO5jq+yXLfCRaY1Yg=";
   };
 
   meta = {
