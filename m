From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: 0-unstable-2025-12-30 -> 0-unstable-2026-01-31
Date: Mon, 02 Feb 2026 10:51:52 +0000
Message-ID: <486234.patch.928839c5e0b5@nixpkgs.nixlore.dev>
In-Reply-To: <486234@nixpkgs.nixlore.dev>
References: <486234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486234/commits/928839c5e0b510fc9211fa646a2b284b0aeb864e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index 23980da941b1..e6fe1d9dc1ea 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fzf-git-sh";
-  version = "0-unstable-2025-12-30";
+  version = "0-unstable-2026-01-31";
 
   src = fetchFromGitHub {
     owner = "junegunn";
     repo = "fzf-git.sh";
-    rev = "8dd169c08393b4d50c2ddd270da19705a30cbbac";
-    hash = "sha256-EYo2HlZfFbLKRDuQz5nz8/Di2ur2uG0haapECKfamoU=";
+    rev = "34cd6c9d315d9b59b94721bd602c5769e919d686";
+    hash = "sha256-9xa7th5qC1ZtZ8VYTEgYNqoCk6dIII4OvsCcrG8vuyc=";
   };
 
   dontBuild = true;
