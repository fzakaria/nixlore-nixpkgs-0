From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-prefetch-git: use normal git
Date: Tue, 24 Feb 2026 17:00:31 +0000
Message-ID: <493713.patch.90d0658590e4@nixpkgs.nixlore.dev>
In-Reply-To: <493713@nixpkgs.nixlore.dev>
References: <493713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493713/commits/90d0658590e44d57e6b8b9b057d091e290f1cf15
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/nix-prefetch-scripts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 498f7d3b7970..75b8f76e956f 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -12,7 +12,7 @@
   findutils,
   fossil,
   gawk,
-  gitMinimal,
+  git,
   git-lfs,
   gnugrep,
   gnused,
@@ -77,7 +77,7 @@ rec {
   nix-prefetch-git = mkPrefetchScript "git" ../../../build-support/fetchgit/nix-prefetch-git [
     findutils
     gawk
-    gitMinimal
+    git
     git-lfs
     gnused
   ];
