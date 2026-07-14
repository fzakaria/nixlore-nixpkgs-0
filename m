From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: fix additional malformed fenced divs
Date: Tue, 14 Jul 2026 21:04:25 +0000
Message-ID: <541946.patch.35260ee51a5e@nixpkgs.nixlore.dev>
In-Reply-To: <541946@nixpkgs.nixlore.dev>
References: <541946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541946/commits/35260ee51a5e16a075c748da65f878d4baee5ee6
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fixed-point-arguments.chapter.md | 1 +
 lib/customisation.nix                              | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
index 197aea8136d5..38601a64eae4 100644
--- a/doc/build-helpers/fixed-point-arguments.chapter.md
+++ b/doc/build-helpers/fixed-point-arguments.chapter.md
@@ -143,3 +143,4 @@ lib.extendMkDerivation {
     });
 }
 ```
+:::
diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..883f99928a49 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -564,7 +564,7 @@ rec {
 
     # Examples
 
-    :::{#ex-makeScope .example}
+    :::{.example #ex-makeScope}
     # Create an interdependent package set on top of `pkgs`
 
     The functions in `foo.nix` and `bar.nix` can depend on each other, in the sense that `foo.nix` can contain a function that expects `bar` as an attribute in its argument.
@@ -593,7 +593,7 @@ rec {
     ```
     :::
 
-    :::{#ex-makeScope-callPackage .example}
+    :::{.example #ex-makeScope-callPackage}
     # Using `callPackage` from a scope
 
     ```nix
