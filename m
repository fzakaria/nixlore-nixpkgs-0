From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notion-electron: 2.4.0 -> 2.5.0
Date: Wed, 21 Oct 2026 06:06:56 +0000
Message-ID: <576701.patch.763b04b86c0d@nixpkgs.nixlore.dev>
In-Reply-To: <576701@nixpkgs.nixlore.dev>
References: <576701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576701/commits/763b04b86c0d9403fb1b0e667972d94aeedc5a1c
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-electron/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix
index b7a0f55b50c2..463353b0ed53 100644
--- a/pkgs/by-name/no/notion-electron/package.nix
+++ b/pkgs/by-name/no/notion-electron/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "notion-electron";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "anechunaev";
     repo = "notion-electron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9p5GjTxXKkmUbE7uGeM/LUiZNygoZDlAWV4xpY8BPlg=";
+    hash = "sha256-hgEseSpGoGiqpCHEiIPzEZPkCpk/iQi3vPySnkdSrwA=";
   };
 
-  npmDepsHash = "sha256-cCS2DTt3H3+eLd+cv7AeaVEryXmaF74VFqsf2px0exs=";
+  npmDepsHash = "sha256-7h/aKuMinm5VjGOHX8gStPc/IsOpWm5TEg/3c1l7M18=";
 
   __structuredAttrs = true;
 
