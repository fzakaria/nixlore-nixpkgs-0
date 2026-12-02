From: "jasonfen" <jasonfen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terminal-space-program: 0.71.0 -> 0.72.0
Date: Wed, 02 Dec 2026 14:28:10 +0000
Message-ID: <596627.patch.86cdc935a4eb@nixpkgs.nixlore.dev>
In-Reply-To: <596627@nixpkgs.nixlore.dev>
References: <596627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596627/commits/86cdc935a4eb17c7cd1af42fd404ed55624a554e
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/te/terminal-space-program/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index be9255d0dee4..76c28f48847f 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,14 +7,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.71.0";
+  version = "0.72.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQMZoop5slPmW27rIuHY6u4naSwG+gs1P+t5uOeEpVM=";
+    hash = "sha256-A2YnVGZgZy4tsTYx4xEHwOeO3Gjk+9DKacg0Hyq9+3I=";
   };
 
   vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
