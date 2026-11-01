From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver: 0.6.7 -> 0.6.8.1
Date: Sun, 01 Nov 2026 11:11:43 +0000
Message-ID: <581710.patch.0bb7233e3ab6@nixpkgs.nixlore.dev>
In-Reply-To: <581710@nixpkgs.nixlore.dev>
References: <581710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581710/commits/0bb7233e3ab6bb727d8431b35a62a0dd23e9a8b7
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/deps.json   | 56 ++++++++++----------
 pkgs/by-name/op/opentabletdriver/package.nix |  6 +--
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/op/opentabletdriver/deps.json b/pkgs/by-name/op/opentabletdriver/deps.json
index 020f45bd4305..8715e99189b2 100644
--- a/pkgs/by-name/op/opentabletdriver/deps.json
+++ b/pkgs/by-name/op/opentabletdriver/deps.json
@@ -71,13 +71,13 @@
   },
   {
     "pname": "MessagePack",
-    "version": "2.5.192",
-    "hash": "sha256-M9QUEAIeSoSgO3whVkOou0F8kbKCNJ7HHAvTZgytkPU="
+    "version": "2.5.307",
+    "hash": "sha256-W/MlivSOR1+UDfWlP9xzXUCg5FUw/1RrGyyOoXzSCQk="
   },
   {
     "pname": "MessagePack.Annotations",
-    "version": "2.5.192",
-    "hash": "sha256-DLtncnaQ9Sp5YmWm89+2w3InhdU1ZQxnJgbonAq/1aM="
+    "version": "2.5.307",
+    "hash": "sha256-OVN3SBUtP/RAyzl5wNolZea6cwSRWtGnrk3KZ48xKNw="
   },
   {
     "pname": "Microsoft.CodeCoverage",
@@ -119,15 +119,30 @@
     "version": "17.13.61",
     "hash": "sha256-OhXEAuF9PZAkZuHqHwdVODLjA/rIMqmD7nXJfVAQWA8="
   },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "18.7.23",
+    "hash": "sha256-xkDoDPbBiZQIemCJ6pYuP7tt6hpS6DujYVuxDR0TE3Y="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.13.22",
+    "hash": "sha256-ArINoBy7Q8bTCVPM9/y8MH0pe8TkhaYrH9PjrZijnY0="
+  },
   {
     "pname": "Microsoft.VisualStudio.Validation",
     "version": "17.8.8",
     "hash": "sha256-sB8GLRiJHX3Py7qeBUnUANiDWhyPtISon6HQs+8wKms="
   },
+  {
+    "pname": "Nerdbank.MessagePack",
+    "version": "1.3.88",
+    "hash": "sha256-G/13Bv0bzkkIV7XYcv5/oZFH8C8bbaB6TAR89Z+tLao="
+  },
   {
     "pname": "Nerdbank.Streams",
-    "version": "2.12.87",
-    "hash": "sha256-BglFZT1nSyJO8mB235sP5yyu51iaGXwRHSOV8aeeY2A="
+    "version": "2.13.16",
+    "hash": "sha256-VdiB31IDleh/hDFtxAtL2N0WAHo8PgyyyX3Q6/un93A="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -164,6 +179,11 @@
     "version": "3.24.24.34",
     "hash": "sha256-/KdH3SA/11bkwPe/AXRph4v4a2cjbUjDvo4+OhkJEOQ="
   },
+  {
+    "pname": "PolyType",
+    "version": "1.4.1",
+    "hash": "sha256-BmsjcBp1QeYSfj48Nz0T4FigslsHyj76SWXNgxeL9GQ="
+  },
   {
     "pname": "SharpZipLib",
     "version": "1.4.2",
@@ -171,13 +191,8 @@
   },
   {
     "pname": "StreamJsonRpc",
-    "version": "2.22.23",
-    "hash": "sha256-SRk+00fzJk/jA2dbQbYE/udmcZgqVkscgZT8yi+D2NY="
-  },
-  {
-    "pname": "System.Collections.Immutable",
-    "version": "8.0.0",
-    "hash": "sha256-F7OVjKNwpqbUh8lTidbqJWYi476nsq9n+6k0+QVRo3w="
+    "version": "2.26.150",
+    "hash": "sha256-7bAAgUoFWpXs6Qym5WZlqmRWJhihM31vDxAutcxQWb8="
   },
   {
     "pname": "System.CommandLine",
@@ -199,16 +214,6 @@
     "version": "6.0.0",
     "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
   },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "8.0.0",
-    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
-  },
-  {
-    "pname": "System.Reflection.Metadata",
-    "version": "8.0.0",
-    "hash": "sha256-dQGC30JauIDWNWXMrSNOJncVa1umR1sijazYwUDdSIE="
-  },
   {
     "pname": "Validation",
     "version": "2.5.51",
@@ -224,11 +229,6 @@
     "version": "2.9.3",
     "hash": "sha256-BPrpSbjlIB7PoH+ocCusqMDrMZgRQZSzeTeJzHK/I9c="
   },
-  {
-    "pname": "xunit.abstractions",
-    "version": "2.0.2",
-    "hash": "sha256-w5APCW7suBdoDOmQqm/8Gq6+Sk88JcTR09zjmj9s17E="
-  },
   {
     "pname": "xunit.abstractions",
     "version": "2.0.3",
diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index 1bc4e1f7b0b2..d1d35e849336 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -23,16 +23,16 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "OpenTabletDriver";
-  version = "0.6.7";
+  version = "0.6.8.1";
 
   src = fetchFromGitHub {
     owner = "OpenTabletDriver";
     repo = "OpenTabletDriver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jL3d1DjY9n85BrO6ajZVvJMHmPYfxng4YE25s/9hfGA=";
+    hash = "sha256-tdBW/oL0nB3Ttbyc/ghet3uBW/rpH2HLFKqIgnS1ugc=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   projectFile = [
     "OpenTabletDriver.Console"
