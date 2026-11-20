From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shogihome: 1.29.1 -> 1.30.0
Date: Fri, 20 Nov 2026 08:58:24 +0000
Message-ID: <590773.patch.49fedad286e2@nixpkgs.nixlore.dev>
In-Reply-To: <590773@nixpkgs.nixlore.dev>
References: <590773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590773/commits/49fedad286e28ce43c844fca3e01952395ee1fc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14eee1c3df66d31877369634a7db485f664f318f)
---
 pkgs/by-name/sh/shogihome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index b1a1197d47c3..5949e7e96395 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -20,16 +20,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "shogihome";
-  version = "1.29.1";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = "sunfish-shogi";
     repo = "shogihome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F13rgUdquKJHz41Gz2ou8cAk3FmZF/FjA19DKtkJr2E=";
+    hash = "sha256-h9cXoSuzVgWEY8asbWuzs5TNSE+ApzPtgVgp0EKS9SQ=";
   };
 
-  npmDepsHash = "sha256-9pitop6ZGw4JlN/iUfQ7xqY7jN5PyffTSH2Tc/coi+c=";
+  npmDepsHash = "sha256-uH+eXMbEcdpmzqHW6Vix5SfxAEdLRcDEzakmhsYsgio=";
 
   postPatch = ''
     substituteInPlace package.json \
