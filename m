From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dos2unix: add myself as maintainer
Date: Thu, 12 Nov 2026 13:03:41 +0000
Message-ID: <587189.patch.a507f5e6614f@nixpkgs.nixlore.dev>
In-Reply-To: <587189@nixpkgs.nixlore.dev>
References: <587189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587189/commits/a507f5e6614fc1530c732d71d911f134554c6739
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dos2unix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index b88e184294e4..fa38f8084182 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://waterlander.net/dos2unix/";
     changelog = "https://sourceforge.net/p/dos2unix/dos2unix/ci/dos2unix-${finalAttrs.version}/tree/dos2unix/NEWS.txt?format=raw";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ highghlow ];
     platforms = lib.platforms.all;
   };
 })
