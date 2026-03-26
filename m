From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: 0.37.0 -> 0.38.0
Date: Thu, 26 Mar 2026 22:47:07 +0000
Message-ID: <503875.patch.ece7bc6ff49e@nixpkgs.nixlore.dev>
In-Reply-To: <503875@nixpkgs.nixlore.dev>
References: <503875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503875/commits/ece7bc6ff49eff255aa497fad9109e7d8c02df4f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/nix-preflight.patch | 2 +-
 pkgs/by-name/jj/jj-fzf/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
index c8f693dd3467..22eeba7ae0e8 100644
--- a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
+++ b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
@@ -7,7 +7,7 @@ index a2fcd1e..43b9c36 100755
      __preflightish_die "Failed to find usable 'awk' executable in \$PATH"
  
 -# == Jujutsu ==
--__preflightish_require "0.37" jj --version --ignore-working-copy
+-__preflightish_require "0.38.0" jj --version --ignore-working-copy
 -
 -# == fzf ==
 -__preflightish_require "0.67.0" fzf --version
diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 193eeda2ec53..9fb188fe2362 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jj-fzf";
-  version = "0.37.0";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "tim-janik";
     repo = "jj-fzf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p2QgCDhd4k+v7Poo6OVt7Sd9RI2a5vysZ6Cs5Wn4psY=";
+    hash = "sha256-sWW8A+Y25jcYPEHEgqWjwaGm/eWqNCnDLgqK9WXq6HM=";
   };
 
   strictDeps = true;
