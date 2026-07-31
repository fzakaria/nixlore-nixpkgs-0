From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] usearch: 2.25.3 -> 2.26.0
Date: Fri, 31 Jul 2026 10:02:30 +0000
Message-ID: <547702.patch.ae084d6928d3@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/ae084d6928d391da06b4e147b80377dcd81dac3e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unum-cloud/USearch/compare/v2.25.3...v2.26.0

Changelog: https://github.com/unum-cloud/USearch/releases/tag/v2.26.0
---
 pkgs/by-name/us/usearch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usearch/package.nix b/pkgs/by-name/us/usearch/package.nix
index 544e8e6a3876..343756fecada 100644
--- a/pkgs/by-name/us/usearch/package.nix
+++ b/pkgs/by-name/us/usearch/package.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "usearch";
-  version = "2.25.3";
+  version = "2.26.0";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # we need to use the pinned stringzilla because the now removed (or partially by levenshtein replaced) hamming_distance is being used.
     fetchSubmodules = true;
-    hash = "sha256-lk6cBUwu3+ud/43HSmDWVP2RhXtH8+KmWSuREPoKQ4s=";
+    hash = "sha256-FsU/e8Aq+ARWV94c8MNJPL/edkde1Lj0cA3dOVrrm/0=";
   };
 
   postPatch = ''
