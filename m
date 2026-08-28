From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maigret: 0.6.4 -> 0.6.5
Date: Fri, 28 Aug 2026 14:33:50 +0000
Message-ID: <557406.patch.e666f12168ae@nixpkgs.nixlore.dev>
In-Reply-To: <557406@nixpkgs.nixlore.dev>
References: <557406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557406/commits/e666f12168aebe3b89aebbbae7e96900a38d326b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soxoj/maigret/compare/v0.6.4...v0.6.5

Changelog: https://github.com/soxoj/maigret/blob/v0.6.5/CHANGELOG.md
---
 pkgs/by-name/ma/maigret/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index e35afc226f5b..e8fa151d54f7 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "maigret";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "maigret";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yJqJA+GWT6nZFoErpr44gWJbxZi/woAe2xF7dbrV+e0=";
+    hash = "sha256-EFdF7YsDIBC36j0rV/dUhwA0VILffGB28LG5Om/1geE=";
   };
 
   pythonRelaxDeps = true;
