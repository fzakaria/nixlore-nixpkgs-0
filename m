From: "jasonfen" <jasonfen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: 0.51.2 -> 0.69.0
Date: Sat, 14 Nov 2026 23:37:04 +0000
Message-ID: <588397.patch.54188547d66c@nixpkgs.nixlore.dev>
In-Reply-To: <588397@nixpkgs.nixlore.dev>
References: <588397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588397/commits/54188547d66ca5e70f3ab44596ec13f9c2680348
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jasonfen/terminal-space-program/releases/tag/v0.69.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/te/terminal-space-program/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index 115072837525..0fd68a40b776 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.51.2";
+  version = "0.69.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4hF2/mzWUauwFYrZP05D+kEmQovxYctK5nCHcU3AoGs=";
+    hash = "sha256-CN86DKYxzvRzSu6ehz+hYAFRzjiTQtFYaQGHM2OIOjA=";
   };
 
-  vendorHash = "sha256-5bhIP7It6rqOFvXRBUIP6/nGz4X+dzm3/BjVeo3nw4I=";
+  vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
 
   ldflags = [
     "-X github.com/jasonfen/terminal-space-program/internal/version.Version=${finalAttrs.version}"
