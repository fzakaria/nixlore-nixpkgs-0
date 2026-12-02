From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: 0.31.2 -> 0.40.0
Date: Wed, 02 Dec 2026 03:56:10 +0000
Message-ID: <596407.patch.b8db73181c1c@nixpkgs.nixlore.dev>
In-Reply-To: <596407@nixpkgs.nixlore.dev>
References: <596407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596407/commits/b8db73181c1c04db66d25668d733baafc437b384
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index b56b9d5d2c2b..bceff9b2602d 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -25,13 +25,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "lemminx";
-  version = "0.31.2";
+  version = "0.40.0";
 
   src = fetchFromGitHub {
     owner = "eclipse-lemminx";
     repo = "lemminx";
     tag = version;
-    hash = "sha256-nV+IXeGEnJ7q2GEH9LKiy8ABePHSIt8GFPj/sZzv71E=";
+    hash = "sha256-FtB9mc8Dbjv/nCl4zjPj0Pfs0L559m6WCPdsn9Q3qV0=";
     # Lemminx reads this git information at runtime from a git.properties
     # file on the classpath
     leaveDotGit = true;
@@ -47,7 +47,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk_headless;
-  mvnHash = "sha256-iym/VVGoNV2+H39cdLNsRG6EElxfGGzytFAfrV+cFOY=";
+  mvnHash = "sha256-Pl1LwiijS3fNnW9gEJO+NGYR747pgUIYy7/qV4/2iIg=";
 
   # Disable gitcommitid plugin which needs a .git folder which we don't have.
   # Disable failing tests which either need internet access or are flaky.
