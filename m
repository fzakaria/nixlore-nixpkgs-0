From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boschshcpy: 0.6.19 -> 0.6.20
Date: Fri, 16 Oct 2026 20:36:29 +0000
Message-ID: <574975.patch.fae1dca06abe@nixpkgs.nixlore.dev>
In-Reply-To: <574975@nixpkgs.nixlore.dev>
References: <574975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574975/commits/fae1dca06abeb2849ba5f5f17458008034d4b3aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tschamm/boschshcpy/compare/v0.6.19...v0.6.20

Changelog: https://github.com/tschamm/boschshcpy/releases/tag/v0.6.20
---
 pkgs/development/python-modules/boschshcpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boschshcpy/default.nix b/pkgs/development/python-modules/boschshcpy/default.nix
index bfda85ea3fe4..45b0ab233f5f 100644
--- a/pkgs/development/python-modules/boschshcpy/default.nix
+++ b/pkgs/development/python-modules/boschshcpy/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boschshcpy";
-  version = "0.6.19";
+  version = "0.6.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tschamm";
     repo = "boschshcpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-skXWyHbrq0raVmmHR+M90J0HcRNOtyFOFErRdn53QKg=";
+    hash = "sha256-6hhJQJOUUjXRv6qJjHQWATfbtQ6AMPBPXMtVSuL4sKk=";
   };
 
   build-system = [ setuptools ];
