From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 4.1.15 -> 4.1.16
Date: Thu, 08 Oct 2026 19:49:09 +0000
Message-ID: <571844.patch.44763e8eb3d0@nixpkgs.nixlore.dev>
In-Reply-To: <571844@nixpkgs.nixlore.dev>
References: <571844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571844/commits/44763e8eb3d0b89826d383aa36ad59b848fa9ffc
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/blob/4.1.16/CHANGELOG.md
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index ac9b5c2a6324..982f6ea56e0f 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "4.1.15";
+  version = "4.1.16";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-OFeR5ESPQ1SvJlD5i+y33NAbfPIemWEBc6elAC20Wqs=";
+    hash = "sha256-eAktmP5TLsxZxrrMIqgXTfv6CjZuxL/8TW/5siDic9o=";
   };
 
-  npmDepsHash = "sha256-D2y8K+FUbI5Phxut4+HzxBP1JfaujXGm5PRL3ALax2E=";
+  npmDepsHash = "sha256-L/UyMM8NHEcMtotTXEJAKg2BZSjCbDQRyBJLr7KrooY=";
 
   postPatch =
     let
