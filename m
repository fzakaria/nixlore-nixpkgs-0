From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidyaml: add gitMinimal as missing configuration dependency
Date: Sat, 14 Nov 2026 14:26:16 +0000
Message-ID: <588199.patch.83327e75ab84@nixpkgs.nixlore.dev>
In-Reply-To: <588199@nixpkgs.nixlore.dev>
References: <588199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588199/commits/83327e75ab84bbc0db4eb49cfcc4f0be8705966d
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidyaml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rapidyaml/default.nix b/pkgs/development/python-modules/rapidyaml/default.nix
index bdcdd89ad82d..c9d434961554 100644
--- a/pkgs/development/python-modules/rapidyaml/default.nix
+++ b/pkgs/development/python-modules/rapidyaml/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   swig,
+  gitMinimal,
   cmake-build-extension,
   setuptools,
   setuptools-git,
@@ -29,6 +30,7 @@ buildPythonPackage (finalAttrs: {
     cmake-build-extension
     setuptools-scm
     setuptools-git
+    gitMinimal
     swig
   ];
 
