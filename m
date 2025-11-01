From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.ChemmineOB: add missing dep
Date: Sat, 01 Nov 2025 22:40:23 +0000
Message-ID: <457655.patch.5830e8980e6e@nixpkgs.nixlore.dev>
In-Reply-To: <457655@nixpkgs.nixlore.dev>
References: <457655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457655/commits/5830e8980e6ed6edbe03127812a711420b60d42b
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..bf5e613f954c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1493,6 +1493,7 @@ let
     ChemmineOB = with pkgs; [
       eigen
       openbabel
+      zlib.dev
     ];
     DGP4LCF = [
       pkgs.lapack
