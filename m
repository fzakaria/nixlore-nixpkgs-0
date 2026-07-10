From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] rPackages.Libra: fix dependencies
Date: Fri, 10 Jul 2026 20:13:23 +0000
Message-ID: <540492.patch.ebafc828dfb4@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/ebafc828dfb409751249c5794baca1b86af8e550
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0bbbbe19e26e..59f5cf18adb9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -430,7 +430,6 @@ let
       which
     ];
     KSgeneral = with pkgs; [ pkg-config ];
-    Libra = [ pkgs.gsl ];
     MAGEE = [
       pkgs.zlib.dev
       pkgs.bzip2.dev
@@ -1082,6 +1081,7 @@ let
     KSgeneral = [ pkgs.fftw.dev ];
     LCMCR = [ pkgs.gsl ];
     LOMAR = [ pkgs.gmp ];
+    Libra = [ pkgs.gsl ];
     MedianaDesigner = [ pkgs.zlib.dev ];
     MethScope = with pkgs; [
       ncurses
