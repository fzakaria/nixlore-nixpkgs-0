From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: 3.0.2.5780 -> 3.1.0.5799
Date: Thu, 03 Dec 2026 17:37:45 +0000
Message-ID: <597132.patch.21b506d18a94@nixpkgs.nixlore.dev>
In-Reply-To: <597132@nixpkgs.nixlore.dev>
References: <597132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597132/commits/21b506d18a94681ab1da6fa91d77f9b43e0d35e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Prowlarr/Prowlarr/releases/tag/v3.1.0.5799
(cherry picked from commit c3c5f916f55497157ab28cbbe12957ce0a8844de)
---
 pkgs/by-name/pr/prowlarr/deps.json   | 20 ++++++++++----------
 pkgs/by-name/pr/prowlarr/package.nix |  4 ++--
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/prowlarr/deps.json b/pkgs/by-name/pr/prowlarr/deps.json
index fe4492944805..d091cf84d401 100644
--- a/pkgs/by-name/pr/prowlarr/deps.json
+++ b/pkgs/by-name/pr/prowlarr/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.10.1",
-    "hash": "sha256-4JjCO6e2YgWSN8pSz3rfY8iMUeoSwbNbkkgLS+VAWF8="
+    "version": "1.10.5",
+    "hash": "sha256-lMBipLq1tnfiKTfTOJwWG/JOHei2EiTKPhit+Ni4whs="
   },
   {
     "pname": "AngleSharp",
@@ -11,8 +11,8 @@
   },
   {
     "pname": "AngleSharp.Xml",
-    "version": "1.3.0",
-    "hash": "sha256-qZhU89DwZNloU354IFQXWm6OWSbm+GdIwZMMy5HQ4Ck="
+    "version": "1.3.1",
+    "hash": "sha256-SQjI/DtyY7+6RMWbiNrrrw88HDI84OlYuEpWpKyb9LM="
   },
   {
     "pname": "BouncyCastle.Cryptography",
@@ -26,13 +26,13 @@
   },
   {
     "pname": "coverlet.collector",
-    "version": "10.1.0",
-    "hash": "sha256-5Gb/tG/PFbiN4YPyFLrMzszGJCBcbsYECEj5DsyWL8s="
+    "version": "10.1.1",
+    "hash": "sha256-F0O0zDHnAzm6egECpM/PG2MPuVIaVdpgOTUZVyRh1cI="
   },
   {
     "pname": "Dapper",
-    "version": "2.1.89",
-    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
+    "version": "2.1.100",
+    "hash": "sha256-YiMjR9LhmmAWLHIxuiiIzOWUuFdLbPtRITNuGjj0MtM="
   },
   {
     "pname": "Diacritical.Net",
@@ -476,8 +476,8 @@
   },
   {
     "pname": "Npgsql",
-    "version": "10.0.3",
-    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+    "version": "10.0.4",
+    "hash": "sha256-PvITSjbXqZo7LYlE2Hb5wZxowCrHrFzl9IJ5DS8yULU="
   },
   {
     "pname": "NUnit",
diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index 858bc916347a..e75470db6ac6 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -20,7 +20,7 @@
   applyPatches,
 }:
 let
-  version = "3.0.2.5780";
+  version = "3.1.0.5799";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -28,7 +28,7 @@ let
       owner = "Prowlarr";
       repo = "Prowlarr";
       tag = "v${version}";
-      hash = "sha256-XcWsTEf5WlJjgAy0BQIVWzr2VMU0p9Tpzb6nby2XMJo=";
+      hash = "sha256-9QXMbLf9gF+01oZnBWqc3GKxIETNUsnfJtisYjQfEV0=";
     };
     postPatch = ''
       mv src/NuGet.config NuGet.Config
