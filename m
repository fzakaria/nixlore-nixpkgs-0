From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.piccolo: 1.39.0 -> 1.40.0
Date: Tue, 08 Dec 2026 08:13:39 +0000
Message-ID: <599111.patch.1dd80867b2ba@nixpkgs.nixlore.dev>
In-Reply-To: <599111@nixpkgs.nixlore.dev>
References: <599111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599111/commits/1dd80867b2ba3001f35d485c05ac69e3be434d48
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/piccolo-orm/piccolo/compare/1.39.0...1.40.0

Changelog: https://github.com/piccolo-orm/piccolo/blob/1.40.0/CHANGES.rst
---
 pkgs/development/python-modules/piccolo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/piccolo/default.nix b/pkgs/development/python-modules/piccolo/default.nix
index b7043d016c1e..d81427a78d93 100644
--- a/pkgs/development/python-modules/piccolo/default.nix
+++ b/pkgs/development/python-modules/piccolo/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "piccolo";
-  version = "1.39.0";
+  version = "1.40.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piccolo-orm";
     repo = "piccolo";
     tag = finalAttrs.version;
-    hash = "sha256-uF/OyJCFdVcC8GEaEq4cYRfU3tMAg5P3XioVakjLaIA=";
+    hash = "sha256-Vl6Te+heG2gvJztul6idrsSxeIjWl+R6Zk0xlYMMfSs=";
   };
 
   build-system = [ setuptools ];
