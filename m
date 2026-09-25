From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] kochi-substitute-naga: remove homepage
Date: Fri, 25 Sep 2026 21:51:13 +0000
Message-ID: <566973.patch.c93d58887142@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/c93d588871428d7c5af3b0875cffc13becdaa637
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kochi-substitute-naga10/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/kochi-substitute-naga10/package.nix b/pkgs/by-name/ko/kochi-substitute-naga10/package.nix
index 85c33e57cb48..b6b12ee5087d 100644
--- a/pkgs/by-name/ko/kochi-substitute-naga10/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute-naga10/package.nix
@@ -33,7 +33,6 @@ stdenvNoCC.mkDerivation rec {
       this font may not be sold commercially. See kochi-substitute for the free
       Debian version.
     '';
-    homepage = "https://osdn.net/projects/efont/";
     license = lib.licenses.unfreeRedistributable;
     maintainers = [ lib.maintainers.auntie ];
   };
