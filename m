From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.11.07 -> 2026.11.10
Date: Wed, 11 Nov 2026 09:43:49 +0000
Message-ID: <586647.patch.dfd1808d57d2@nixpkgs.nixlore.dev>
In-Reply-To: <586647@nixpkgs.nixlore.dev>
References: <586647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586647/commits/dfd1808d57d2040a611aacefaa9f8f9d7d979b8d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.11.07...2026.11.10

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.11.10
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 50191500fb64..fbc6b30a5f53 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.11.07";
+  version = "2026.11.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-3sh/IDu73Z6ZHOWUio/CW2mCRT3k1ImibG+fGuQ5lAg=";
+    hash = "sha256-KyUkun6BX7F2woQATPOr4JEW5ttxXOKCa3OqTa9y+4A=";
   };
 
   build-system = [ hatchling ];
