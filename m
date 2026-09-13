From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylutron: 0.4.2 -> 0.4.5
Date: Sun, 13 Sep 2026 06:56:43 +0000
Message-ID: <562803.patch.7630fda5b0f3@nixpkgs.nixlore.dev>
In-Reply-To: <562803@nixpkgs.nixlore.dev>
References: <562803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562803/commits/7630fda5b0f3355c049200f8116d6c519a3384f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thecynic/pylutron/compare/0.4.2...0.4.5

Changelog: https://github.com/thecynic/pylutron/releases/tag/0.4.5
---
 pkgs/development/python-modules/pylutron/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylutron/default.nix b/pkgs/development/python-modules/pylutron/default.nix
index 3c2a2c42309d..5f4f6b88d506 100644
--- a/pkgs/development/python-modules/pylutron/default.nix
+++ b/pkgs/development/python-modules/pylutron/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylutron";
-  version = "0.4.2";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thecynic";
     repo = "pylutron";
     tag = finalAttrs.version;
-    hash = "sha256-W0QiOiaUh2/kNNxdPlQLyc4HorDAxZLc+zsftNC0Ah4=";
+    hash = "sha256-xpa/kZv4cwNuadTuVhopFJSBP4eGzsSQOadcAiM/RKY=";
   };
 
   postPatch = ''
