From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ollama: 0.6.3 -> 0.6.4
Date: Wed, 02 Dec 2026 08:40:08 +0000
Message-ID: <596496.patch.f153792aad93@nixpkgs.nixlore.dev>
In-Reply-To: <596496@nixpkgs.nixlore.dev>
References: <596496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596496/commits/f153792aad9389de2cd7086f12ba36cb19156c5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ollama/ollama-python/compare/v0.6.3...v0.6.4

Changelog: https://github.com/ollama/ollama-python/releases/tag/v0.6.4
---
 pkgs/development/python-modules/ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index 5e0857d8c92f..5711a97c8a00 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "ollama";
-  version = "0.6.3";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama-python";
     tag = "v${version}";
-    hash = "sha256-aRpLVBgdEX8JDrKQJ63MklmEm+7H9iJsoT6okFL3gZU=";
+    hash = "sha256-6e4Xiis1vBh/896rMEN/WLXoNLPgF+ExLCoWu5N2qEU=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
