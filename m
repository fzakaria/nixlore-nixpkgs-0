From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rfc3161-client: 1.0.4 -> 1.0.5
Date: Sun, 28 Sep 2025 00:36:24 +0000
Message-ID: <446801.patch.a3eef9f05b96@nixpkgs.nixlore.dev>
In-Reply-To: <446801@nixpkgs.nixlore.dev>
References: <446801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446801/commits/a3eef9f05b96e112183ceee7fdccfd6d328782e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trailofbits/rfc3161-client/compare/v1.0.4...v1.0.5

Changelog: https://github.com/trailofbits/rfc3161-client/releases/tag/v1.0.5
---
 pkgs/development/python-modules/rfc3161-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
index d1929086a19f..ab9df7c1aadd 100644
--- a/pkgs/development/python-modules/rfc3161-client/default.nix
+++ b/pkgs/development/python-modules/rfc3161-client/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "rfc3161-client";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "rfc3161-client";
     tag = "v${version}";
-    hash = "sha256-/+vKpd7wLFa7BgczzI27fLykxq5q4q1PC3QpoAO2E7M=";
+    hash = "sha256-EF4d9MnBhWt99vy2MOK+u0aUQ3ZEH/8mYezlWQtGvhU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
