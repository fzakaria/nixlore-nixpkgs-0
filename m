From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: 25.2.9 -> 25.2.15
Date: Sun, 15 Nov 2026 07:16:40 +0000
Message-ID: <588495.patch.a06a245d154c@nixpkgs.nixlore.dev>
In-Reply-To: <588495@nixpkgs.nixlore.dev>
References: <588495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588495/commits/a06a245d154c72a4619ce5b84c7ac1c41f630578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index c7f40fcceb52..a834ac221018 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "25.2.9";
+  version = "25.2.15";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+8W4oKwEjPjk7LyILI7M9eQcRE1OeXnzKv+9QbcsG+Q=";
+    hash = "sha256-5lDkoP3uKrsWq/VfYJ77OlCbFRkTV7vgv/NjJuVzypo=";
   };
 
-  npmDepsHash = "sha256-Z5duTbWZ/9Pukmhk0BZlN0YNsB8vp7UHV92YI7Y2l0w=";
+  npmDepsHash = "sha256-4OHqNkSVbVQK5vgKtMtAN2sP1z/IxCShMlCLiTl0UKs=";
 
   makeCacheWritable = true;
 
