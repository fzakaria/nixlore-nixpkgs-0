From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umple: 1.37.0 -> 1.37.1
Date: Mon, 17 Aug 2026 23:18:00 +0000
Message-ID: <553747.patch.39dc0f9c92f4@nixpkgs.nixlore.dev>
In-Reply-To: <553747@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747/commits/39dc0f9c92f48ff52607ab0184eea173897d8c4e
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/umple/umple/releases/tag/v1.37.1
---
 pkgs/by-name/um/umple/deps.json     |  4 ++--
 pkgs/by-name/um/umple/package.nix   |  4 ++--
 pkgs/by-name/um/umple/versions.json | 11 +++++------
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/um/umple/deps.json b/pkgs/by-name/um/umple/deps.json
index 74ff05bdcd87..5d7d7abff810 100644
--- a/pkgs/by-name/um/umple/deps.json
+++ b/pkgs/by-name/um/umple/deps.json
@@ -242,8 +242,8 @@
   "com/google/guava/guava/maven-metadata": {
    "xml": {
     "groupId": "com.google.guava",
-    "lastUpdated": "20260414193116",
-    "release": "33.6.0-jre"
+    "lastUpdated": "20260817142319",
+    "release": "33.7.0-jre"
    }
   },
   "com/google/inject#guice-parent/3.0": {
diff --git a/pkgs/by-name/um/umple/package.nix b/pkgs/by-name/um/umple/package.nix
index 37f557c82c01..cac644b96e5e 100644
--- a/pkgs/by-name/um/umple/package.nix
+++ b/pkgs/by-name/um/umple/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umple";
-  version = "1.37.0";
+  version = "1.37.1";
 
   src = fetchFromGitHub {
     owner = "umple";
     repo = "umple";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BPy1L3bzvKoywM0srv36SXVe8psaY/m0bljy30z5dr8=";
+    hash = "sha256-xrq3Qmoq0tWR+9vrp292H3WpcWCYjYeIu1LJPBLvhD4=";
   };
 
   patches = [
diff --git a/pkgs/by-name/um/umple/versions.json b/pkgs/by-name/um/umple/versions.json
index 9ca7502961c5..a551fcffbdf5 100644
--- a/pkgs/by-name/um/umple/versions.json
+++ b/pkgs/by-name/um/umple/versions.json
@@ -1,12 +1,11 @@
 {
   "umple": {
-    "version": "1.37.0",
-    "longVersion": "1.37.0.8543.1593c2b83",
-    "revision": "1593c2b83",
-    "commitCount": "8543"
+    "longVersion": "1.37.1.8673.860b8c752",
+    "revision": "860b8c752",
+    "commitCount": "8673"
   },
   "umpleJar": {
-    "url": "https://github.com/umple/umple/releases/download/v1.37.0/umple-1.37.0.8542.3a8c87689.jar",
-    "hash": "sha256-pBHHbURbe7B5A11tShvHGlSO4XMJPcdM7Iy+ph3PxAE="
+    "url": "https://github.com/umple/umple/releases/download/v1.37.1/umple-1.37.1.8672.ffc0b7ae3.jar",
+    "hash": "sha256-4EWhIxPPkwsS59ZSmpFkZXMRBa/3CTCyQuUWvYcVVC8="
   }
 }
