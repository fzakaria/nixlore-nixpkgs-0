From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambuddy: 0.2.4.8 -> 1.2.5.1
Date: Sat, 25 Jul 2026 20:54:05 +0000
Message-ID: <545752.patch.347aa08f1354@nixpkgs.nixlore.dev>
In-Reply-To: <545752@nixpkgs.nixlore.dev>
References: <545752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545752/commits/347aa08f13542502a209191f0986afdca9a1a1db
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/maziggy/bambuddy/releases#release-v1.2.5
https://github.com/maziggy/bambuddy/compare/v0.2.4.8...v1.2.5
---
 pkgs/by-name/ba/bambuddy/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
index f18e9781c66f..7d5af1704d6b 100644
--- a/pkgs/by-name/ba/bambuddy/package.nix
+++ b/pkgs/by-name/ba/bambuddy/package.nix
@@ -8,13 +8,13 @@
   ffmpeg,
 }:
 let
-  version = "0.2.4.8";
+  version = "1.2.5.1";
 
   src = fetchFromGitHub {
     owner = "maziggy";
     repo = "bambuddy";
     tag = "v${version}";
-    hash = "sha256-6qeIidvi62NUok7I9UQ8DblT0/Wscju4FMnVuPXzMdM=";
+    hash = "sha256-cYDl1QbIMECqE0zkKL92Vnoh1M6PIpVdsb3tGJHYPJ8=";
   };
 
   frontend = buildNpmPackage {
@@ -22,7 +22,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}/frontend";
-    npmDepsHash = "sha256-/22FkXus5f3wYivyadZWU6ZKPYFLF8xA8mkVGxvdXm0=";
+    npmDepsHash = "sha256-v8ejfkuMxnybhdc9CD4Y/UmGCxUDGtVr9KAEQ5a6ca4=";
 
     preBuild = "chmod -R u+w ../static";
 
@@ -45,6 +45,7 @@ let
       asyncpg
       asyncssh
       bcrypt
+      certifi
       cryptography
       curl-cffi
       defusedxml
