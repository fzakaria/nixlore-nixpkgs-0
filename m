From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/42] rPackages.Rpoppler: fix dependencies
Date: Thu, 09 Jul 2026 14:49:44 +0000
Message-ID: <540016.patch.fc46c944209b@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/fc46c944209b5217ab0bb0336feab6c2f2526d5d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 33ab929b7b79..1d8c815c62b1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -811,7 +811,7 @@ let
     ];
     RODBC = [ pkgs.libiodbc ];
     rpanel = [ pkgs.tclPackages.bwidget ];
-    Rpoppler = [ pkgs.poppler ];
+    Rpoppler = [ pkgs.pkg-config ];
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
     rsamplr = with pkgs; [
@@ -1208,7 +1208,7 @@ let
       protobuf
       abseil-cpp
     ];
-    Rpoppler = [ pkgs.pkg-config ];
+    Rpoppler = [ pkgs.poppler ];
     RPostgres = with pkgs; [ libpq ];
     XML = [ pkgs.pkg-config ];
     apsimx = [ pkgs.which ];
