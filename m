From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.scip: fix build
Date: Sun, 19 Jul 2026 22:13:50 +0000
Message-ID: <543635.patch.04902709e227@nixpkgs.nixlore.dev>
In-Reply-To: <543635@nixpkgs.nixlore.dev>
References: <543635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543635/commits/04902709e227f91fd52135f149ff17f884f5abc0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 098ab6a0ac9a..722ae284b366 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -828,6 +828,10 @@ let
       rustc
     ];
     sbrl = [ pkgs.gsl ]; # for gsl-config
+    scip = with pkgs; [
+      cmake
+      which
+    ];
     scorematchingad = [ pkgs.cmake ];
     sf = with pkgs; [
       pkg-config
