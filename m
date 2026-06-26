From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioecowitt: 2025.9.2 -> 2026.6.0
Date: Fri, 26 Jun 2026 20:47:19 +0000
Message-ID: <535808.patch.496fe252e00c@nixpkgs.nixlore.dev>
In-Reply-To: <535808@nixpkgs.nixlore.dev>
References: <535808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535808/commits/496fe252e00c5db13f6df611313a3ac3709cb1bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioecowitt/compare/2025.9.2...2026.6.0

Changelog: https://github.com/home-assistant-libs/aioecowitt/releases/tag/2026.6.0
---
 pkgs/development/python-modules/aioecowitt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioecowitt/default.nix b/pkgs/development/python-modules/aioecowitt/default.nix
index 1e6f5b5a6bfc..81f42e2bc72e 100644
--- a/pkgs/development/python-modules/aioecowitt/default.nix
+++ b/pkgs/development/python-modules/aioecowitt/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aioecowitt";
-  version = "2025.9.2";
+  version = "2026.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioecowitt";
     tag = version;
-    hash = "sha256-lQ2t8u3+sk8wnNfCZs2yhe9nsZwiGBHXPDz95egacsI=";
+    hash = "sha256-xnF2Zn0XfV7elYGPCfY0WKzmDyFKXU3yh6Bab7llbzw=";
   };
 
   build-system = [ setuptools ];
