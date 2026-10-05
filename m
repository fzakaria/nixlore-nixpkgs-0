From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.optimum: 2.1.0 -> 2.3.0
Date: Mon, 05 Oct 2026 01:52:41 +0000
Message-ID: <570347.patch.57238d3e6536@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/57238d3e65368d6f92413fed5b69d4bed819be84
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/optimum/compare/v2.1.0...v2.3.0

Changelog: https://github.com/huggingface/optimum/releases/tag/v2.3.0
---
 pkgs/development/python-modules/optimum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
index 8a884f4dfef4..fcb417a251af 100644
--- a/pkgs/development/python-modules/optimum/default.nix
+++ b/pkgs/development/python-modules/optimum/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "optimum";
-  version = "2.1.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "optimum";
     tag = "v${version}";
-    hash = "sha256-nA73afFr9wqJWmobBw5hOIjRvQ6I8QvVZoRJnYnXzUc=";
+    hash = "sha256-NBMo0oTKRVkYZMJ0lfDiLiehMjvlthrQbmFHfX8fFJY=";
   };
 
   build-system = [ setuptools ];
