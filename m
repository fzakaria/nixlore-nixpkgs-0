From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-parser-rs: 0.1.3 -> 0.1.4
Date: Sat, 27 Dec 2025 22:43:36 +0000
Message-ID: <474656.patch.b396525042f9@nixpkgs.nixlore.dev>
In-Reply-To: <474656@nixpkgs.nixlore.dev>
References: <474656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474656/commits/b396525042f96584a10a805422b633538bebda0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ua-parser/uap-rust/compare/ua-parser-rs-0.1.3...ua-parser-rs-0.1.4
---
 pkgs/development/python-modules/ua-parser-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ua-parser-rs/default.nix b/pkgs/development/python-modules/ua-parser-rs/default.nix
index a79e9c8c58f0..9f1d8b4ba7d9 100644
--- a/pkgs/development/python-modules/ua-parser-rs/default.nix
+++ b/pkgs/development/python-modules/ua-parser-rs/default.nix
@@ -10,20 +10,20 @@
 
 buildPythonPackage rec {
   pname = "ua-parser-rs";
-  version = "0.1.3";
+  version = "0.1.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ua-parser";
     repo = "uap-rust";
     tag = "ua-parser-rs-${version}";
-    hash = "sha256-Tro3aPjqDN/9c3wBUDDafDpdYXhHEAHeP8NwoU9a4u0=";
+    hash = "sha256-8IU4NNW0v2zl6COtL6o7FALxqYNVKBGhERugxpXIN5g=";
     fetchSubmodules = true;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-NZpMW8cFXXpkSP8jMcXMiDyfyIuhR5C0TUzBsJVkOEE=";
+    hash = "sha256-PNkyd9/0DdIqEmXbnw3dZs5ajWSo0rLhjJwRu3H06Cc=";
   };
 
   buildAndTestSubdir = "ua-parser-py";
