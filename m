From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coverage-reporter: 0.6.17 -> 0.6.22
Date: Wed, 09 Sep 2026 11:08:54 +0000
Message-ID: <561564.patch.2f719a471f86@nixpkgs.nixlore.dev>
In-Reply-To: <561564@nixpkgs.nixlore.dev>
References: <561564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561564/commits/2f719a471f86fc3c443b50e674e65aecac37f434
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coverage-reporter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
index 4c268b11167e..61d430b98a05 100644
--- a/pkgs/by-name/co/coverage-reporter/package.nix
+++ b/pkgs/by-name/co/coverage-reporter/package.nix
@@ -1,19 +1,19 @@
 {
   lib,
-  crystal_1_17,
+  crystal_1_19,
   fetchFromGitHub,
   versionCheckHook,
   ...
 }:
-crystal_1_17.buildCrystalPackage rec {
+crystal_1_19.buildCrystalPackage rec {
   pname = "coverage-reporter";
-  version = "0.6.17";
+  version = "0.6.22";
 
   src = fetchFromGitHub {
     owner = "coverallsapp";
     repo = "coverage-reporter";
     tag = "v${version}";
-    hash = "sha256-wbxPjNAUubbL9TJnyqR7aYkMmADkIuD2PF00xI2wa84=";
+    hash = "sha256-9h7nshdO7qc5XdAMoELwKkFtIwTa5IMi0AvC6lL5fyk=";
   };
 
   shardsFile = ./shards.nix;
