From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hdate: 1.2.1 -> 1.2.2
Date: Tue, 08 Sep 2026 08:38:10 +0000
Message-ID: <561196.patch.e29d63f7ef1d@nixpkgs.nixlore.dev>
In-Reply-To: <561196@nixpkgs.nixlore.dev>
References: <561196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561196/commits/e29d63f7ef1d05f1bbe758dc8511b5813ed1d2af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-libhdate/py-libhdate/compare/v1.2.1...v1.2.2

Changelog: https://github.com/py-libhdate/py-libhdate/blob/v1.2.2/CHANGELOG.md
---
 pkgs/development/python-modules/hdate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
index 4b6d6437a03a..457717f63e8f 100644
--- a/pkgs/development/python-modules/hdate/default.nix
+++ b/pkgs/development/python-modules/hdate/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "hdate";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "py-libhdate";
     repo = "py-libhdate";
     tag = "v${version}";
-    hash = "sha256-6CCaHnpZEU7krLzkRKRF4Iui7Vd7AOfIn1fTzIdxPtw=";
+    hash = "sha256-3MOxDVrEMuMfk/fCCo6IItqR1DMr/0KN7L4hYjMYCGM=";
   };
 
   pythonRelaxDeps = [
