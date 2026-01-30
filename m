From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.nvpl_sparse: remove non-existent static output
Date: Fri, 30 Jan 2026 14:00:27 +0000
Message-ID: <485339.patch.516f6e8d7995@nixpkgs.nixlore.dev>
In-Reply-To: <485339@nixpkgs.nixlore.dev>
References: <485339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485339/commits/516f6e8d7995e813a962d8ac0698f7d8b303e439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit b04ad574cad638a3da6d9db788eb39779dad26d9)
---
 pkgs/development/cuda-modules/packages/nvpl_sparse.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nvpl_sparse.nix b/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
index a3c7e605f628..007b14447dc4 100644
--- a/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
+++ b/pkgs/development/cuda-modules/packages/nvpl_sparse.nix
@@ -8,7 +8,6 @@ buildRedist {
     "dev"
     "include"
     "lib"
-    "static"
   ];
 
   meta = {
