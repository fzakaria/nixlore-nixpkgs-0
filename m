From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.regex: 2026.9.29 -> 2026.11.19
Date: Sun, 22 Nov 2026 03:30:35 +0000
Message-ID: <591573.patch.2d122269502c@nixpkgs.nixlore.dev>
In-Reply-To: <591573@nixpkgs.nixlore.dev>
References: <591573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591573/commits/2d122269502cd9688b48106bbbb4636acf8f092c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mrabarnett/mrab-regex/compare/2026.9.29...2026.11.19

Changelog: https://github.com/mrabarnett/mrab-regex/blob/2026.11.19/changelog.txt
---
 pkgs/development/python-modules/regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index 3b4e61a480f6..ae860500f558 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "regex";
-  version = "2026.9.29";
+  version = "2026.11.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mrabarnett";
     repo = "mrab-regex";
     tag = finalAttrs.version;
-    hash = "sha256-9WiynNc25LhHzooLEU4AubVFc6fXAJnBjqPIvfk/l44=";
+    hash = "sha256-1ac/P+CS3P96+3Fsw0urhbkHFVlDh1mu/jGMuy2jdzU=";
   };
 
   build-system = [ setuptools ];
