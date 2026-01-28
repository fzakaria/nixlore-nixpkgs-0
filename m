From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: 0.34.0 -> 0.37.0
Date: Wed, 28 Jan 2026 19:01:46 +0000
Message-ID: <484815.patch.ae1db7caf2bd@nixpkgs.nixlore.dev>
In-Reply-To: <484815@nixpkgs.nixlore.dev>
References: <484815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484815/commits/ae1db7caf2bdd307519e3079549c8157bab0aa44
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/nix-preflight.patch | 16 ++++++++--------
 pkgs/by-name/jj/jj-fzf/package.nix         |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
index 417bb348a6c5..c8f693dd3467 100644
--- a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
+++ b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
@@ -1,16 +1,16 @@
-diff --git a/preflight.sh b/preflight.sh
-index f1ed02fe60..43b9c365c5 100755
---- a/preflight.sh
-+++ b/preflight.sh
-@@ -78,19 +78,6 @@
+diff --git i/preflight.sh w/preflight.sh
+index a2fcd1e..43b9c36 100755
+--- i/preflight.sh
++++ w/preflight.sh
+@@ -78,19 +78,6 @@ command -v "awk" > /dev/null 2>&1 &&
    test $(awk 'BEGIN{print(123)}') == 123 ||
      __preflightish_die "Failed to find usable 'awk' executable in \$PATH"
-
+ 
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
