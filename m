From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: 0-unstable-2025-08-31 -> 0-unstable-2025-09-04
Date: Sun, 14 Sep 2025 02:16:46 +0000
Message-ID: <442791.patch.4aa38080ae33@nixpkgs.nixlore.dev>
In-Reply-To: <442791@nixpkgs.nixlore.dev>
References: <442791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442791/commits/4aa38080ae337584e9f0a5337a0fe49c45d81c71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index 7899c70f5a71..9c50309eb482 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fzf-git-sh";
-  version = "0-unstable-2025-08-31";
+  version = "0-unstable-2025-09-04";
 
   src = fetchFromGitHub {
     owner = "junegunn";
     repo = "fzf-git.sh";
-    rev = "2eef6bf288bf19a6402784a63336f06f87d9a584";
-    hash = "sha256-r3b05erlNGw3GQq/nMPqTHRroGEFmhufpiXqaIhQGTA=";
+    rev = "a6426e615fb9966b99999ae0668847c36e8f53c2";
+    hash = "sha256-oMtOCdexNh37Y9kvxzKsjuKM+Dw3r7zbNm9U8O9gpxg=";
   };
 
   dontBuild = true;
