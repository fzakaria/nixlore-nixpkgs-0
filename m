From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] mirtk: unstable-2022-07-22 -> 2.0.0-unstable-2025-02-27
Date: Sun, 14 Sep 2025 19:06:06 +0000
Message-ID: <442977.patch.25f70072e236@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977/commits/25f70072e2365faabaacc4e4d80157057e4c2e33
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BioMedIA/MIRTK/compare/973ce2fe3f9508dec68892dbf97cca39067aa3d6...ef71a176c120447b3f95291901af7af8b4f00544
---
 pkgs/by-name/mi/mirtk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mirtk/package.nix b/pkgs/by-name/mi/mirtk/package.nix
index e1fbd437fef0..140c350144ad 100644
--- a/pkgs/by-name/mi/mirtk/package.nix
+++ b/pkgs/by-name/mi/mirtk/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation {
   pname = "mirtk";
-  version = "unstable-2022-07-22";
+  version = "2.0.0-unstable-2025-02-27";
 
   src = fetchFromGitHub {
     owner = "BioMedIA";
     repo = "MIRTK";
-    rev = "973ce2fe3f9508dec68892dbf97cca39067aa3d6";
-    hash = "sha256-vKgkDrbyGOcbaYlxys1duC8ZNG0Y2nqh3TtSQ06Ox0Q=";
+    rev = "ef71a176c120447b3f95291901af7af8b4f00544";
+    hash = "sha256-77Om/+qApt9AiSYbaPc2QNh+RKcYajobD7VDhvPtf/I=";
     fetchSubmodules = true;
   };
 
