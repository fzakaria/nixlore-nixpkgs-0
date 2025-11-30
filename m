From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slsk-batchdl: 2.5.0 -> 2.6.0
Date: Sun, 30 Nov 2025 14:49:35 +0000
Message-ID: <466582.patch.02df0d016153@nixpkgs.nixlore.dev>
In-Reply-To: <466582@nixpkgs.nixlore.dev>
References: <466582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466582/commits/02df0d01615383bce2727637f784d845f9a6372e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slsk-batchdl/deps.json   | 22 +++++++++++-----------
 pkgs/by-name/sl/slsk-batchdl/package.nix |  4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sl/slsk-batchdl/deps.json b/pkgs/by-name/sl/slsk-batchdl/deps.json
index d0b600b9ee34..2880bd6e22cb 100644
--- a/pkgs/by-name/sl/slsk-batchdl/deps.json
+++ b/pkgs/by-name/sl/slsk-batchdl/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.2.0",
-    "hash": "sha256-l8+Var9o773VL6Ybih3boaFf9sYjS7eqtLGd8DCIPsk="
+    "version": "1.3.0",
+    "hash": "sha256-xq+G2f9FCqS6PjIgfDdZjVRoaxVMiSyOXC7KtMzMpPU="
   },
   {
     "pname": "EmbedIO",
@@ -10,9 +10,9 @@
     "hash": "sha256-e6GfVHXxYeUw3ntCrHokNoAS6mXArO7+vdMeUFnsSo8="
   },
   {
-    "pname": "Goblinfactory.ProgressBar",
-    "version": "1.0.0",
-    "hash": "sha256-tV3Fw792zfYhB2dN97VKXBwS5eypqKExgAJy+bcDo8I="
+    "pname": "Goblinfactory.Konsole",
+    "version": "7.0.0.7-alpha",
+    "hash": "sha256-aYLrKllcIRUnyT21irV499b/myd2cbeMPtkoXVt/BTQ="
   },
   {
     "pname": "Google.Apis",
@@ -56,13 +56,13 @@
   },
   {
     "pname": "SmallestCSVParser",
-    "version": "1.1.1",
-    "hash": "sha256-64E87w+4FcQtYsFIOMGGmYmjXVGBwsBqgLVb7p0wc04="
+    "version": "1.2.0",
+    "hash": "sha256-LP6KPKruAKNW022CsMp0yFPmqo8QYzFu6BLWNoV5EdA="
   },
   {
     "pname": "Soulseek",
-    "version": "7.1.2",
-    "hash": "sha256-yel9mxRf1idEQssM7n4SIVQPMQDMDmyvfL5owllqgf0="
+    "version": "8.5.0",
+    "hash": "sha256-iiGwCgBsvkqyaOFqQLT55Smog15hekV+ZslpBGlO7Mc="
   },
   {
     "pname": "SpotifyAPI.Web",
@@ -126,7 +126,7 @@
   },
   {
     "pname": "YoutubeExplode",
-    "version": "6.5.4",
-    "hash": "sha256-5sexIiBj5XP9rP5DA0NQ+vHJ9lpjwp00EvVux901WLc="
+    "version": "6.5.6",
+    "hash": "sha256-DoVqgSU7KC7poikpAvhWYmLwPiZD95AADD3pePSA0ZI="
   }
 ]
diff --git a/pkgs/by-name/sl/slsk-batchdl/package.nix b/pkgs/by-name/sl/slsk-batchdl/package.nix
index f890d10e59ac..28e0f8f016e4 100644
--- a/pkgs/by-name/sl/slsk-batchdl/package.nix
+++ b/pkgs/by-name/sl/slsk-batchdl/package.nix
@@ -7,13 +7,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "slsk-batchdl";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "fiso64";
     repo = "slsk-batchdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZgNjNdk03jIc/REJMmuc5rZLbibLoy94DJxh7jAJY7g=";
+    hash = "sha256-H10pApWZ6zUkL1FuSrpbEzGGpDVAiBJB2aZtV9jDTz4=";
   };
 
   postPatch = ''
