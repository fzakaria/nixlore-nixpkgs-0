From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/82] rPackages.ChemmineOB: add missing dep
Date: Fri, 31 Oct 2025 23:05:43 +0000
Message-ID: <457385.patch.5830e8980e6e@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/5830e8980e6ed6edbe03127812a711420b60d42b
X-GitHub-Login: jbedo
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
