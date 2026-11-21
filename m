From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pypitoken: 7.1.1 -> 7.2.1
Date: Sat, 21 Nov 2026 09:36:09 +0000
Message-ID: <591223.patch.40ee28266b92@nixpkgs.nixlore.dev>
In-Reply-To: <591223@nixpkgs.nixlore.dev>
References: <591223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591223/commits/40ee28266b924a10894924521b757033bb10f248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ewjoachim/pypitoken/compare/7.1.1...7.2.1

Changelog: https://github.com/ewjoachim/pypitoken/releases/tag/7.2.1
---
 pkgs/development/python-modules/pypitoken/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypitoken/default.nix b/pkgs/development/python-modules/pypitoken/default.nix
index d32fd4b4ae7b..7f7c8e29d160 100644
--- a/pkgs/development/python-modules/pypitoken/default.nix
+++ b/pkgs/development/python-modules/pypitoken/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pypitoken";
-  version = "7.1.1";
+  version = "7.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ewjoachim";
     repo = "pypitoken";
     tag = version;
-    hash = "sha256-esn7Pbmpo4BAvLefOWMeQNEB0UYwBf9vgcuzmuGwH30=";
+    hash = "sha256-0AtQH7fn4mgS+zH0RVla60u6kZb9H1xln6OsxDgSgIg=";
   };
 
   postPatch = ''
