From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corectrl: 1.5.2 -> 1.5.3
Date: Thu, 03 Dec 2026 18:47:04 +0000
Message-ID: <597166.patch.4e60861168e9@nixpkgs.nixlore.dev>
In-Reply-To: <597166@nixpkgs.nixlore.dev>
References: <597166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597166/commits/4e60861168e9b87977753d34c4f7087f7fe13977
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62b1385d2d22efb42148d683f8ee3da73f1f8c07)
---
 pkgs/by-name/co/corectrl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
index 47f1de296664..912cddfcc5ca 100644
--- a/pkgs/by-name/co/corectrl/package.nix
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corectrl";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchFromGitLab {
     owner = "corectrl";
     repo = "corectrl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qZIHFSWxxmXCr5tyhEVaAfn25WyMVki2E0VgzOE8O3w=";
+    hash = "sha256-+ccZBH6WfBh6OUyuq4gLB+EiDkdVd/wFbCtCnH3EWOI=";
   };
 
   nativeBuildInputs = [
