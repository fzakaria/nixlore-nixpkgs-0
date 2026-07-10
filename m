From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] rPackages.LOMAR: fix dependencies
Date: Fri, 10 Jul 2026 20:13:22 +0000
Message-ID: <540492.patch.62f74eb85b5d@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/62f74eb85b5df44e892405e94621a8cc968897b6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 895b4e4bdfcb..0bbbbe19e26e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -430,7 +430,6 @@ let
       which
     ];
     KSgeneral = with pkgs; [ pkg-config ];
-    LOMAR = [ pkgs.gmp.dev ];
     Libra = [ pkgs.gsl ];
     MAGEE = [
       pkgs.zlib.dev
@@ -1082,6 +1081,7 @@ let
     KFKSDS = [ pkgs.gsl ];
     KSgeneral = [ pkgs.fftw.dev ];
     LCMCR = [ pkgs.gsl ];
+    LOMAR = [ pkgs.gmp ];
     MedianaDesigner = [ pkgs.zlib.dev ];
     MethScope = with pkgs; [
       ncurses
