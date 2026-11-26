From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261122 -> 1.1.2.20261125
Date: Thu, 26 Nov 2026 00:36:22 +0000
Message-ID: <593364.patch.58eca3a89645@nixpkgs.nixlore.dev>
In-Reply-To: <593364@nixpkgs.nixlore.dev>
References: <593364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593364/commits/58eca3a89645377d92a9df4babcea7881a6129b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261125-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index ebf1f6d85371..a4578618b31b 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261122";
+  version = "1.1.2.20261125";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-74L3I3v676Zt/l38pE5BTngfB1ORY2hXfdsBZnehQUE=";
+    hash = "sha256-sbuEbRiSUzMgklwUn9YdLD0u95S2OWGPsRAvRX688hs=";
   };
 
   postPatch = ''
