From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiontfy: 0.8.5 -> 0.8.6
Date: Sun, 25 Oct 2026 15:59:44 +0000
Message-ID: <578865.patch.9d834ff9be99@nixpkgs.nixlore.dev>
In-Reply-To: <578865@nixpkgs.nixlore.dev>
References: <578865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578865/commits/9d834ff9be993a7fdd34bdc77dd3e29c85bf614c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/aiontfy/compare/v0.8.5...v0.8.6

Changelog: https://github.com/tr4nt0r/aiontfy/releases/tag/v0.8.6
---
 pkgs/development/python-modules/aiontfy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiontfy/default.nix b/pkgs/development/python-modules/aiontfy/default.nix
index 72102d5dddfc..a1cfc292ceb2 100644
--- a/pkgs/development/python-modules/aiontfy/default.nix
+++ b/pkgs/development/python-modules/aiontfy/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "aiontfy";
-  version = "0.8.5";
+  version = "0.8.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "aiontfy";
     tag = "v${version}";
-    hash = "sha256-LDt8JapUQcojMWyW931zt3U4QMwQew4wOly2AyYvbkI=";
+    hash = "sha256-r+VSw/EXkfFyZuiChQQrqAU1hmlfvZLzxdcJvqdfruI=";
   };
 
   build-system = [
