From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: fix broken string escapes in doc comments
Date: Tue, 03 Feb 2026 17:05:38 +0000
Message-ID: <486608.patch.47124583fc49@nixpkgs.nixlore.dev>
In-Reply-To: <486608@nixpkgs.nixlore.dev>
References: <486608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486608/commits/47124583fc49d6a3618ebc891863508ed97a418a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/default.nix | 2 +-
 lib/sources.nix         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index 8cbc886fb4f6..60b5913a6e86 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -862,7 +862,7 @@ in
     # but removing a subdirectory using file set functions
     difference
       (fromSource (lib.sources.sourceByRegex ./. [
-        "^README\.md$"
+        "^README\\.md$"
         # This regex includes everything in ./doc
         "^doc(/.*)?$"
       ])
diff --git a/lib/sources.nix b/lib/sources.nix
index c99f2c265086..88943a9fec94 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -200,7 +200,7 @@ let
     ## `sourceByRegex` usage example
 
     ```nix
-    src = sourceByRegex ./my-subproject [".*\.py$" "^database.sql$"]
+    src = sourceByRegex ./my-subproject [".*\\.py$" "^database\\.sql$"]
     ```
 
     :::
