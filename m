From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cucumber-expressions: 19.0.1 -> 20.0.0
Date: Thu, 16 Jul 2026 03:46:31 +0000
Message-ID: <542456.patch.8c3675923832@nixpkgs.nixlore.dev>
In-Reply-To: <542456@nixpkgs.nixlore.dev>
References: <542456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542456/commits/8c36759238323e5dcdc15ba6f768e22f75ca09a3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/cucumber-expressions/compare/v19.0.1...v20.0.0

Changelog: https://github.com/cucumber/cucumber-expressions/blob/v20.0.0/CHANGELOG.md
---
 .../python-modules/cucumber-expressions/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-expressions/default.nix b/pkgs/development/python-modules/cucumber-expressions/default.nix
index 548b0e83a5df..a1a2d912dabf 100644
--- a/pkgs/development/python-modules/cucumber-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-expressions/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "cucumber-expressions";
-  version = "19.0.1";
+  version = "20.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "cucumber-expressions";
     tag = "v${version}";
-    hash = "sha256-RosIA8LaXdpnqJYfowB4d1gWZTd8OfuetiBLNYX5dRc=";
+    hash = "sha256-aPxD6snSQCA0y5tagvMy95bVtsk0qGf4KglTsuCGolU=";
   };
 
   sourceRoot = "${src.name}/python";
