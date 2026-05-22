From: "beeelias" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cadence-allegro-free: fix wineWowPackages -> wineWow64Packages
Date: Fri, 22 May 2026 00:45:55 +0000
Message-ID: <522856.patch.ef8360e41ae7@nixpkgs.nixlore.dev>
In-Reply-To: <522856@nixpkgs.nixlore.dev>
References: <522856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522856/commits/ef8360e41ae7abcb631526d1834c889dff02ebc9
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadence-allegro-free/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cadence-allegro-free/package.nix b/pkgs/by-name/ca/cadence-allegro-free/package.nix
index 9c4fef333afc..13cfcf627eb9 100644
--- a/pkgs/by-name/ca/cadence-allegro-free/package.nix
+++ b/pkgs/by-name/ca/cadence-allegro-free/package.nix
@@ -2,13 +2,13 @@
   lib,
   symlinkJoin,
   writeShellScriptBin,
-  wineWowPackages,
+  wineWow64Packages,
   winetricks,
 }:
 
 let
   version = "25.1";
-  wine = wineWowPackages.full;
+  wine = wineWow64Packages.full;
   winePrefix = "$HOME/.local/share/cadence-allegro";
 
   wineEnv = ''
