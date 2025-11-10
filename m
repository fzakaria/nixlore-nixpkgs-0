From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.DEploid: add missing dep
Date: Mon, 10 Nov 2025 21:12:34 +0000
Message-ID: <460477.patch.e466ddd5180b@nixpkgs.nixlore.dev>
In-Reply-To: <460477@nixpkgs.nixlore.dev>
References: <460477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460477/commits/e466ddd5180b9052d7bc5eb6a02c31ba7630140a
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 26b4c3f1f66d..a327e16ea744 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -494,6 +494,7 @@ let
       rustc
     ];
     devEMF = with pkgs; [ xorg.libXft.dev ];
+    DEploid = [ pkgs.zlib.dev ];
     DEploid_utils = [ pkgs.zlib.dev ];
     diversitree = with pkgs; [
       gsl
