From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] home-assistant-custom-lovelace-modules.navbar-card: 1.7.1 -> 1.7.2
Date: Fri, 23 Oct 2026 20:24:40 +0000
Message-ID: <578029.patch.ffcb3b745bc8@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/ffcb3b745bc87ee018bdff7cf2636371ad37a15b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joseluis9595/lovelace-navbar-card/compare/v1.7.1...v1.7.2

Changelog: https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.7.2
---
 .../custom-lovelace-modules/navbar-card/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index d276bbca49ea..3c130d63f37f 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "navbar-card";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "joseluis9595";
     repo = "lovelace-navbar-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v0WWdycg9HBnUVAncGFnrTBb1Q0qVyfk0N2O9jaS6O0=";
+    hash = "sha256-UR3jclUzvDkwWgn60gaaLgCuLDbfIIx/tXWqAigRyMs=";
   };
 
   node_modules = stdenv.mkDerivation {
