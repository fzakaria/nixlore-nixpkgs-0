From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsautocomplete: 0.80.1 -> 0.82.0
Date: Wed, 19 Nov 2025 06:02:39 +0000
Message-ID: <463098.patch.9e1250f43462@nixpkgs.nixlore.dev>
In-Reply-To: <463098@nixpkgs.nixlore.dev>
References: <463098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463098/commits/9e1250f43462ca2d7249b33428ddc220edccc616
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsautocomplete/deps.json   | 54 +++++++++++-----------
 pkgs/by-name/fs/fsautocomplete/package.nix |  4 +-
 2 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/deps.json b/pkgs/by-name/fs/fsautocomplete/deps.json
index af2f65f1f53d..a0c0e8e609de 100644
--- a/pkgs/by-name/fs/fsautocomplete/deps.json
+++ b/pkgs/by-name/fs/fsautocomplete/deps.json
@@ -86,13 +86,13 @@
   },
   {
     "pname": "FSharp.Analyzers.SDK",
-    "version": "0.33.1",
-    "hash": "sha256-bx4DTUakeLlwbAUxZZpNK8E0sGa7B6UvN1rX6nFOZf0="
+    "version": "0.34.1",
+    "hash": "sha256-irU+Cx4ke47nSzOSozj7qPWa8a0RlMBb0mfIXzoxPiY="
   },
   {
     "pname": "FSharp.Compiler.Service",
-    "version": "43.9.300",
-    "hash": "sha256-dBo6juX2cLAAEIlGwRdYrR13dMTtbvBPhyFpUj+Rogc="
+    "version": "43.10.100",
+    "hash": "sha256-80hXILU4oYRtTOl3CeFt1MiquS2B/vbEI7YWcL4+8cQ="
   },
   {
     "pname": "FSharp.Control.AsyncSeq",
@@ -106,8 +106,8 @@
   },
   {
     "pname": "FSharp.Core",
-    "version": "9.0.300",
-    "hash": "sha256-eBGcd/OwlGuW2009Fb/ym813OWI9tHJXCY6oi4iGOyA="
+    "version": "10.0.100",
+    "hash": "sha256-stXiDuNoO0xYs82vm6CNWbTsxUErbWc1iSirUyiUdXA="
   },
   {
     "pname": "FSharp.Data.Adaptive",
@@ -206,13 +206,13 @@
   },
   {
     "pname": "Ionide.Analyzers",
-    "version": "0.14.9",
-    "hash": "sha256-41vXbwlwWbM/iwbrqA+lhsxpMochokM9xsOsgKlKqXg="
+    "version": "0.14.10",
+    "hash": "sha256-aUo+WiX33PGJbyg+vbsMfjRYee3LQZNKEzie2OKrhcw="
   },
   {
     "pname": "Ionide.KeepAChangelog.Tasks",
-    "version": "0.1.8",
-    "hash": "sha256-yyg8Az7VG4rK/AsMC9cUZc67onl6wOGXoUqHm4Wi3xg="
+    "version": "0.3.1",
+    "hash": "sha256-rjN09jA31CfXOMBJZquBykKOCu4l/KWdxnSM1IDBTi0="
   },
   {
     "pname": "Ionide.LanguageServerProtocol",
@@ -221,18 +221,18 @@
   },
   {
     "pname": "Ionide.ProjInfo",
-    "version": "0.72.0",
-    "hash": "sha256-zu9ssScreEgwFQb0YOgVfAFxTEoGLjsLiMbWIdf2zkg="
+    "version": "0.74.1",
+    "hash": "sha256-haxYYj6EboU7NLrlXSw/wTyMLnnXcw45FDyWkYx71f4="
   },
   {
     "pname": "Ionide.ProjInfo.FCS",
-    "version": "0.72.0",
-    "hash": "sha256-udtCva1gKPo6rJpsCCVI+DCY2ilUwSFQ9P9XCysNcto="
+    "version": "0.74.1",
+    "hash": "sha256-dQD9wRI98kV8KfV0Tl0gM+dsYHHa5gm0Vvn2Yy8jz1Y="
   },
   {
     "pname": "Ionide.ProjInfo.ProjectSystem",
-    "version": "0.72.0",
-    "hash": "sha256-ilUr29oAONpGm76Dc1ocSfu33p0Gyr9VhiNfMoxyKfI="
+    "version": "0.74.1",
+    "hash": "sha256-rwxY8UCvH7qPurMafpTskWqVCoauZ5Pdmhq2pyI1nuE="
   },
   {
     "pname": "LinkDotNet.StringBuilder",
@@ -241,8 +241,8 @@
   },
   {
     "pname": "McMaster.NETCore.Plugins",
-    "version": "1.4.0",
-    "hash": "sha256-PtpD8S74UXyoA80YRDlrp8qR/I7Ws7+4m2EJZzH4WMw="
+    "version": "2.0.0",
+    "hash": "sha256-baHzhBAK/4gdRP6uE+82UvLRwdTkXSa13uTradlEvdM="
   },
   {
     "pname": "MessagePack",
@@ -394,11 +394,6 @@
     "version": "9.0.1",
     "hash": "sha256-2tWVTPHsw1NG2zO0zsxvi1GybryqeE1V00ZRE66YZB4="
   },
-  {
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "9.0.1",
-    "hash": "sha256-x+1GlrYNoN+UsooEUV2cr8TPPyx5Ni/vB6pJpspM8kw="
-  },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
     "version": "9.0.1",
@@ -556,14 +551,19 @@
   },
   {
     "pname": "Paket",
-    "version": "9.0.2",
-    "hash": "sha256-/NFd2DQE1rmAMNTzNRgGj7aBMunl3Wkf2ju3JnvRiOw="
+    "version": "10.0.0-alpha011",
+    "hash": "sha256-0IIN6RMReCb7azSmurOnGgCF0HtPT0lYnxFDZsqor/g="
   },
   {
     "pname": "Perfolizer",
     "version": "0.3.17",
     "hash": "sha256-EfT9EabewLMOAKrxEwpj7QRzqnHODU0tZ08o1w7aV6Q="
   },
+  {
+    "pname": "Ply",
+    "version": "0.3.1",
+    "hash": "sha256-RpLtDGUggvo7cSKOgzJ6WzU+KBueGPkRorvLMnRxFu0="
+  },
   {
     "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.3",
@@ -726,8 +726,8 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.0-beta4.22272.1",
-    "hash": "sha256-zSO+CYnMH8deBHDI9DHhCPj79Ce3GOzHCyH1/TiHxcc="
+    "version": "2.0.0",
+    "hash": "sha256-cUJTPCLcnA6959PGdwWw8zsjFxhYGI+SZeIxnMC/Cwc="
   },
   {
     "pname": "System.ComponentModel.Annotations",
diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index faefd3877c28..44d456ed460d 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "fsautocomplete";
-  version = "0.80.1";
+  version = "0.82.0";
 
   src = fetchFromGitHub {
     owner = "fsharp";
     repo = "FsAutoComplete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ad589R2SXOvnXcNAEhwjOpITv5ptnIR7BUamFgTLF+k=";
+    hash = "sha256-P/RPyYVyKK+s2AwQZzlSW8obQbhOoNSCd/ibahJ9BLg=";
   };
 
   nugetDeps = ./deps.json;
