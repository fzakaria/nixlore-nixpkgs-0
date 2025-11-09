From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.minimaxALT: add missing dep
Date: Sun, 09 Nov 2025 18:54:33 +0000
Message-ID: <460118.patch.1f3c79d04982@nixpkgs.nixlore.dev>
In-Reply-To: <460118@nixpkgs.nixlore.dev>
References: <460118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460118/commits/1f3c79d04982d7ef3b587743070d4d3a108d46c5
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0152970898e..26ed26eb7f11 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1115,6 +1115,7 @@ let
     coga = [ pkgs.gsl.dev ];
     mBvs = [ pkgs.gsl.dev ];
     milorGWAS = [ pkgs.zlib.dev ];
+    minimaxALT = [ pkgs.gsl.dev ];
     pliman = with pkgs; [
       fftw.dev
       libpng.dev
