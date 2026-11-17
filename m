From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.black: 26.5.1 -> 26.10.1
Date: Tue, 17 Nov 2026 09:42:49 +0000
Message-ID: <589427.patch.2d5127512532@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/2d512751253292c52b4208cc60c0b178a1cef309
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psf/black/blob/26.10.1/CHANGES.md
---
 pkgs/development/python-modules/black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index ee547c137c06..3aa08c458868 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "black";
-  version = "26.5.1";
+  version = "26.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psf";
     repo = "black";
     tag = finalAttrs.version;
-    hash = "sha256-xALg9ta0U2V6i/b7VYiPKu0oNnHfg9T+XuK3CvqJmjs=";
+    hash = "sha256-vumVP4nzNTSkOT2Y2hY41WOF/39a6kIBHDaVFoKXYpk=";
   };
 
   build-system = [
