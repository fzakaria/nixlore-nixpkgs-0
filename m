From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-spelling: fix build
Date: Thu, 19 Mar 2026 21:33:34 +0000
Message-ID: <501427.patch.6a6d2278b8fc@nixpkgs.nixlore.dev>
In-Reply-To: <501427@nixpkgs.nixlore.dev>
References: <501427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501427/commits/6a6d2278b8fc01fe39b01cdc10d6d89887b2ca18
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-spelling/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index 8f6632c129db..ea30fa2e928d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   sphinx,
   pyenchant,
-  setuptools,
-  setuptools-scm,
+  hatchling,
+  hatch-vcs,
   wheel,
 }:
 
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
-    setuptools-scm
+    hatchling
+    hatch-vcs
     wheel
   ];
 
