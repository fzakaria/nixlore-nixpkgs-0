From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.Uno: fix build
Date: Sun, 19 Jul 2026 21:58:24 +0000
Message-ID: <543631.patch.4cc3cd1ec590@nixpkgs.nixlore.dev>
In-Reply-To: <543631@nixpkgs.nixlore.dev>
References: <543631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543631/commits/4cc3cd1ec5901cacbda67d8ac9f8a6cdbe895a2e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 098ab6a0ac9a..6a31d5c96feb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -504,6 +504,10 @@ let
     SimInf = [ pkgs.gsl ]; # for gsl-config
     SuperGauss = [ pkgs.pkg-config ];
     SymTS = [ pkgs.gsl ]; # for gsl-config
+    Uno = with pkgs; [
+      cmake
+      which
+    ];
     V8 = [ pkgs.pkg-config ];
     VBLPCM = [ pkgs.gsl ]; # for gsl-config
     XBRL = [ pkgs.libxml2 ]; # for xml2-config
