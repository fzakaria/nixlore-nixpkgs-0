From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.logurich: 0.7.1 -> 0.9.2
Date: Mon, 06 Apr 2026 18:44:22 +0000
Message-ID: <507345.patch.4ec612a329c6@nixpkgs.nixlore.dev>
In-Reply-To: <507345@nixpkgs.nixlore.dev>
References: <507345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507345/commits/4ec612a329c6b8e48fc8cb7339e0572d58cd351e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PakitoSec/logurich/compare/v0.7.1...v0.9.2

Changelog: https://github.com/PakitoSec/logurich/releases/tag/vv0.9.2
---
 pkgs/development/python-modules/logurich/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/logurich/default.nix b/pkgs/development/python-modules/logurich/default.nix
index d5797f8bd0ae..0e65d7f47acc 100644
--- a/pkgs/development/python-modules/logurich/default.nix
+++ b/pkgs/development/python-modules/logurich/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logurich";
-  version = "0.7.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PakitoSec";
     repo = "logurich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Ez1tS/kDguq8mQImiu2/h64YsBCTVv4b4sT/tJaD7E=";
+    hash = "sha256-rQuASijZnIPM5+00U7n4+rTBiUILCcCH+UW56NCTr2k=";
   };
 
   postPatch = ''
