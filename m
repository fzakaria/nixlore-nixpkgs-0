From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261126 -> 1.1.2.20261127
Date: Sat, 28 Nov 2026 08:44:38 +0000
Message-ID: <594504.patch.44f03bcc0228@nixpkgs.nixlore.dev>
In-Reply-To: <594504@nixpkgs.nixlore.dev>
References: <594504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594504/commits/44f03bcc0228a4138c96dbddc5898bd69c5b00e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261127-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 77864322613b..199d07ac8f48 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261126";
+  version = "1.1.2.20261127";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-umw+imd4rvZ2/jy8DJYT2n6xYxm3mXnsj7zNjGQI9cw=";
+    hash = "sha256-y0rCsdpu6MDkyLBg3FlQoFukuIUG3gb9dAB0keSmCLE=";
   };
 
   postPatch = ''
