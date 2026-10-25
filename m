From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multipart: 2.0.0 -> 2.0.1
Date: Sun, 25 Oct 2026 17:33:11 +0000
Message-ID: <578914.patch.5486f5428d41@nixpkgs.nixlore.dev>
In-Reply-To: <578914@nixpkgs.nixlore.dev>
References: <578914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578914/commits/5486f5428d416f1d64ed5139b79c3a7739d03b5a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/defnull/multipart/compare/v2.0.0...v2.0.1

Changelog: https://github.com/defnull/multipart/blob/v2.0.1/CHANGELOG.rst
---
 pkgs/development/python-modules/multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multipart/default.nix b/pkgs/development/python-modules/multipart/default.nix
index 439de00b98cc..691fbf5b4687 100644
--- a/pkgs/development/python-modules/multipart/default.nix
+++ b/pkgs/development/python-modules/multipart/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multipart";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "defnull";
     repo = "multipart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1/G8qUnY7i5OvxkTSebC2pae9lzzfvnozJSVVylqB7w=";
+    hash = "sha256-Klo2HaIBo3xrCzQT2BxVpRCdaaKqCT1vtITMPABE6s0=";
   };
 
   build-system = [ flit-core ];
