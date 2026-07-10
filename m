From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] rPackages.diseq: add comment
Date: Fri, 10 Jul 2026 20:14:11 +0000
Message-ID: <540492.patch.0df52ca1bcbc@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/0df52ca1bcbc5d7e2d7303794d2831af6dca444d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0d5e94236ab6..893145a8fe72 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -594,7 +594,7 @@ let
       cargo
       rustc
     ];
-    diseq = [ pkgs.gsl ];
+    diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = with pkgs; [
       gsl
       fftw
