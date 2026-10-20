From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] rPackages.Rduckhts: add missing sysdeps
Date: Tue, 20 Oct 2026 12:03:00 +0000
Message-ID: <576371.patch.7896d82de54c@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/7896d82de54cb9f4fc3db97a0b91664ef3fab751
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7a23f7e7c917..76ff7e35167b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1298,6 +1298,13 @@ let
       hdf5
     ];
     RcppZiggurat = [ pkgs.gsl ];
+    Rduckhts = with pkgs; [
+      bzip2
+      curl
+      openssl
+      xz
+      zlib
+    ];
     Rfastp = with pkgs; [
       xz
       bzip2
