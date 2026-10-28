From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.4.0 -> 7.5.1
Date: Wed, 28 Oct 2026 15:31:35 +0000
Message-ID: <580097.patch.0c2512e00fc5@nixpkgs.nixlore.dev>
In-Reply-To: <580097@nixpkgs.nixlore.dev>
References: <580097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580097/commits/0c2512e00fc5048c22434bc035a1bc0f24ce9452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c2e30fbb32e002273e6b21f0c07936f97b98eeb)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index f55fe424cbd5..d4d2aadfa5d8 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.4.0";
+  version = "7.5.1";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CBGoOUss+7NnoAVYMBx3xzLR1Qg43Hf+icc4gN/IaBg=";
+    hash = "sha256-b5MQiA/6XIPyP+zXELim50BQb+v7Ch/U5qR/GUfH5PQ=";
   };
 
-  npmDepsHash = "sha256-sDenglT9P2mXBY3ahm3wNKSxu4ho+BNQsGg141W4Cd4=";
+  npmDepsHash = "sha256-+sEsbuwlbLaOWdCpJe/VcXNJ3VBlbRoxJtQhU+bQ1z4=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
