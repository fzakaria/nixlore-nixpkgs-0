From: "Leandro Emmanuel Reina Kiperman" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.build: 1.5.1 -> 1.6.1
Date: Tue, 17 Nov 2026 12:19:30 +0000
Message-ID: <589491.patch.da48d58659d4@nixpkgs.nixlore.dev>
In-Reply-To: <589491@nixpkgs.nixlore.dev>
References: <589491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589491/commits/da48d58659d42dde5a4ccb86ea0be6e7dd68f8e6
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/build/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index a422cbfd6dd0..927cd80af263 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "build";
-  version = "1.5.1";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "build";
     tag = version;
-    hash = "sha256-vm47wuSEKfU4CjonokylTyGe62jGS/5m2dhLKhY5TPc=";
+    hash = "sha256-gzNjBVxt2x1qeNyPfJ+thp33/AYyyxAri+Pcd+UVow4=";
   };
 
   build-system = [ flit-core ];
