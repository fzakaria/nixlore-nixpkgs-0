From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/types: enable lib.types doc-comment rendering
Date: Sat, 03 Oct 2026 14:10:44 +0000
Message-ID: <569842.patch.d3b47458b1a0@nixpkgs.nixlore.dev>
In-Reply-To: <569842@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842/commits/d3b47458b1a04c4e4d333703188f2a1d58e6a38a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/function-catalog.json | 5 +++++
 doc/redirects.json        | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/doc/function-catalog.json b/doc/function-catalog.json
index c8e419a285cd..7a896eeb20de 100644
--- a/doc/function-catalog.json
+++ b/doc/function-catalog.json
@@ -35,9 +35,14 @@
     {
       "id": "derivations",
       "description": "miscellaneous derivation-specific functions"
+    },
+    {
+      "id": "types",
+      "description": "module system types"
     }
   ],
   "sources": [
+    { "path": "lib.types", "file": "lib/types.nix", "groups": ["types"] },
     { "path": "lib.trivial", "file": "lib/trivial.nix", "groups": ["trivial"] },
     {
       "path": "lib.fixedPoints",
diff --git a/doc/redirects.json b/doc/redirects.json
index 6e62c5579315..6fb066812def 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -783,6 +783,9 @@
   "sec-functions-library-derivations": [
     "index.html#sec-functions-library-derivations"
   ],
+  "sec-functions-library-types": [
+    "index.html#sec-functions-library-types"
+  ],
   "sec-generators": [
     "index.html#sec-generators"
   ],
