From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpf-check: 3.11.1 -> 3.12.0
Date: Fri, 27 Nov 2026 08:26:25 +0000
Message-ID: <594013.patch.bb1a441faa29@nixpkgs.nixlore.dev>
In-Reply-To: <594013@nixpkgs.nixlore.dev>
References: <594013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594013/commits/bb1a441faa29648e04f701d4be7b1da79d2607de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpf-check/deps.json   | 80 ++++++++++-----------------
 pkgs/by-name/mp/mpf-check/package.nix |  4 +-
 2 files changed, 32 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/mp/mpf-check/deps.json b/pkgs/by-name/mp/mpf-check/deps.json
index 072d8c25d236..65d43aaabd29 100644
--- a/pkgs/by-name/mp/mpf-check/deps.json
+++ b/pkgs/by-name/mp/mpf-check/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "BinaryObjectScanner",
-    "version": "3.9.0",
-    "hash": "sha256-GQuyx5l5yZlWFRiFs7fJ8zNlLe7/5sTLc2urjXrysGQ="
+    "version": "3.10.0",
+    "hash": "sha256-VvB9kgWeacA4SaVlQ1jbDkGXxKNEv+vB1B44cbFCBjU="
   },
   {
     "pname": "Blake3",
@@ -16,13 +16,13 @@
   },
   {
     "pname": "GrindCore",
-    "version": "0.9.0",
-    "hash": "sha256-JQPUz0wyL+V+1ne0B6BIKciXVTkTSaN1dj/9HvJZTpQ="
+    "version": "0.10.0",
+    "hash": "sha256-W3Fc6zYNkNZTegKE4MrwVB8elFRjznE0YYnhSVUzkJ8="
   },
   {
     "pname": "GrindCore.SharpCompress",
-    "version": "0.50.5",
-    "hash": "sha256-0+z4bGfkt8tT02bDeWVGYzKULfWp5cr2NYGC8PBkRCY="
+    "version": "0.50.8",
+    "hash": "sha256-oUxCpiOp3HP3opWOzcvZhuG9aBzsUal1yzA4XjaZAtU="
   },
   {
     "pname": "LibIRD",
@@ -31,13 +31,8 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.11.0",
-    "hash": "sha256-LtwMOSvgnnrJqb5Eitfe2NzDTfyL/aA1+6ME3QuHsWg="
-  },
-  {
-    "pname": "Microsoft.CodeCoverage",
-    "version": "18.9.0",
-    "hash": "sha256-fubaxGJ8F22BnbJGfx9B7DVZcKPqHopri6eD6gcvwz0="
+    "version": "18.12.0",
+    "hash": "sha256-hxJgGyot2CRVmTcJfuLGyRWRK3Yx5GhzeTs01nxJC0E="
   },
   {
     "pname": "Microsoft.Management.Infrastructure",
@@ -56,13 +51,8 @@
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.11.0",
-    "hash": "sha256-/1MSqQk5mBfbireHE56TXAFtZcCnUguJzCbXdcWfTac="
-  },
-  {
-    "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.9.0",
-    "hash": "sha256-PBkxJ1SimRYLr8sZIQTFdxmEnwVYmzrl/tLiHbz09bA="
+    "version": "18.12.0",
+    "hash": "sha256-+/p7jwNpB8kPe+YqYR0RCh7sI9gcG+n+sVXpQBj2Rc0="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -81,23 +71,13 @@
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.11.0",
-    "hash": "sha256-0GvcoaIgSzFC852Y45MaAeC8X1fm9TYZefnCo5gV9Xg="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.9.0",
-    "hash": "sha256-/RJOUlUCKDgC0qZ9ALc3nTm7nGa6hFktzxm3OQDscIo="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.11.0",
-    "hash": "sha256-9FCOMysBeMWKtTlNdbt24pIQhd+9GUJi/WTAdp9KjMM="
+    "version": "18.12.0",
+    "hash": "sha256-g59ntYgZlrIjzepT2cFoaUomPOPZw1SnxP8Lb6ovK0A="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.9.0",
-    "hash": "sha256-RSJCqMGYoaT0XlSij6PEyjqAuSSbvN8sAv2bgYwC0e4="
+    "version": "18.12.0",
+    "hash": "sha256-aeHpahHkSJx5ccno2u6jGdo07qNLfqaB3+OEFTP9bpg="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -121,8 +101,8 @@
   },
   {
     "pname": "SabreTools.CommandLine",
-    "version": "1.5.0",
-    "hash": "sha256-eoukeosbMVvBUXiPSlMuH9Cg6LxHJuR2BexCTtM/awA="
+    "version": "1.6.0",
+    "hash": "sha256-04VstSCnhKI5c8HRC2Iz2jYYCaqXMFnBcrAJuOUuO3Y="
   },
   {
     "pname": "SabreTools.Hashing",
@@ -131,28 +111,28 @@
   },
   {
     "pname": "SabreTools.Hashing",
-    "version": "2.1.0",
-    "hash": "sha256-XVg8UEMw/mCv/nPZJ0fyV7KnoLj+bX404g8ZQWuD36M="
+    "version": "2.2.0",
+    "hash": "sha256-EpGPG8wWWH+cKoJ6iLgJ2yA8ztnt2uIQzymBv9yQv/4="
   },
   {
     "pname": "SabreTools.IO",
-    "version": "2.3.0",
-    "hash": "sha256-WXh174RRUn80n2jkecr5a+cAa8eS1FualgZEy1tH7r4="
+    "version": "2.4.0",
+    "hash": "sha256-xG40ubgXLhFrqFDeDfaUU3aIrkwJncHL/rC/pdODp+c="
   },
   {
     "pname": "SabreTools.RedumpLib",
-    "version": "3.4.0",
-    "hash": "sha256-rK7t8UzCLCYceoXHtGyDlr0eiV64KpNfhO8urximR28="
+    "version": "3.6.2",
+    "hash": "sha256-9BPcDSNPwtY2eT1COZff7B7J3FEXW65Tcs4simGbIwA="
   },
   {
     "pname": "SabreTools.Serialization",
-    "version": "3.2.0",
-    "hash": "sha256-y0u8O/o8Dvfaf/EtMt2WamfF+0SjOIPux8sKtMy8mZc="
+    "version": "3.3.0",
+    "hash": "sha256-Y0kVti0n9xzdekSMGAwATkgSIN4dYX2ZiJMXl6gXdqA="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.11",
-    "hash": "sha256-/jfgyL1M+xs27yRJeg/RJimNSHuzuiqhV241pvfooac="
+    "version": "11.0.0",
+    "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
   },
   {
     "pname": "System.Net.Http",
@@ -161,8 +141,8 @@
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "10.0.13",
-    "hash": "sha256-7oBfJL4SDHiuEwUh9xko9rfo+UQIXFGsEBDoLqYFsmA="
+    "version": "11.0.0",
+    "hash": "sha256-QWZ6W6uo0b1K5JaKHO4CleT4ZFeq+zDV7cGVi+IK5nM="
   },
   {
     "pname": "xunit",
@@ -176,8 +156,8 @@
   },
   {
     "pname": "xunit.analyzers",
-    "version": "2.2.0",
-    "hash": "sha256-ZtPDtkLh8c6qcCwOHYkB2Rgmi/F3aQvCcKNNaAsj0iU="
+    "version": "2.3.0",
+    "hash": "sha256-mmHvwQ5LLpkwbKNLYXM699sNXq91DrbXkCBkU5p7+fc="
   },
   {
     "pname": "xunit.assert",
diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
index 78df47eee15b..932a8ac84397 100644
--- a/pkgs/by-name/mp/mpf-check/package.nix
+++ b/pkgs/by-name/mp/mpf-check/package.nix
@@ -10,7 +10,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "mpf-check";
-  version = "3.11.1";
+  version = "3.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,7 +19,7 @@ buildDotnetModule (finalAttrs: {
     owner = "SabreTools";
     repo = "MPF";
     tag = finalAttrs.version;
-    hash = "sha256-i+Kq72skWBqCQwtibaBhztuRsJSU1bIwSaTmM8u4ARU=";
+    hash = "sha256-/CJxW1c/avoYXy9ICljjiz2LQyyo4rgDrNoqDupbrXQ=";
   };
 
   postPatch = ''
