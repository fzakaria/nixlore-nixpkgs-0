From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.orbax-checkpoint: 0.12.10 -> 0.12.11
Date: Mon, 16 Nov 2026 16:58:27 +0000
Message-ID: <589094.patch.b41009048e6e@nixpkgs.nixlore.dev>
In-Reply-To: <589094@nixpkgs.nixlore.dev>
References: <589094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589094/commits/b41009048e6e5f0cd6aa70ee8ed29ab062d6c608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/orbax/compare/v0.12.10...v0.12.11

Changelog: https://github.com/google/orbax/blob/v0.12.11/checkpoint/CHANGELOG.md
---
 pkgs/development/python-modules/orbax-checkpoint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 63120ed55288..906804b479c2 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orbax-checkpoint";
-  version = "0.12.10";
+  version = "0.12.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "orbax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fyVrXXIDN3SIk+5Ff3ARNJ8pY3H3ySynPhRV5uRXr0k=";
+    hash = "sha256-xeTZKIen7rze0VjbhQs2oeKoi1QYleuMZZ7sH+LSfRE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/checkpoint";
