From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] mpir: fix homepage and remove downloadPage
Date: Fri, 25 Sep 2026 22:34:18 +0000
Message-ID: <566993.patch.98fd146a24f6@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/98fd146a24f68667351fd5ef67c9af151a76e215
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpir/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpir/package.nix b/pkgs/by-name/mp/mpir/package.nix
index 9f03e1a652c7..3259613e5563 100644
--- a/pkgs/by-name/mp/mpir/package.nix
+++ b/pkgs/by-name/mp/mpir/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.unix;
-    downloadPage = "https://mpir.org/downloads.html";
-    homepage = "https://mpir.org/";
+    homepage = "https://github.com/wbhart/mpir";
   };
 })
