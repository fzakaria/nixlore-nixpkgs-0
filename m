From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-repo: 2.66 -> 2.66.1
Date: Wed, 19 Aug 2026 08:46:45 +0000
Message-ID: <554228.patch.7352f0db11a4@nixpkgs.nixlore.dev>
In-Reply-To: <554228@nixpkgs.nixlore.dev>
References: <554228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554228/commits/7352f0db11a4a1683da94b95edbd97b08437f83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-repo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-repo/package.nix b/pkgs/by-name/gi/git-repo/package.nix
index 1bbd6ca97641..7ccd0d982b36 100644
--- a/pkgs/by-name/gi/git-repo/package.nix
+++ b/pkgs/by-name/gi/git-repo/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-repo";
-  version = "2.66";
+  version = "2.66.1";
 
   src = fetchFromGitiles {
     url = "https://android.googlesource.com/tools/repo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LNUbVSucZDVLlt2OHitxkxNKPdFUurWrZCf5FTCV4Ss=";
+    hash = "sha256-x4Tsl5tCVmmTAcmuZw5AUyaBq++8j31xkoJMs82L9Ew=";
   };
 
   # Fix 'NameError: name 'ssl' is not defined'
