From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sfrbox-api: 0.1.0 -> 0.1.1
Date: Sat, 28 Mar 2026 17:22:19 +0000
Message-ID: <504422.patch.1e214fc86855@nixpkgs.nixlore.dev>
In-Reply-To: <504422@nixpkgs.nixlore.dev>
References: <504422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504422/commits/1e214fc86855b73b864b51ba3fff6618f9c43bae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/sfrbox-api/compare/v0.1.0...v0.1.1

Changelog: https://github.com/hacf-fr/sfrbox-api/releases/tag/v0.1.1
---
 pkgs/development/python-modules/sfrbox-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sfrbox-api/default.nix b/pkgs/development/python-modules/sfrbox-api/default.nix
index cf5e50c40c18..871565303c8b 100644
--- a/pkgs/development/python-modules/sfrbox-api/default.nix
+++ b/pkgs/development/python-modules/sfrbox-api/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "sfrbox-api";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "sfrbox-api";
     tag = "v${version}";
-    hash = "sha256-B29wpOr8yClAuA0KfWTCs4nRLOm2gMU8ayyr5VbF+qQ=";
+    hash = "sha256-hK4d9wy2+wUp8elEHW0suu9frYPNnwFUlIRvjTXfRkc=";
   };
 
   build-system = [ poetry-core ];
