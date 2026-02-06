From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanechat-tui: 0.11.1 -> 0.12.0
Date: Fri, 06 Feb 2026 04:57:52 +0000
Message-ID: <487526.patch.bab091fc67ee@nixpkgs.nixlore.dev>
In-Reply-To: <487526@nixpkgs.nixlore.dev>
References: <487526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487526/commits/bab091fc67ee41b0d404b893ffe89d8702941da9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ArcaneChat/arcanechat-tui/compare/v0.11.1...v0.12.0
---
 pkgs/by-name/ar/arcanechat-tui/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arcanechat-tui/package.nix b/pkgs/by-name/ar/arcanechat-tui/package.nix
index e803ee1c8c8a..1c49652bd5dd 100644
--- a/pkgs/by-name/ar/arcanechat-tui/package.nix
+++ b/pkgs/by-name/ar/arcanechat-tui/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "arcanechat-tui";
-  version = "0.11.1";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ArcaneChat";
     repo = "arcanechat-tui";
     tag = "v${version}";
-    hash = "sha256-ARk0WkpJ2VhIdOHQzYmmsuherABNgqwjwnPWk92y9yA=";
+    hash = "sha256-seoXvlDG2xxdM9mAKe4Yo4juDslgrniv1LOTdXbplp0=";
   };
 
   build-system = with python3.pythonOnBuildForHost.pkgs; [
@@ -23,6 +23,8 @@ python3.pkgs.buildPythonApplication rec {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = true;
+
   dependencies = with python3.pkgs; [
     appdirs
     deltachat2
