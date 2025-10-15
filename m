From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] Update pkgs/by-name/sg/sgde/default.nix
Date: Wed, 15 Oct 2025 13:18:49 +0000
Message-ID: <452256.patch.63757cbf9e72@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/63757cbf9e724e4057ffd7ced1b8b39f4c9c5821
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pui Yong Qing <puiyongqing@gmail.com>
---
 pkgs/by-name/sg/sgde/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/sg/sgde/default.nix b/pkgs/by-name/sg/sgde/default.nix
index da8807f4598c..e69de29bb2d1 100644
--- a/pkgs/by-name/sg/sgde/default.nix
+++ b/pkgs/by-name/sg/sgde/default.nix
@@ -1,7 +0,0 @@
-let
-  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixpkgs-unstable";
-  pkgs = import nixpkgs { config = {}; overlays = []; };
-in
-{
-  sglauncher = pkgs.callPackage ./sglauncher/package.nix { };
-}
