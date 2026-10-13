From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirimod: 0-unstable-2026-09-19 -> 0-unstable-2026-10-01
Date: Tue, 13 Oct 2026 16:58:58 +0000
Message-ID: <573687.patch.995b60afb4d1@nixpkgs.nixlore.dev>
In-Reply-To: <573687@nixpkgs.nixlore.dev>
References: <573687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573687/commits/995b60afb4d18bdab5fa65da3149d32a7542ce28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirimod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
index 333c8660bf8a..e1894249b0e0 100644
--- a/pkgs/by-name/ni/nirimod/package.nix
+++ b/pkgs/by-name/ni/nirimod/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "nirimod";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-10-01";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,8 +21,8 @@ python3Packages.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "srinivasr";
     repo = "nirimod";
-    rev = "e8517343f801e109817f43d34734bb50a91e9639";
-    hash = "sha256-BLjCRusVbxF/ZEnn2SkHSREjQnYWW9SP5kt1ZJLl4LU=";
+    rev = "f29cf679b8ac3a07f96828880fb983f6432549f1";
+    hash = "sha256-uNkgFu5ntt873eA5u2pSfH6BQPhqDl0gcZupaFKG8SM=";
   };
 
   build-system = [ python3Packages.hatchling ];
