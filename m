From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.11.20 -> 2026.11.27
Date: Sat, 28 Nov 2026 08:23:34 +0000
Message-ID: <594491.patch.befdaedb9f5f@nixpkgs.nixlore.dev>
In-Reply-To: <594491@nixpkgs.nixlore.dev>
References: <594491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594491/commits/befdaedb9f5f5b5b031079489d864a69b22c5879
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.11.20...2026.11.27

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.11.27
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index b573a91bcde7..22ecde13797c 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.11.20";
+  version = "2026.11.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-LMhRALL0cDKHTnhN4UzPqjNYbA5xr7epD2DYYIruAGo=";
+    hash = "sha256-nJ3GCMPpkroGLqthoS5ZiAGHpX8E/RT0uo/Q8HDWS2M=";
   };
 
   build-system = [ hatchling ];
