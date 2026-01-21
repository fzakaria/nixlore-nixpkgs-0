From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-12-17 -> 3.52.1-unstable-2026-01-22
Date: Wed, 21 Jan 2026 18:35:09 +0000
Message-ID: <482379.patch.8d7ed1028eff@nixpkgs.nixlore.dev>
In-Reply-To: <482379@nixpkgs.nixlore.dev>
References: <482379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482379/commits/8d7ed1028eff2538491f3fdac543d5fbf06ac0d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index 96d19870e9dd..4843d96c2973 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,15 +8,15 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-12-17";
+  version = "3.52.1-unstable-2026-01-22";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "dffc6833ad51fb7e561c7c2bd26057edd18d9f7a";
+    rev = "fa61cc9cadf9a2023ab21ed3887648067ff8514f";
     fetchSubmodules = true;
-    hash = "sha256-wdcA+pw7kUA7kSWIv6Wi+vmFFWGuC5LLds1oeEeGpOE=";
+    hash = "sha256-zrEobpK4BiN5VgLVfLRliyJUFi0POqI7APLsuehk1Ic=";
   };
 
   propagatedBuildInputs = with python3Packages; [
