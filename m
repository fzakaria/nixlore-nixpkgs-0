From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.selectolax: 0.4.7 -> 0.4.10
Date: Sun, 05 Jul 2026 20:38:47 +0000
Message-ID: <538778.patch.520d91899d7b@nixpkgs.nixlore.dev>
In-Reply-To: <538778@nixpkgs.nixlore.dev>
References: <538778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538778/commits/520d91899d7bd667657850d9a36e923db1a968ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rushter/selectolax/compare/v0.4.7...v0.4.10

Changelog: https://github.com/rushter/selectolax/blob/v0.4.10/CHANGES.md
(cherry picked from commit 2bad535bb1e0f9ab17212b0870d027734d62d97e)
---
 pkgs/development/python-modules/selectolax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
index 53889ff5be8a..05e4c2a5d46a 100644
--- a/pkgs/development/python-modules/selectolax/default.nix
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "selectolax";
-  version = "0.4.7";
+  version = "0.4.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
     repo = "selectolax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W2Icz600qu7XWLQuaevWFOji270wAmG3VmCxaAODLGw=";
+    hash = "sha256-kLzeAz5dEUnD9zMN2iWt2FOCoF7MFpkjloB35wnB7VU=";
   };
 
   patches = [
