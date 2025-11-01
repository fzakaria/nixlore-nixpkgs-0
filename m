From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pacman: use tag instead of rev
Date: Sat, 01 Nov 2025 15:50:20 +0000
Message-ID: <457569.patch.b40b7cf8ea8a@nixpkgs.nixlore.dev>
In-Reply-To: <457569@nixpkgs.nixlore.dev>
References: <457569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457569/commits/b40b7cf8ea8afc72fc343ae1206bb7fcd8a73cb9
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pacman/package.nix b/pkgs/by-name/pa/pacman/package.nix
index 8347638e28f0..b761137cbf60 100644
--- a/pkgs/by-name/pa/pacman/package.nix
+++ b/pkgs/by-name/pa/pacman/package.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.archlinux.org";
     owner = "pacman";
     repo = "pacman";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ejOBxN2HjV4dZwFA7zvPz3JUJa0xiJ/jZ+evEQYG1Mc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bGg2ZrIsEYJYZCLsIh4FZROhpyLSBO0Lar1mSoz66wI=";
   };
 
   strictDeps = true;
