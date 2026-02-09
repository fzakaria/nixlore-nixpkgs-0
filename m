From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: 0.34.0 -> 0.37.0
Date: Mon, 09 Feb 2026 05:55:50 +0000
Message-ID: <488602.patch.3bc250ae84b0@nixpkgs.nixlore.dev>
In-Reply-To: <488602@nixpkgs.nixlore.dev>
References: <488602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488602/commits/3bc250ae84b0b67bc1ff31b6097a076d77a8d370
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/jj/jj-fzf/nix-preflight.patch | 6 +++---
 pkgs/by-name/jj/jj-fzf/package.nix         | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
index 417bb348a6c5..c34411f41513 100644
--- a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
+++ b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
@@ -1,5 +1,5 @@
 diff --git a/preflight.sh b/preflight.sh
-index f1ed02fe60..43b9c365c5 100755
+index 1234567..abcdefg 100755
 --- a/preflight.sh
 +++ b/preflight.sh
 @@ -78,19 +78,6 @@
@@ -7,10 +7,10 @@ index f1ed02fe60..43b9c365c5 100755
      __preflightish_die "Failed to find usable 'awk' executable in \$PATH"
 
 -# == Jujutsu ==
--__preflightish_require "0.34" jj --version --ignore-working-copy
+-__preflightish_require "0.37" jj --version --ignore-working-copy
 -
 -# == fzf ==
--__preflightish_require "0.65.2" fzf --version
+-__preflightish_require "0.67.0" fzf --version
 -
 -# == python3 ==
 -__preflightish_require "3.9" python3 --version
diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 4a7bf443fbd9..193eeda2ec53 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jj-fzf";
-  version = "0.34.0";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "tim-janik";
     repo = "jj-fzf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aJyKVMg/yI2CmAx5TxN0w670Rq26ESdLzESgh8Jr4nE=";
+    hash = "sha256-p2QgCDhd4k+v7Poo6OVt7Sd9RI2a5vysZ6Cs5Wn4psY=";
   };
 
   strictDeps = true;
