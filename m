From: "Chris Hofstaedtler" <chris.hofstaedtler@deduktiva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmdb: 0.9.36 -> 0.9.37
Date: Thu, 05 Nov 2026 22:22:31 +0000
Message-ID: <583802.patch.55e8cd00e434@nixpkgs.nixlore.dev>
In-Reply-To: <583802@nixpkgs.nixlore.dev>
References: <583802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583802/commits/55e8cd00e434d699f384cff0175debcc10a3763d
X-GitHub-Login: zeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://git.openldap.org/openldap/openldap/-/compare/LMDB_0.9.36...0.9.37

Changelog: https://git.openldap.org/openldap/openldap/-/blob/LMDB_0.9.37/libraries/liblmdb/CHANGES
---
 pkgs/by-name/lm/lmdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lmdb/package.nix b/pkgs/by-name/lm/lmdb/package.nix
index 2766704027d8..776fa88fc0ac 100644
--- a/pkgs/by-name/lm/lmdb/package.nix
+++ b/pkgs/by-name/lm/lmdb/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation rec {
   pname = "lmdb";
-  version = "0.9.36";
+  version = "0.9.37";
 
   src = fetchFromGitLab {
     domain = "git.openldap.org";
     owner = "openldap";
     repo = "openldap";
     rev = "LMDB_${version}";
-    hash = "sha256-iOwjUqR2ChCEUDsIFEetVktCD7Mx3R5JgHE+qIhBd5I=";
+    hash = "sha256-YKkRYrWOfmuvzmdh+nRbOU860GlILHnSG2YQYUPU+PY=";
   };
 
   postUnpack = "sourceRoot=\${sourceRoot}/libraries/liblmdb";
