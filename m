From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: disable locale-dependent test
Date: Wed, 17 Dec 2025 14:23:11 +0000
Message-ID: <471680.patch.3d500b19e502@nixpkgs.nixlore.dev>
In-Reply-To: <471680@nixpkgs.nixlore.dev>
References: <471680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471680/commits/3d500b19e50272a455b7141b0ee27fe333f773d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c59f0bd5cc6fbbd0600c8b39fc8e01df946f2180)
---
 pkgs/by-name/pr/prek/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index f3989a6fb121..ed9394030a76 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -144,6 +144,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "lua::remote_hook"
     # error message differs
     "run_in_non_git_repo"
+    # depends on locale
+    "init_nonexistent_repo"
   ];
 
   meta = {
