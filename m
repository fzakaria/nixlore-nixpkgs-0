From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afdko: update dependencies
Date: Fri, 27 Mar 2026 22:04:58 +0000
Message-ID: <504236.patch.878bcac756d3@nixpkgs.nixlore.dev>
In-Reply-To: <504236@nixpkgs.nixlore.dev>
References: <504236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504236/commits/878bcac756d3bedb3742c71fdfaa02980529412a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index 06e0be5c82f3..a2bb7f770f32 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -9,10 +9,9 @@
   fetchFromGitHub,
   fetchpatch,
   fontmath,
-  fontpens,
   fonttools,
   libxml2,
-  mutatormath,
+  lxml,
   ninja,
   pytestCheckHook,
   runAllTests ? false,
@@ -88,14 +87,14 @@ buildPythonPackage (finalAttrs: {
     booleanoperations
     defcon
     fontmath
-    fontpens
     fonttools
-    mutatormath
+    lxml
     tqdm
     ufonormalizer
     ufoprocessor
   ]
   ++ defcon.optional-dependencies.lxml
+  ++ defcon.optional-dependencies.pens
   ++ fonttools.optional-dependencies.lxml
   ++ fonttools.optional-dependencies.ufo
   ++ fonttools.optional-dependencies.unicode
