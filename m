From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysma: 1.1.2 -> 1.1.4
Date: Tue, 30 Jun 2026 08:35:56 +0000
Message-ID: <536954.patch.098fbfa684c0@nixpkgs.nixlore.dev>
In-Reply-To: <536954@nixpkgs.nixlore.dev>
References: <536954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536954/commits/098fbfa684c0ac1cbb57671b987b881391f4cdc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kellerza/pysma/compare/v1.1.2...v1.1.4

Changelog: https://github.com/kellerza/pysma/blob/v1.1.4/CHANGELOG.md
---
 pkgs/development/python-modules/pysma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
index 7795900f8957..1e9c9a01c5f3 100644
--- a/pkgs/development/python-modules/pysma/default.nix
+++ b/pkgs/development/python-modules/pysma/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysma";
-  version = "1.1.2";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kellerza";
     repo = "pysma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w+uOmFJkfT0speP5hCdWVwGUbyNlidwunsx3Z9O3X9Q=";
+    hash = "sha256-lb4a/SI2beTkpe/YcuGD90Mj1WKRZzAUwWL7KO26UqE=";
   };
 
   postPatch = ''
