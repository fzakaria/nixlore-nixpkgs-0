From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nhc: 0.4.13 -> 0.5.4
Date: Wed, 24 Sep 2025 11:34:19 +0000
Message-ID: <445768.patch.cf75a793ead3@nixpkgs.nixlore.dev>
In-Reply-To: <445768@nixpkgs.nixlore.dev>
References: <445768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445768/commits/cf75a793ead31a8feef9a05d61dec7c4740d6e28
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vandeurenglenn/nhc/compare/0.4.13...v0.5.4

Changelog: https://github.com/VandeurenGlenn/nhc/blob/v0.5.4/CHANGELOG.md
---
 pkgs/development/python-modules/nhc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nhc/default.nix b/pkgs/development/python-modules/nhc/default.nix
index 660c8a3bf09d..020092d87395 100644
--- a/pkgs/development/python-modules/nhc/default.nix
+++ b/pkgs/development/python-modules/nhc/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "nhc";
-  version = "0.4.13";
+  version = "0.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vandeurenglenn";
     repo = "nhc";
-    tag = version;
-    hash = "sha256-g9uSAk1YTBDnGRfQQkEu1XMMN3MYYDWJoOJ+Ga7jXRw=";
+    tag = "v${version}";
+    hash = "sha256-IwV6Wav+GTVob2XW0pBhwgbLTFj+U1SG+S2HlJApLZ8=";
   };
 
   build-system = [ setuptools ];
