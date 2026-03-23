From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pupdate: 4.8.1 -> 4.14.0
Date: Mon, 23 Mar 2026 08:21:00 +0000
Message-ID: <502476.patch.16708c5252a3@nixpkgs.nixlore.dev>
In-Reply-To: <502476@nixpkgs.nixlore.dev>
References: <502476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502476/commits/16708c5252a30c51718a48ceaf8e20d459335656
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pupdate/deps.json   | 52 +++++++++++++++++++++++++----
 pkgs/by-name/pu/pupdate/package.nix |  4 +--
 2 files changed, 48 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pu/pupdate/deps.json b/pkgs/by-name/pu/pupdate/deps.json
index 2fc7ef863962..da93cbf4f88c 100644
--- a/pkgs/by-name/pu/pupdate/deps.json
+++ b/pkgs/by-name/pu/pupdate/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Aspose.Zip",
-    "version": "24.11.0",
-    "hash": "sha256-wPxD7K7bc0K1BqJweWgEaXJOX4F/hgRjrFSXLs+UnMs="
+    "version": "26.3.0",
+    "hash": "sha256-u9+EkZPyfGHsKmDVNvxZBnUsKTfQucxxhhEfXJkZWbE="
   },
   {
     "pname": "CommandLineParser",
@@ -11,14 +11,54 @@
   },
   {
     "pname": "ConsoleMenu-simple",
-    "version": "2.6.1",
-    "hash": "sha256-1bMCCWLnJ7rCtaLyz+AF8YOZK9qktqy0HZhqyPQ5ce0="
+    "version": "2.7.0",
+    "hash": "sha256-uH84lCwCs3EXVDORsjX6cC6aqAGZyPDQ/DoBfHJAtVQ="
   },
   {
     "pname": "Crc32.NET",
     "version": "1.2.0",
     "hash": "sha256-sMQNIppJXHU2mULn5b//uRbbPMyguH9QlG6HKVIYUmE="
   },
+  {
+    "pname": "Extism.runtime.all",
+    "version": "1.13.0",
+    "hash": "sha256-Q2qTvfzd3+OB1IxeSQbzOGWbMq/HOUR7oRl317zR7cU="
+  },
+  {
+    "pname": "Extism.runtime.linux-arm64",
+    "version": "1.13.0",
+    "hash": "sha256-UUMt3yUZSle4ZzP8GjwBGfRIFpvx3Fn6acdcgVQ+71E="
+  },
+  {
+    "pname": "Extism.runtime.linux-musl-arm64",
+    "version": "1.13.0",
+    "hash": "sha256-1rWHy/n2UqcBU7AEYzduzDYnuFqFRpw00Egbdc18Qt8="
+  },
+  {
+    "pname": "Extism.runtime.linux-x64",
+    "version": "1.13.0",
+    "hash": "sha256-hLnuVAgoD5iGg3sBtsvRVvdvh6eFTscL6/VnFiUZy1g="
+  },
+  {
+    "pname": "Extism.runtime.osx-arm64",
+    "version": "1.13.0",
+    "hash": "sha256-cRDTJR79JL6UqjmiTsgz3m87rbU9rrFi0eJz3QXFuq4="
+  },
+  {
+    "pname": "Extism.runtime.osx-x64",
+    "version": "1.13.0",
+    "hash": "sha256-zow1ThY1dvjPzM1NDdXdH4q+fAdG5K9V+sVs5a6p+k0="
+  },
+  {
+    "pname": "Extism.runtime.win-x64",
+    "version": "1.13.0",
+    "hash": "sha256-MaEmHW0eeh1rFuKlKheD5mLcGjiFMzpBOax9bauW3M8="
+  },
+  {
+    "pname": "Extism.Sdk",
+    "version": "1.10.0",
+    "hash": "sha256-M3hLppQdfE8lDE0LFZMR6RT0xw4RJ0kFPHgHGQM/+qE="
+  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
@@ -36,8 +76,8 @@
   },
   {
     "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
   {
     "pname": "System.Buffers",
diff --git a/pkgs/by-name/pu/pupdate/package.nix b/pkgs/by-name/pu/pupdate/package.nix
index 64a87b833926..2a0d3ee7722a 100644
--- a/pkgs/by-name/pu/pupdate/package.nix
+++ b/pkgs/by-name/pu/pupdate/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule rec {
   pname = "pupdate";
-  version = "4.8.1";
+  version = "4.14.0";
 
   src = fetchFromGitHub {
     owner = "mattpannella";
     repo = "pupdate";
     rev = "${version}";
-    hash = "sha256-XZom0PDK5Vno0lCDFYE0lyH+ZDlfRNYqwUDo+zrI4ow=";
+    hash = "sha256-0xjrw0ivSjQ7iQmDF9ZkDhYnbE34qW2uMD4DXvCfBZE=";
   };
 
   buildInputs = [
