From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.11.12 -> 2026.11.13
Date: Fri, 13 Nov 2026 21:26:22 +0000
Message-ID: <587848.patch.deecd0c3248d@nixpkgs.nixlore.dev>
In-Reply-To: <587848@nixpkgs.nixlore.dev>
References: <587848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587848/commits/deecd0c3248dc8659eb85ee21d414eb77cdf1cbf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.11.12...2026.11.13

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.11.13
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 72a93af3683b..32e98c272b94 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.11.12";
+  version = "2026.11.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-6uuUNt5cXzBQXpntMl1mczv0g9f3j2qitbPUtU7Gc0U=";
+    hash = "sha256-CjYkckGk/Y9t4VihMGJtCEdhJm+ox5+2YEp8m5nAGs8=";
   };
 
   build-system = [ hatchling ];
