From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] source2viewer-cli: 19.2 -> 20.0
Date: Thu, 29 Oct 2026 01:01:29 +0000
Message-ID: <580329.patch.b02900f3efc3@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/b02900f3efc3cb56b2c8cceeb7f28c2994bc6d08
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9912c930139a9b65a974decf5b7484e5acb04cb6)
---
 pkgs/by-name/so/source2viewer-cli/deps.json   | 41 ++++++++-----------
 pkgs/by-name/so/source2viewer-cli/package.nix |  4 +-
 2 files changed, 20 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/deps.json b/pkgs/by-name/so/source2viewer-cli/deps.json
index 6d91035bd346..eb0af4250d75 100644
--- a/pkgs/by-name/so/source2viewer-cli/deps.json
+++ b/pkgs/by-name/so/source2viewer-cli/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Blake3",
-    "version": "2.0.0",
-    "hash": "sha256-WN+SuzMiv8UfT3r0r124wcbs/8OOixjpZkYwdTfeHvc="
+    "version": "3.0.2",
+    "hash": "sha256-ZDgpdZQdFjmjyd17MUdFN7W1yL/TCiulNcjnn+PUS4Y="
   },
   {
     "pname": "ConsoleAppFramework",
@@ -36,33 +36,28 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "3.119.2",
-    "hash": "sha256-A9F397K5FfLeOsNZacKmUh4IU/WMK60B4Z6TEtS/oqo="
+    "version": "4.151.1",
+    "hash": "sha256-LR/u8j8o5VhkythEn3tgq/XW2xqmHsB674N+ng6u5z4="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "3.119.2",
-    "hash": "sha256-79BCLZAYjfHP1DZKgB+hsyyBlhnyZQPi+Swvs0RYnng="
+    "version": "4.151.1",
+    "hash": "sha256-8zqhEf9CQc+MsDeXEB3vwOWq3rHWuwCAd3iFQ/uLApo="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.119.2",
-    "hash": "sha256-KEeGqSiyAiMbzLgH/0JkwUz/pWcL49gYB1T1YLkMPaI="
+    "version": "4.151.1",
+    "hash": "sha256-nt58+/t4OynYqY99sjOxsQwDLJF88nD8Z+Wwj5DavdU="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.119.2",
-    "hash": "sha256-CI6dg+MlxX8t+vbnkxtd5QE3xalMKkA8LUSudxg7TNU="
+    "version": "4.151.1",
+    "hash": "sha256-pulHlVVEDtj9MO5zeEcBRFIYR66keeHv2IXzyAE/5Fg="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.5",
-    "hash": "sha256-iZrjJEZU+GnKBWYLi0+NUc+yYKrCSQkaLmQrGDQyyeE="
-  },
-  {
-    "pname": "System.IO.Hashing",
-    "version": "9.0.11",
-    "hash": "sha256-TlrAIz1kWyCBCpEZzcvR9Bir1NMJUqKxXtbgjPjPFYs="
+    "version": "10.0.10",
+    "hash": "sha256-TPzhNJAi0x/X5NoYu62MbRLB7GgVCneSqRDbV3aYQ0M="
   },
   {
     "pname": "TinyBCSharp",
@@ -71,8 +66,8 @@
   },
   {
     "pname": "TinyEXR.NET",
-    "version": "0.3.11",
-    "hash": "sha256-/FRb3ZKlACiSM+q8Fj5zEvVMyNmOaO1O/w2c/NULBgA="
+    "version": "1.1.0",
+    "hash": "sha256-QFkFY45RHhkIDJam9FbY7q79ZV2v+d0pvlbSt4vvJXc="
   },
   {
     "pname": "ValveKeyValue",
@@ -81,8 +76,8 @@
   },
   {
     "pname": "ValvePak",
-    "version": "4.0.0.142",
-    "hash": "sha256-NjrVgZgXIQOZ2lHrnN1cLlZprsL5PstiqQ9hwUsgC00="
+    "version": "5.0.2.177",
+    "hash": "sha256-6wU1dGgTQiqU3iNjLewf/zCspf3yzTL6abt1eOhFc6w="
   },
   {
     "pname": "Vortice.SPIRV",
@@ -96,7 +91,7 @@
   },
   {
     "pname": "ZstdSharp.Port",
-    "version": "0.8.7",
-    "hash": "sha256-WsuDTZOv3TgiE8NV/TXbKRMHBsZKgWB8iDdKKr9OvAo="
+    "version": "0.8.8",
+    "hash": "sha256-9nlxkt7r9FNfBgHCJz51DaDAIGLjCj5KPEARuawiQDo="
   }
 ]
diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index d7488cf324b7..60324ebc4a07 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -12,13 +12,13 @@ buildDotnetModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "source2viewer-cli";
-  version = "19.2";
+  version = "20.0";
 
   src = fetchFromGitHub {
     owner = "ValveResourceFormat";
     repo = "ValveResourceFormat";
     tag = finalAttrs.version;
-    hash = "sha256-4aUJlJWfNOqRXeLEHf8ZlXdcASGbmV2o1oFCcHpJG0w=";
+    hash = "sha256-GgDRWrZKqAaWL145r6sAqPA31B8KmqW9XlxG75vzESM=";
   };
 
   projectFile = "CLI/CLI.csproj";
