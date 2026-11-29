From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnspinner-console: 3.3.0 -> 3.3.4
Date: Sun, 29 Nov 2026 16:03:56 +0000
Message-ID: <595100.patch.5db272852d9f@nixpkgs.nixlore.dev>
In-Reply-To: <595100@nixpkgs.nixlore.dev>
References: <595100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595100/commits/5db272852d9fca0a04273df8aa5cc9c0091d70fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarnspinner-console/deps.json   | 12 ++++++------
 pkgs/by-name/ya/yarnspinner-console/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ya/yarnspinner-console/deps.json b/pkgs/by-name/ya/yarnspinner-console/deps.json
index 28378f3c82c5..ab3a520cb5fe 100644
--- a/pkgs/by-name/ya/yarnspinner-console/deps.json
+++ b/pkgs/by-name/ya/yarnspinner-console/deps.json
@@ -841,17 +841,17 @@
   },
   {
     "pname": "YarnSpinner",
-    "version": "3.3.0",
-    "hash": "sha256-ii3q6XOyIWkghVoGWraly6fFHjM4wObYklvj2d6cyFk="
+    "version": "3.3.2",
+    "hash": "sha256-QkyLxTVnWumBmGcy5OH60DQuTUYezEBACxLxWARtXnQ="
   },
   {
     "pname": "YarnSpinner.Compiler",
-    "version": "3.3.0",
-    "hash": "sha256-UWmMaGRLlMjRiBXZ6hzx9EQbuL4eN1NYdD6hwPoGonA="
+    "version": "3.3.2",
+    "hash": "sha256-KmfTlkZ1m+vHHPfKVZpAZl9LYd/qpgscANFwQrYDdyM="
   },
   {
     "pname": "YarnSpinner.Shared",
-    "version": "3.3.0.5",
-    "hash": "sha256-m7hYVomzjCvbPoJ/9rDFjTkucxR1hac1eLKwe+AxLNc="
+    "version": "3.3.2",
+    "hash": "sha256-wxbIRaX4cKX30HwjF4B36df8jXsnq5cevpzfDEbU1l0="
   }
 ]
diff --git a/pkgs/by-name/ya/yarnspinner-console/package.nix b/pkgs/by-name/ya/yarnspinner-console/package.nix
index 9de4c76ef2d5..7f4b8907335d 100644
--- a/pkgs/by-name/ya/yarnspinner-console/package.nix
+++ b/pkgs/by-name/ya/yarnspinner-console/package.nix
@@ -7,13 +7,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "yarnspinner-console";
-  version = "3.3.0";
+  version = "3.3.4";
 
   src = fetchFromGitHub {
     owner = "YarnSpinnerTool";
     repo = "YarnSpinner-Console";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Y0NtlZlVI6SJ6NSdyBd/4nfe7pyGY7AAKraK2GAyoPs=";
+    hash = "sha256-L2v3mhnJaf6jbZnrYz9HGqJEBKt6RNGDnaNrFhG9Yus=";
   };
 
   __structuredAttrs = true;
