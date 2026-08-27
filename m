From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvicare: 2.61.0 -> 2.62.0
Date: Thu, 27 Aug 2026 22:20:57 +0000
Message-ID: <557185.patch.99a855381d60@nixpkgs.nixlore.dev>
In-Reply-To: <557185@nixpkgs.nixlore.dev>
References: <557185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557185/commits/99a855381d60908f5390cd41cdeb8efc6bac6401
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openviess/PyViCare/compare/2.61.0...2.62.0

Changelog: https://github.com/openviess/PyViCare/releases/tag/2.62.0
---
 pkgs/development/python-modules/pyvicare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
index 6783b22e0480..b10e6acf7ee4 100644
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ b/pkgs/development/python-modules/pyvicare/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvicare";
-  version = "2.61.0";
+  version = "2.62.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openviess";
     repo = "PyViCare";
     tag = finalAttrs.version;
-    hash = "sha256-XW6BKMHyymztLCVDDhWhiMVjVSyr1+7ScrM4iqASAeI=";
+    hash = "sha256-E3eUXffXZsQsm2XPpsIxaHo2HW3VqWFiud5Cg1cFKLc=";
   };
 
   postPatch = ''
