From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacman: 7.1.0 -> 7.1.0-unstable-2026-01-25
Date: Sun, 05 Jul 2026 05:24:11 +0000
Message-ID: <538585.patch.e1a7e664b5eb@nixpkgs.nixlore.dev>
In-Reply-To: <538585@nixpkgs.nixlore.dev>
References: <538585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538585/commits/e1a7e664b5eb07196dc3f363acb6aae9278104da
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pacman/package.nix b/pkgs/by-name/pa/pacman/package.nix
index b761137cbf60..a2bfb15a05d8 100644
--- a/pkgs/by-name/pa/pacman/package.nix
+++ b/pkgs/by-name/pa/pacman/package.nix
@@ -44,14 +44,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pacman";
-  version = "7.1.0";
+  version = "7.1.0-unstable-2026-01-25";
 
   src = fetchFromGitLab {
     domain = "gitlab.archlinux.org";
     owner = "pacman";
     repo = "pacman";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-bGg2ZrIsEYJYZCLsIh4FZROhpyLSBO0Lar1mSoz66wI=";
+    rev = "cb7452f63414291b52061166ab2ebf1083897917";
+    hash = "sha256-ocynGQ1oIeaQgLlCTCrxq/ihxziDMqrIPKAJThvV7SE=";
   };
 
   strictDeps = true;
