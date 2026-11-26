From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsautocomplete: 0.86.1 -> 0.87.0
Date: Thu, 26 Nov 2026 08:51:44 +0000
Message-ID: <593499.patch.bd1cca76691a@nixpkgs.nixlore.dev>
In-Reply-To: <593499@nixpkgs.nixlore.dev>
References: <593499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593499/commits/bd1cca76691a04845348bdedc6ddc1f2691774f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsautocomplete/deps.json   | 49 ++++++++++------------
 pkgs/by-name/fs/fsautocomplete/package.nix |  4 +-
 2 files changed, 24 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/deps.json b/pkgs/by-name/fs/fsautocomplete/deps.json
index ef35234d3d06..e7367a3d806c 100644
--- a/pkgs/by-name/fs/fsautocomplete/deps.json
+++ b/pkgs/by-name/fs/fsautocomplete/deps.json
@@ -76,8 +76,8 @@
   },
   {
     "pname": "fsharp-analyzers",
-    "version": "0.41.0",
-    "hash": "sha256-hrgX96vZrS4+D8z3naVo0jFlipRhVyxI8R674gar0Ho="
+    "version": "0.42.0",
+    "hash": "sha256-zUaPByNhUMmLkqmlEv6030MnRZfi7vvAJCnmFH2aCvg="
   },
   {
     "pname": "FSharp.Analyzers.Build",
@@ -86,18 +86,13 @@
   },
   {
     "pname": "FSharp.Analyzers.SDK",
-    "version": "0.41.0",
-    "hash": "sha256-iI2kgjxmj4pEvDfZVcar+1iCEib9JvhV6pXg5CmUjfc="
+    "version": "0.43.0",
+    "hash": "sha256-qgwOwVm5F2WJ9vL2Tud/dS79OW5vMrcbNVcpbOLpHk8="
   },
   {
     "pname": "FSharp.Compiler.Service",
-    "version": "43.12.201",
-    "hash": "sha256-lYlDHWSRUqkyUwzdSJnFlB6dfrclDlPo7n8dJiGQvC4="
-  },
-  {
-    "pname": "FSharp.Compiler.Service",
-    "version": "43.12.402",
-    "hash": "sha256-3I7YoYYNqXahAs/cQLFSsGNVxLvGe53fAuoHdOsfAJ0="
+    "version": "43.13.404",
+    "hash": "sha256-usD5FIEtPdk7FliAc3VgRtGXLjIWhZkufvg0bKPowac="
   },
   {
     "pname": "FSharp.Control.AsyncSeq",
@@ -111,8 +106,8 @@
   },
   {
     "pname": "FSharp.Core",
-    "version": "10.1.402",
-    "hash": "sha256-2vDEOE7f5A9ofoVmKK1Sy1xV5aM4nYAZDcBEnHWLnfc="
+    "version": "10.1.404",
+    "hash": "sha256-xBSpqWuNRDX1GGhAC9g590q4XN5Bzw7LraGcNiWhUjY="
   },
   {
     "pname": "FSharp.Data.Adaptive",
@@ -211,8 +206,8 @@
   },
   {
     "pname": "Ionide.Analyzers",
-    "version": "0.20.0",
-    "hash": "sha256-kRgjNy0gjfCiR9/8kaujGeNmngofGIbp5VNb2l3BKdU="
+    "version": "0.22.0",
+    "hash": "sha256-VjPFR2BiF44h8SBI6jmS9ZaMbcNRvfSVQ+hvue/mBmQ="
   },
   {
     "pname": "Ionide.KeepAChangelog.Tasks",
@@ -226,18 +221,18 @@
   },
   {
     "pname": "Ionide.ProjInfo",
-    "version": "0.75.3",
-    "hash": "sha256-W45D6dzdSt86/gX1AaFoQb75DL34if6Zd9+S6sf2PRM="
+    "version": "0.76.0",
+    "hash": "sha256-Mvp3hILK0mvxhAx5b5JqC+jH8J+aLSMAk23Z/qViKNE="
   },
   {
     "pname": "Ionide.ProjInfo.FCS",
-    "version": "0.75.3",
-    "hash": "sha256-EKy4GmuioGO1tQIxlSNFBqaomCKo9zm5nJRFCWfczJE="
+    "version": "0.76.0",
+    "hash": "sha256-8kVryyCDoXH26swZeQFRP3zLlj+27KB6tcZql47gMmY="
   },
   {
     "pname": "Ionide.ProjInfo.ProjectSystem",
-    "version": "0.75.3",
-    "hash": "sha256-/n9NpYxvY168VPydCQVOP54bueXHfuLIozjs49LOdUI="
+    "version": "0.76.0",
+    "hash": "sha256-tG+cPvnxlbfNEzvAtXv7gwcrUezPa2MmQiBYzYHwm8I="
   },
   {
     "pname": "LinkDotNet.StringBuilder",
@@ -766,8 +761,8 @@
   },
   {
     "pname": "System.Collections.Immutable",
-    "version": "10.0.12",
-    "hash": "sha256-KXBM7kkTgUSrIA21lySbIWQBeuEYqJF8DvWMlBaGMwM="
+    "version": "10.0.14",
+    "hash": "sha256-rildr6lXKOygQRDtfUPtk5rkdpO9CaqFo2cbXqtJkgc="
   },
   {
     "pname": "System.CommandLine",
@@ -831,8 +826,8 @@
   },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "10.0.12",
-    "hash": "sha256-J0qVWmmocw1ZLp9/wlAR1tKKtr6vNJetHrRGoopdGdw="
+    "version": "10.0.14",
+    "hash": "sha256-aQ/VEzmdVb8sFkTvEStKJLUaVRBOTUD4k0sNRqJN98Q="
   },
   {
     "pname": "System.Diagnostics.EventLog",
@@ -946,8 +941,8 @@
   },
   {
     "pname": "System.Reflection.Metadata",
-    "version": "10.0.2",
-    "hash": "sha256-IJRpgEa6qzEMGe1+0DsHJVGHLTvaJAntF4EAt71hrug="
+    "version": "10.0.14",
+    "hash": "sha256-Vs0xp2h/v8cmZjCeh2zi2lemltAgONVO40lFotZRrFI="
   },
   {
     "pname": "System.Reflection.MetadataLoadContext",
diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index 627a5eb81162..5a1fc9f4223e 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "fsautocomplete";
-  version = "0.86.1";
+  version = "0.87.0";
 
   src = fetchFromGitHub {
     owner = "ionide";
     repo = "FsAutoComplete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1dSNnrrzqBcOmzHIkX0GNFDloRwWgZWdcPDRij37QT4=";
+    hash = "sha256-X6gynmUDqQqOc9rJMf7OMxjB5ASWHPxtXp45VjW19HU=";
   };
 
   nugetDeps = ./deps.json;
