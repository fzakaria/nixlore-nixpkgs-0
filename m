From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.5.1 -> 7.5.3
Date: Wed, 28 Oct 2026 19:24:18 +0000
Message-ID: <580204.patch.9b81c1d90301@nixpkgs.nixlore.dev>
In-Reply-To: <580204@nixpkgs.nixlore.dev>
References: <580204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580204/commits/9b81c1d90301d5d3316bad5de5bcb29329cb9783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3b34f4f3ab9d97f676e5b2a8e40c51452a1577c)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index d4d2aadfa5d8..1c76f6081746 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.5.1";
+  version = "7.5.3";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b5MQiA/6XIPyP+zXELim50BQb+v7Ch/U5qR/GUfH5PQ=";
+    hash = "sha256-EeM8qUcBrqprEUvp8cfPcpTjFUMJHNm3lq0ZSQodKFM=";
   };
 
-  npmDepsHash = "sha256-+sEsbuwlbLaOWdCpJe/VcXNJ3VBlbRoxJtQhU+bQ1z4=";
+  npmDepsHash = "sha256-ic9aVtDoAnRQ7CZ6Lz2xvpKjcsn3laCnG7yvIHXUW4k=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
