From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] cd-hit: fix homepage
Date: Sat, 26 Sep 2026 10:23:29 +0000
Message-ID: <567135.patch.2398331594a9@nixpkgs.nixlore.dev>
In-Reply-To: <567135@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135/commits/2398331594a9e4888c8c7aaa0b1f4035ee28110c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cd-hit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cd-hit/package.nix b/pkgs/by-name/cd/cd-hit/package.nix
index 11eb2fe7646f..819357235139 100644
--- a/pkgs/by-name/cd/cd-hit/package.nix
+++ b/pkgs/by-name/cd/cd-hit/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   '';
   meta = {
     description = "Clustering and comparing protein or nucleotide sequences";
-    homepage = "http://weizhongli-lab.org/cd-hit/";
+    homepage = "https://github.com/weizhongli/cdhit";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.bzizou ];
     platforms = lib.platforms.unix;
