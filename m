From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab-tui: 0.8.4 -> 0.9.0
Date: Sun, 30 Aug 2026 14:35:28 +0000
Message-ID: <558062.patch.571e09c74b18@nixpkgs.nixlore.dev>
In-Reply-To: <558062@nixpkgs.nixlore.dev>
References: <558062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558062/commits/571e09c74b187b2b02ba7887d87336143baa6991
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rcieri/glab-tui/compare/v0.8.4...v0.9.0

Changelog: https://github.com/rcieri/glab-tui/blob/main/CHANGELOG.md
---
 pkgs/by-name/gl/glab-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab-tui/package.nix b/pkgs/by-name/gl/glab-tui/package.nix
index b8abb757555b..9ade5c1fde67 100644
--- a/pkgs/by-name/gl/glab-tui/package.nix
+++ b/pkgs/by-name/gl/glab-tui/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "glab-tui";
-  version = "0.8.4";
+  version = "0.9.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rcieri";
     repo = "glab-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SJpIYrtYirbk72/XZsQ1DqicGzovrUqp99KZ+/xD01I=";
+    hash = "sha256-3Zke2A9OcnZxaFBE/u6GJ73TTAVWV8TakIwnRo6V4+Q=";
   };
 
-  cargoHash = "sha256-IcScQ4vY5Q1BusNSgpwF2EiykACBlFr6GZK3t0V8fV4=";
+  cargoHash = "sha256-8L8SD0wgaLATcWngzuUD67Nd5+7vt6fTTZk/2BDnkJw=";
 
   nativeBuildInputs = [
     makeWrapper
