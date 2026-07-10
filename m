From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] rPackages.{SimInf,SymTS}: add comment
Date: Fri, 10 Jul 2026 20:13:52 +0000
Message-ID: <540492.patch.15ea5a0bada4@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/15ea5a0bada45bf08f41d57d35f7d60e7f845dc4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a89512810662..18fe4efc15a5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -494,9 +494,9 @@ let
       cargo
       rustc
     ];
-    SimInf = [ pkgs.gsl ];
+    SimInf = [ pkgs.gsl ]; # for gsl-config
     SuperGauss = [ pkgs.pkg-config ];
-    SymTS = [ pkgs.gsl ];
+    SymTS = [ pkgs.gsl ]; # for gsl-config
     TAQMNGR = [ pkgs.zlib.dev ];
     TDA = [ pkgs.gmp ];
     V8 = [ pkgs.pkg-config ];
