From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rvMF: fix build
Date: Sun, 19 Jul 2026 23:01:20 +0000
Message-ID: <543645.patch.82d63329ec22@nixpkgs.nixlore.dev>
In-Reply-To: <543645@nixpkgs.nixlore.dev>
References: <543645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543645/commits/82d63329ec22280a689d82beefff490887511d56
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 098ab6a0ac9a..a42845e57598 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1517,6 +1517,7 @@ let
       curl
     ];
     runjags = [ pkgs.jags ];
+    rvMF = [ pkgs.mpfr ];
     rvg = [ pkgs.libpng ];
     rzmq = [ pkgs.zeromq ];
     s2 = with pkgs; [
