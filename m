From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper: 0.54.0 -> 0.55.0
Date: Mon, 04 Aug 2025 16:57:29 +0000
Message-ID: <430985.patch.5d1fc138c6cf@nixpkgs.nixlore.dev>
In-Reply-To: <430985@nixpkgs.nixlore.dev>
References: <430985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430985/commits/5d1fc138c6cf6526769d74b736127e640e7b9328
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Automattic/harper/releases/tag/v0.55.0
Diff: https://github.com/Automattic/harper/compare/v0.54.0...v0.55.0
---
 pkgs/by-name/ha/harper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index b13926f4ab8d..9b924b8c89c7 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "harper";
-  version = "0.54.0";
+  version = "0.55.0";
 
   src = fetchFromGitHub {
     owner = "Automattic";
     repo = "harper";
     rev = "v${version}";
-    hash = "sha256-pWxn7bQF28oAchOYNGM0vKRvrjF4uh1VTUqvQPowjpE=";
+    hash = "sha256-lqN6TW78jCfn8HUBrkf7R7FV8iFEAoeycBVsUgggZHw=";
   };
 
   buildAndTestSubdir = "harper-ls";
 
-  cargoHash = "sha256-etNmmPStjrsl4iS6kJxyzopiTqSCwX6K4dzT3EVxScE=";
+  cargoHash = "sha256-befFgoP1bZSH9hqrLs9MCK2YkwJb4kK4h09I5y6qmzM=";
 
   passthru.updateScript = nix-update-script { };
 
