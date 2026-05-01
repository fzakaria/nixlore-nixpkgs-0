From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backrefs: 6.2 -> 7.0
Date: Fri, 01 May 2026 23:10:47 +0000
Message-ID: <515655.patch.6f8c5032ebf2@nixpkgs.nixlore.dev>
In-Reply-To: <515655@nixpkgs.nixlore.dev>
References: <515655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515655/commits/6f8c5032ebf2612ad1a93bfc9ab5eea2defc544c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/backrefs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backrefs/default.nix b/pkgs/development/python-modules/backrefs/default.nix
index b2325309e232..fb9b8bab75dc 100644
--- a/pkgs/development/python-modules/backrefs/default.nix
+++ b/pkgs/development/python-modules/backrefs/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "backrefs";
-  version = "6.2";
+  version = "7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facelessuser";
     repo = "backrefs";
     tag = version;
-    hash = "sha256-y0scI6FBvjuvWLx1V3AHiGhtLB2Mk7jCx4hEjOv+ETA=";
+    hash = "sha256-PCFjtCG+rDRtopeIEdW8r7vje5MnC6PigOyHzsEqgTI=";
   };
 
   build-system = [
