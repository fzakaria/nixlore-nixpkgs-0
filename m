From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfstests: 2026.09.22 -> 2026.11.10
Date: Wed, 02 Dec 2026 08:35:46 +0000
Message-ID: <596490.patch.6fda57bd6ec3@nixpkgs.nixlore.dev>
In-Reply-To: <596490@nixpkgs.nixlore.dev>
References: <596490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596490/commits/6fda57bd6ec30065247f52ee48d179462f08abf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfstests/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index fcf0625f7fa3..9189632032ac 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -39,19 +39,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfstests";
-  version = "2026.09.22";
+  version = "2026.11.10";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/snapshot/xfstests-dev-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-2gh5P7Fcw3LeqvUgOXpfq+vD/agbfWEN0I3QsSIZsJ8=";
+    hash = "sha256-gp2GUoLOqjOp4xwwiuAO7HJxuTrTGgLQZSEluinbNzE=";
   };
 
   patches = [
-    # fix build w/ glibc-2.44
-    (fetchpatch {
-      url = "https://lore.kernel.org/fstests/20260813150846.280498-1-zlang@kernel.org/raw";
-      hash = "sha256-NOPMo0cdKKoPMwG53BdTe+G+vDXb+2ICGYFRs4g+edQ=";
-    })
   ];
 
   nativeBuildInputs = [
