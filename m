From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eza: 0.23.2 -> 0.23.3
Date: Sun, 14 Sep 2025 13:46:56 +0000
Message-ID: <442909.patch.d3551cd958dd@nixpkgs.nixlore.dev>
In-Reply-To: <442909@nixpkgs.nixlore.dev>
References: <442909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442909/commits/d3551cd958dda82cd26fbab5db92992233298e87
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/eza-community/eza/releases/tag/v0.23.3
---
 pkgs/by-name/ez/eza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index 6396949cca30..1afadd6cc48b 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eza";
-  version = "0.23.2";
+  version = "0.23.3";
 
   src = fetchFromGitHub {
     owner = "eza-community";
     repo = "eza";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7YQj2QYWn4GHSYBX8MlqPjdFZMpP1ZdzEHInMJaesKc=";
+    hash = "sha256-z9lG2Ht8Kn/QxmxWqMV27iYGHdUwaz87ayLAZdKJPvQ=";
   };
 
-  cargoHash = "sha256-QS6iQP5PBHKcQEsr97FawUCkMCswAYg7Ua2ZeIvL7CM=";
+  cargoHash = "sha256-Izogi+IWOwAuaOBs+99UzuzwIzzfCM8pqo3xZuutYI8=";
 
   nativeBuildInputs = [
     cmake
