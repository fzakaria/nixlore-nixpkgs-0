From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 4.1.17 -> 4.1.18
Date: Tue, 17 Nov 2026 17:02:00 +0000
Message-ID: <589581.patch.cad0f9897771@nixpkgs.nixlore.dev>
In-Reply-To: <589581@nixpkgs.nixlore.dev>
References: <589581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589581/commits/cad0f98977713d9d1c7cf0463cb62c2bd8f722d2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/blob/4.1.18/CHANGELOG.md
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index 67d08cc61265..234e11bcd84c 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "4.1.17";
+  version = "4.1.18";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-l6/HghHdxEekBVjUSiGYB1ooDf5S6/qEyyUKyuC9eGE=";
+    hash = "sha256-x1wiP0kXtys24Iaduv8PcDdoGeyHbiWP+d3YMGeg9Pk=";
   };
 
-  npmDepsHash = "sha256-TjZNp0pCgO9MBq5LyVHspBhYwnwhDAMPczyUa9mTRzc=";
+  npmDepsHash = "sha256-NcyH/zU6Qkd6senonpoUf6Gd7vDMDrAxg+gZs5PIarU=";
 
   postPatch =
     let
