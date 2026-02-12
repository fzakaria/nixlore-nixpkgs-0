From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.nrgkick-api: 1.7.0 -> 1.7.1
Date: Thu, 12 Feb 2026 07:48:53 +0000
Message-ID: <489705.patch.6c10e63304cc@nixpkgs.nixlore.dev>
In-Reply-To: <489705@nixpkgs.nixlore.dev>
References: <489705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489705/commits/6c10e63304cce2718db043fac0056e552a9376f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andijakl/nrgkick-api/compare/v1.7.0...v1.7.1

Changelog: https://github.com/andijakl/nrgkick-api/releases/tag/v1.7.1
---
 pkgs/development/python-modules/nrgkick-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nrgkick-api/default.nix b/pkgs/development/python-modules/nrgkick-api/default.nix
index c02cbedc3eee..071b8ec2d115 100644
--- a/pkgs/development/python-modules/nrgkick-api/default.nix
+++ b/pkgs/development/python-modules/nrgkick-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nrgkick-api";
-  version = "1.7.0";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andijakl";
     repo = "nrgkick-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q9mLX+DjNSyvjJ6hNPZckaHTNNelOsOlOe9XeVqutaU=";
+    hash = "sha256-ZOVSQOjFPVnm3xnkhp+KFC9YbASEfzB05VpSzKcXJiU=";
   };
 
   build-system = [ setuptools ];
