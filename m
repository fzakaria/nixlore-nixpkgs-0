From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-sort-cli: 3.0.3 -> 3.0.4
Date: Tue, 03 Nov 2026 22:54:45 +0000
Message-ID: <582870.patch.588ef3cca1a7@nixpkgs.nixlore.dev>
In-Reply-To: <582870@nixpkgs.nixlore.dev>
References: <582870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582870/commits/588ef3cca1a77bc86ad28809416223ed8e1805e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-sort-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/json-sort-cli/package.nix b/pkgs/by-name/js/json-sort-cli/package.nix
index 5eb5555f3cc4..299f89a9cdfd 100644
--- a/pkgs/by-name/js/json-sort-cli/package.nix
+++ b/pkgs/by-name/js/json-sort-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "json-sort-cli";
-  version = "3.0.3";
+  version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "tillig";
     repo = "json-sort-cli";
     tag = "v${version}";
-    hash = "sha256-KQHKTDZJpOmD4PTWdeGUtLAqgDfRzFGBXMIgrCIaLSk=";
+    hash = "sha256-jjI9uLAMFXD6s5AN5XYSps4p7Ke187aRwxNrGmz8eBk=";
   };
 
-  npmDepsHash = "sha256-BuJShV3HIIQZfcC47r/EbnMyCB7EaClFFxbGvQ3/nZo=";
+  npmDepsHash = "sha256-NS9o7XXybjUzPsjTAXw/+G4ffa1gY1ywt0pR4MDxNdQ=";
   dontNpmBuild = true;
 
   doCheck = true;
