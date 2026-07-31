From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: render the juce, memcached and redis hook sections
Date: Fri, 31 Jul 2026 07:52:17 +0000
Message-ID: <547666.patch.1f7a9bec721e@nixpkgs.nixlore.dev>
In-Reply-To: <547666@nixpkgs.nixlore.dev>
References: <547666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547666/commits/1f7a9bec721e70810886fef78f7d67cfaf228ec9
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These sections exist on disk under doc/hooks/ but were missing from the index include list.

doc: add redirects for juce.projucerHook and its variables
---
 doc/hooks/index.md        |  3 +++
 doc/hooks/juce.section.md |  4 ++--
 doc/redirects.json        | 27 +++++++++++++++++++++++++++
 3 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 1b2459ad200e..a97793d0ae7a 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -21,11 +21,13 @@ gnome.section.md
 haredo.section.md
 installShellFiles.section.md
 installFonts.section.md
+juce.section.md
 julec.section.md
 just.section.md
 libglycin.section.md
 libiconv.section.md
 libxml2.section.md
+memcached-test-hook.section.md
 meson.section.md
 mpi-check-hook.section.md
 ninja.section.md
@@ -41,6 +43,7 @@ pnpm.section.md
 postgresql-test-hook.section.md
 premake.section.md
 python.section.md
+redis-test-hook.section.md
 scons.section.md
 tauri.section.md
 tetex-tex-live.section.md
diff --git a/doc/hooks/juce.section.md b/doc/hooks/juce.section.md
index 770a20ae2df8..b7e9798e7444 100644
--- a/doc/hooks/juce.section.md
+++ b/doc/hooks/juce.section.md
@@ -24,10 +24,10 @@ stdenv.mkDerivation {
 
 ## Variables controlling `juce.projucerHook` {#juce-projucer-hook-variables}
 
-### `dontUseProjucerConfigure`
+### `dontUseProjucerConfigure` {#juce-dontuseprojucerconfigure}
 
 Disables `projucerConfigurePhase`
 
-### `dontUseProjucerInstall`
+### `dontUseProjucerInstall` {#juce-dontuseprojucerinstall}
 
 Disables `projucerInstallPhase`
diff --git a/doc/redirects.json b/doc/redirects.json
index 851bd489bef7..a36ac7fdf522 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -218,6 +218,21 @@
   "julec-hook-variables": [
     "index.html#julec-hook-variables"
   ],
+  "juce-projucer-hook": [
+    "index.html#juce-projucer-hook"
+  ],
+  "juce-projucer-hook-example": [
+    "index.html#juce-projucer-hook-example"
+  ],
+  "juce-projucer-hook-variables": [
+    "index.html#juce-projucer-hook-variables"
+  ],
+  "juce-dontuseprojucerconfigure": [
+    "index.html#juce-dontuseprojucerconfigure"
+  ],
+  "juce-dontuseprojucerinstall": [
+    "index.html#juce-dontuseprojucerinstall"
+  ],
   "libcxxhardeningextensive": [
     "index.html#libcxxhardeningextensive"
   ],
@@ -2450,6 +2465,18 @@
   "sec-checkpoint-build-example": [
     "index.html#sec-checkpoint-build-example"
   ],
+  "sec-redisTestHook": [
+    "index.html#sec-redisTestHook"
+  ],
+  "sec-redisTestHook-variables": [
+    "index.html#sec-redisTestHook-variables"
+  ],
+  "sec-memcachedTestHook": [
+    "index.html#sec-memcachedTestHook"
+  ],
+  "sec-memcachedTestHook-variables": [
+    "index.html#sec-memcachedTestHook-variables"
+  ],
   "chap-images": [
     "index.html#chap-images"
   ],
