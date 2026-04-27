From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/52] dvc: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:21 +0000
Message-ID: <514227.patch.e995568ea35d@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/e995568ea35dc529653db448881e78a256bbe0eb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 987668075f0f..fd7095fc0228 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1710,7 +1710,7 @@ with pkgs;
 
   dune_3 = callPackage ../by-name/du/dune/package.nix { };
 
-  dvc = with python3.pkgs; toPythonApplication dvc;
+  dvc = with python3Packages; toPythonApplication dvc;
 
   dvc-with-remotes = dvc.override {
     enableGoogle = true;
