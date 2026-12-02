From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codediff-watcher: 0.37.0 -> 0.38.0
Date: Wed, 02 Dec 2026 10:33:23 +0000
Message-ID: <596546.patch.88aa0a4c78ff@nixpkgs.nixlore.dev>
In-Reply-To: <596546@nixpkgs.nixlore.dev>
References: <596546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596546/commits/88aa0a4c78ff79a2ad43b9581932064d3f4a0df7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98d248ae84b3a97428598309e0cbac3507cefd7a)
---
 pkgs/by-name/co/codediff-watcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codediff-watcher/package.nix b/pkgs/by-name/co/codediff-watcher/package.nix
index 28d4dbc40cca..25c2e2c4864f 100644
--- a/pkgs/by-name/co/codediff-watcher/package.nix
+++ b/pkgs/by-name/co/codediff-watcher/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codediff-watcher";
-  version = "0.37.0";
+  version = "0.38.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "esmuellert";
     repo = "codediff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DDHcy9Qe6cl0sFNpvincrecWE/l7gsyHzkIDzizNWxA=";
+    hash = "sha256-iq8rbxQVukKWTOhCay6DYTOVaM15jfjCgnQPWsSSLZg=";
   };
 
-  cargoHash = "sha256-DTm0O28+qxQvEIa3MMyo+ieFwotV/A2GoJGemFlXYuw=";
+  cargoHash = "sha256-x2ltW6p670LpMn9hMv8V8xLrD+l7WlQmrZsp2rkOsXk=";
 
   buildAndTestSubdir = "crates/watcher";
 
