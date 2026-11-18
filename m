From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnspinner-console: 3.2.2 -> 3.3.0
Date: Wed, 18 Nov 2026 06:23:18 +0000
Message-ID: <589770.patch.5722479b535e@nixpkgs.nixlore.dev>
In-Reply-To: <589770@nixpkgs.nixlore.dev>
References: <589770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589770/commits/5722479b535e8b223812d8eb09bcce629dc46067
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarnspinner-console/deps.json   | 13 +++++++++----
 pkgs/by-name/ya/yarnspinner-console/package.nix |  4 ++--
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yarnspinner-console/deps.json b/pkgs/by-name/ya/yarnspinner-console/deps.json
index c586ec1889fe..28378f3c82c5 100644
--- a/pkgs/by-name/ya/yarnspinner-console/deps.json
+++ b/pkgs/by-name/ya/yarnspinner-console/deps.json
@@ -841,12 +841,17 @@
   },
   {
     "pname": "YarnSpinner",
-    "version": "3.2.1",
-    "hash": "sha256-4fH3XpJKRTeJk6fcfnbCxbgLdZcxDCHcUh6tsee9H+o="
+    "version": "3.3.0",
+    "hash": "sha256-ii3q6XOyIWkghVoGWraly6fFHjM4wObYklvj2d6cyFk="
   },
   {
     "pname": "YarnSpinner.Compiler",
-    "version": "3.2.1",
-    "hash": "sha256-+Uq2QcIkNbu9RA8zcSor+EZRxs7XT5SlGsEq+9wGazs="
+    "version": "3.3.0",
+    "hash": "sha256-UWmMaGRLlMjRiBXZ6hzx9EQbuL4eN1NYdD6hwPoGonA="
+  },
+  {
+    "pname": "YarnSpinner.Shared",
+    "version": "3.3.0.5",
+    "hash": "sha256-m7hYVomzjCvbPoJ/9rDFjTkucxR1hac1eLKwe+AxLNc="
   }
 ]
diff --git a/pkgs/by-name/ya/yarnspinner-console/package.nix b/pkgs/by-name/ya/yarnspinner-console/package.nix
index fe6bb4811724..9de4c76ef2d5 100644
--- a/pkgs/by-name/ya/yarnspinner-console/package.nix
+++ b/pkgs/by-name/ya/yarnspinner-console/package.nix
@@ -7,13 +7,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "yarnspinner-console";
-  version = "3.2.2";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "YarnSpinnerTool";
     repo = "YarnSpinner-Console";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2MEJAdg08wmseiXnA66oSyuZn8s6l6sE/3qxm7Zd50s=";
+    hash = "sha256-Y0NtlZlVI6SJ6NSdyBd/4nfe7pyGY7AAKraK2GAyoPs=";
   };
 
   __structuredAttrs = true;
