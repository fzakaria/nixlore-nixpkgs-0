From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] rPackages.httpuv: fix dependencies
Date: Thu, 09 Jul 2026 14:50:14 +0000
Message-ID: <540016.patch.31546a4b9516@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/31546a4b951617672c40e9942fb21c9a3e18ddfe
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0860406d7ec0..78dcacb43427 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -813,7 +813,6 @@ let
       boost
     ];
     rzmq = [ pkgs.pkg-config ];
-    httpuv = [ pkgs.zlib.dev ];
     clustermq = [ pkgs.pkg-config ];
     SAVE = with pkgs; [
       zlib
@@ -1117,6 +1116,7 @@ let
     bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
     bayesWatch = [ pkgs.boost.dev ];
     rzmq = [ pkgs.zeromq ];
+    httpuv = [ pkgs.zlib ];
     clustermq = [ pkgs.zeromq ];
     coga = [ pkgs.gsl.dev ];
     mBvs = [ pkgs.gsl.dev ];
