From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] git-autofixup: move alias to aliases.nix
Date: Sun, 05 Jul 2026 19:16:07 +0000
Message-ID: <538754.patch.4220fac4cbb7@nixpkgs.nixlore.dev>
In-Reply-To: <538754@nixpkgs.nixlore.dev>
References: <538754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538754/commits/4220fac4cbb7de1188d5767bfeb01e0b2bfe35f9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e4514b9ad77b..3174ba4fcb0d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -928,6 +928,7 @@ mapAliases {
   gimp3 = gimp; # Added 2025-10-03
   gimp3-with-plugins = gimp-with-plugins; # Added 2025-10-03
   gimp3Plugins = gimpPlugins; # Added 2025-10-03
+  git-autofixup = perlPackages.GitAutofixup; # Added 2026-07-05
   gitAndTools = throw "gitAndTools has been removed, as the packages are now available at the top level"; # Converted to throw 2025-10-26
   gitfs = throw "'gitfs' has been removed, as it is broken and unmaintained upstream"; # Added 2026-05-22
   github-cli = gh; # Added 2026-07-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c89d10caf742..0eabedd0b782 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1073,8 +1073,6 @@ with pkgs;
 
   inherit (haskellPackages) git-brunch;
 
-  git-autofixup = perlPackages.GitAutofixup;
-
   ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
 
   git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
