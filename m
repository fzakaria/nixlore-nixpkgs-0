From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] rPackages.seqinr: fix dependencies
Date: Fri, 10 Jul 2026 20:13:02 +0000
Message-ID: <540492.patch.e37f9feb7bb0@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/e37f9feb7bb0c7e76cd03942426bdc36da03d335
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4561f0be5af3..e449a7f0f85d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -936,7 +936,6 @@ let
       fftw.dev
       libsndfile.dev
     ];
-    seqinr = [ pkgs.zlib.dev ];
     seqminer = with pkgs; [
       zlib.dev
       bzip2
@@ -1540,6 +1539,7 @@ let
       bzip2.dev
       xz.dev
     ];
+    seqinr = [ pkgs.zlib ];
     sf = with pkgs; [
       proj
       sqlite
