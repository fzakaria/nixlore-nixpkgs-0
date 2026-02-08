From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3.pkgs.psnawp: 3.0.1 -> 3.0.2
Date: Sun, 08 Feb 2026 09:03:01 +0000
Message-ID: <488256.patch.617ac57368d8@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/617ac57368d8a796719d25eb0c3aac11eaebc0fc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/YoshikageKira/psnawp/compare/v3.0.1...v3.0.2

Changelog: https://codeberg.org/YoshikageKira/psnawp/releases/tag/v3.0.2
---
 pkgs/development/python-modules/psnawp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psnawp/default.nix b/pkgs/development/python-modules/psnawp/default.nix
index 253641d2634d..39a262a7b6ee 100644
--- a/pkgs/development/python-modules/psnawp/default.nix
+++ b/pkgs/development/python-modules/psnawp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "psnawp";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "YoshikageKira";
     repo = "psnawp";
     tag = "v${version}";
-    hash = "sha256-qENKZC5U4jedl2RvmIGk52r0Vd/oMLEcp6DERYLctAs=";
+    hash = "sha256-RpJYQNG9+N5XUOIySOZvVLCT6kiLYGaq0Lt8CTLRvBA=";
   };
 
   build-system = [ poetry-core ];
