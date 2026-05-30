From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antora: 3.1.14 -> 3.1.15
Date: Sat, 30 May 2026 06:14:51 +0000
Message-ID: <525850.patch.5dcc3bbf9b47@nixpkgs.nixlore.dev>
In-Reply-To: <525850@nixpkgs.nixlore.dev>
References: <525850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525850/commits/5dcc3bbf9b47c82698dac0a8661e6634a8a4e3d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index 176befb9f513..a62917a491be 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "antora";
-  version = "3.1.14";
+  version = "3.1.15";
 
   src = fetchFromGitLab {
     owner = "antora";
     repo = "antora";
     tag = "v${version}";
-    hash = "sha256-9x80aBm2ZBj389kX2wioe7BtaNjR7p9aEZg7o49v0vY=";
+    hash = "sha256-Ok9KuDiyKEY8ggo1TnlME91zj4zvv4CWR1hldDheVgs=";
   };
 
-  npmDepsHash = "sha256-s/f6/PxvSIlhFsCbsD25MPrk67vKXrnDqbfbW72Tr4I=";
+  npmDepsHash = "sha256-AuYEi2T+yLtJyJIJIzTol+cs+9Terqe3bQalVnq2XR4=";
 
   # This is to stop tests from being ran, as some of them fail due to trying to query remote repositories
   # Also disable the postbuild lint step which tries to download @biomejs/biome at build time
