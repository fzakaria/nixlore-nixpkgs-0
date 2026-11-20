From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-sync: 0-unstable-2025-06-26 -> 0-unstable-2025-09-10
Date: Fri, 20 Nov 2026 22:57:51 +0000
Message-ID: <591056.patch.c61351206d0a@nixpkgs.nixlore.dev>
In-Reply-To: <591056@nixpkgs.nixlore.dev>
References: <591056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591056/commits/c61351206d0a9e7872904ce47f3e9c585afe6262
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change is a bugfix:
https://github.com/simonthum/git-sync/commit/b991840c5533c010adda58015de44ba36d6bc1d0

(cherry picked from commit d784fe28b1af621a887fed62ff25d9f4ca6d1113)
---
 pkgs/by-name/gi/git-sync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 86f102372432..308dc003e0b8 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "git-sync";
-  version = "0-unstable-2025-06-26";
+  version = "0-unstable-2025-09-10";
 
   src = fetchFromGitHub {
     owner = "simonthum";
     repo = "git-sync";
-    rev = "15af8a43cb4d8354f0b7e7c8d27e09587a9a3994";
-    hash = "sha256-7sCncPxVMiDGi1PSoFhA9emSY2Jit35/FaBbinCdS/A=";
+    rev = "b991840c5533c010adda58015de44ba36d6bc1d0";
+    hash = "sha256-Iarc5n88FpGck0BuA2SnyQZcbsIBIruzs3gFlwqMY4g=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
