From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] rPackages.{affyio,affyPLM}: fix dependencies
Date: Fri, 10 Jul 2026 20:13:59 +0000
Message-ID: <540492.patch.aba974b5b30a@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/aba974b5b30ae23381c1d8936e05f02bc5a06ce2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a53951b2235d..0a10574e8ed9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -509,8 +509,6 @@ let
       jags
     ];
     adimpro = [ pkgs.imagemagick ];
-    affyPLM = [ pkgs.zlib.dev ];
-    affyio = [ pkgs.zlib.dev ];
     alcyon = with pkgs; [
       cmake
       which
@@ -1212,6 +1210,8 @@ let
       which
       xdpyinfo
     ];
+    affyPLM = [ pkgs.zlib ];
+    affyio = [ pkgs.zlib ];
     apsimx = [ pkgs.which ];
     archive = [ pkgs.libarchive ];
     arrangements = with pkgs; [ gmp.dev ];
