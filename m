From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apiflask: 3.1.1 -> 3.1.2
Date: Sun, 13 Sep 2026 06:42:58 +0000
Message-ID: <562790.patch.3057e29140df@nixpkgs.nixlore.dev>
In-Reply-To: <562790@nixpkgs.nixlore.dev>
References: <562790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562790/commits/3057e29140df5ec4db85e11bbb72f788d4c2cb79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apiflask/apiflask/compare/3.1.1...3.1.2

Changelog: https://github.com/apiflask/apiflask/blob/3.1.2/CHANGES.md
---
 pkgs/development/python-modules/apiflask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apiflask/default.nix b/pkgs/development/python-modules/apiflask/default.nix
index e4903d4a7569..1bb76e071b02 100644
--- a/pkgs/development/python-modules/apiflask/default.nix
+++ b/pkgs/development/python-modules/apiflask/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apiflask";
-  version = "3.1.1";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apiflask";
     repo = "apiflask";
     tag = finalAttrs.version;
-    hash = "sha256-iW7OCWJlJXg9zVslYgdk13LyLHl2nLJkNZViHrJ9bOE=";
+    hash = "sha256-Q79Cwk3ZziR0cpu8rA8goPYaE0ZeDFK4h96WkOfLMCg=";
   };
 
   build-system = [ setuptools ];
