From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.checkdmarc: 6.0.3 -> 6.0.4
Date: Thu, 15 Oct 2026 08:09:43 +0000
Message-ID: <574347.patch.efd9a3c58ab2@nixpkgs.nixlore.dev>
In-Reply-To: <574347@nixpkgs.nixlore.dev>
References: <574347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574347/commits/efd9a3c58ab26af62dcfb61211d25925ba9fb76b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/domainaware/checkdmarc/compare/6.0.3...6.0.4

Changelog: https://github.com/domainaware/checkdmarc/blob/6.0.4/CHANGELOG.md
---
 pkgs/development/python-modules/checkdmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/checkdmarc/default.nix b/pkgs/development/python-modules/checkdmarc/default.nix
index 3549016ba893..524f926c6efa 100644
--- a/pkgs/development/python-modules/checkdmarc/default.nix
+++ b/pkgs/development/python-modules/checkdmarc/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "checkdmarc";
-  version = "6.0.3";
+  version = "6.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "checkdmarc";
     tag = finalAttrs.version;
-    hash = "sha256-K+0dgpJRtfsrXdyjL84TOv/Bju0nXK4jenAdbjx9D8s=";
+    hash = "sha256-14+B2LgOmAlkHG/Ioxyh/CibuYPomc5GuB0TBqi6emI=";
   };
 
   pythonRelaxDeps = [
