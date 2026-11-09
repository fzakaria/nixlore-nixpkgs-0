From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.10.30 -> 2026.11.07
Date: Mon, 09 Nov 2026 09:50:09 +0000
Message-ID: <585351.patch.55441ab3beb1@nixpkgs.nixlore.dev>
In-Reply-To: <585351@nixpkgs.nixlore.dev>
References: <585351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585351/commits/55441ab3beb18c608b8e8efc68f1e4736717d27b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.10.30...2026.11.07

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.11.07
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 070464af7b5e..50191500fb64 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.10.30";
+  version = "2026.11.07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-GneMIrdl+pO13fgxubZ1LxwbepVLyYEcIqaXiYr+H6o=";
+    hash = "sha256-3sh/IDu73Z6ZHOWUio/CW2mCRT3k1ImibG+fGuQ5lAg=";
   };
 
   build-system = [ hatchling ];
