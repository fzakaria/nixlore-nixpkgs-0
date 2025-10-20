From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/45] fetchDenoDeps: fix doc headings
Date: Mon, 20 Oct 2025 16:53:19 +0000
Message-ID: <453904.patch.787f87628ef8@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/787f87628ef80441e0de1cc15d4b7c6c83a61020
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md |  2 +-
 doc/redirects.json                             | 12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 929b281bcb7f..b6386301493d 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -913,7 +913,7 @@ stdenv.mkDerivation (finalAttrs: {
 
 `fetchDenoDeps` allows you to create a derivation containing all dependencies needed to run a [Deno](https://deno.com/) package.
 
-### Usage
+### Usage {#javascript-fetchDenoDeps-usage}
 
 1. Define the derivation for the dependencies like this:
 
diff --git a/doc/redirects.json b/doc/redirects.json
index b4cec3d403eb..f3a4ebacfa50 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3384,6 +3384,18 @@
   "javascript-buildNpmPackage-importNpmLock.buildNodeModules": [
     "index.html#javascript-buildNpmPackage-importNpmLock.buildNodeModules"
   ],
+  "javascript-fetchDenoDeps": [
+    "index.html#javascript-fetchDenoDeps"
+  ],
+  "javascript-fetchDenoDeps-usage": [
+    "index.html#javascript-fetchDenoDeps-usage"
+  ],
+  "javascript-fetchDenoDeps-missing-deno-features": [
+    "index.html#javascript-fetchDenoDeps-missing-deno-features"
+  ],
+  "javascript-fetchDenoDeps-missing-deno-features-type-files": [
+    "index.html#javascript-fetchDenoDeps-missing-deno-features-type-files"
+  ],
   "javascript-corepack": [
     "index.html#javascript-corepack"
   ],
