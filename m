From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/39] python3Packages.systemrdl-compiler: fix build
Date: Thu, 02 Jul 2026 11:06:49 +0000
Message-ID: <537770.patch.2e415623174d@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/2e415623174d691cae60c4f74861f7704acd5024
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/systemrdl-compiler/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/systemrdl-compiler/default.nix b/pkgs/development/python-modules/systemrdl-compiler/default.nix
index 7763a6a78b19..4c655d0df55e 100644
--- a/pkgs/development/python-modules/systemrdl-compiler/default.nix
+++ b/pkgs/development/python-modules/systemrdl-compiler/default.nix
@@ -8,6 +8,7 @@
   markdown,
   setuptools,
   setuptools-scm,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -32,6 +33,7 @@ buildPythonPackage (finalAttrs: {
     antlr4-python3-runtime
     colorama
     markdown
+    typing-extensions
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
