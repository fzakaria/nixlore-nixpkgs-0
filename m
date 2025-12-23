From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ed-odyssey-materials-helper: 3.1.9 -> 3.1.10
Date: Tue, 23 Dec 2025 02:25:53 +0000
Message-ID: <473477.patch.dbcd05daf8d3@nixpkgs.nixlore.dev>
In-Reply-To: <473477@nixpkgs.nixlore.dev>
References: <473477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473477/commits/dbcd05daf8d3e0669a01cae3998a46e632dfb335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c4ea2fe528c02655c303ff50382d92109851b88)
---
 pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json   | 7 -------
 pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
index 7de4c8adc1bf..041675c47a17 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/deps.json
@@ -1125,13 +1125,6 @@
    "module": "sha256-bMYa+9HB0MB2VrO9lcBhH6XfMGMxx5XROs1YZ7VDpH8=",
    "pom": "sha256-CCCnYjzmYx8Zfde+rTBQIYOfNJsnboNevcIS3BS9LEg="
   },
-  "jixxed/ed/awesome/ed-awesome-api/maven-metadata": {
-   "xml": {
-    "groupId": "nl.jixxed.ed.awesome",
-    "lastUpdated": "20250822121510",
-    "release": "1.5"
-   }
-  },
   "jixxed/ed/confidential#ed-confidential-api/1.3": {
    "jar": "sha256-iPBjgHIFGjuquG+zga0ZdTxMMIEqAquzGt41IDriGKw=",
    "module": "sha256-THaam0o2oBL75yHgsXW7+pPz3lbjf9ktcRL+N+WFs98=",
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index 8bdec38c494e..5ad1957f3b8b 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ed-odyssey-materials-helper";
-  version = "3.1.9";
+  version = "3.1.10";
 
   src = fetchFromGitHub {
     owner = "jixxed";
     repo = "ed-odyssey-materials-helper";
     tag = version;
-    hash = "sha256-P9Mb++2400081OdjMI6y3C2zRW+8IpIjBjLPoNnDbUY=";
+    hash = "sha256-/spb1BH5zPyxPKNI419/gYON2EfPtjPzT8ba1nEsjl4=";
   };
 
   nativeBuildInputs = [
