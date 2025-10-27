From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.legacy-cgi: 2.6.3 -> 2.6.4
Date: Mon, 27 Oct 2025 16:28:41 +0000
Message-ID: <456237.patch.fd7d75f2893f@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/fd7d75f2893f48262389fc67a3b409eee8e7f9dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jackrosenthal/legacy-cgi/compare/v2.6.3...v2.6.4

Changelog: https://github.com/jackrosenthal/legacy-cgi/releases/tag/v2.6.4
---
 pkgs/development/python-modules/legacy-cgi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/legacy-cgi/default.nix b/pkgs/development/python-modules/legacy-cgi/default.nix
index ede0920e3411..b52561050407 100644
--- a/pkgs/development/python-modules/legacy-cgi/default.nix
+++ b/pkgs/development/python-modules/legacy-cgi/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "legacy-cgi";
-  version = "2.6.3";
+  version = "2.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jackrosenthal";
     repo = "legacy-cgi";
     tag = "v${version}";
-    hash = "sha256-l2BuSlxAA31VlJ/Fhs4cGbidbXEt/zEH3BiWsuh29GM=";
+    hash = "sha256-2CCYRRWP8FP54AcLnehJ0Kj3F3U4cz8vnesSj5EakdA=";
   };
 
   build-system = [ hatchling ];
