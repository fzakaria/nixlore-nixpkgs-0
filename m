From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] m1n1: add sempiternal-aurora as maintainer
Date: Sun, 26 Apr 2026 03:59:05 +0000
Message-ID: <513576.patch.05cc3dede90d@nixpkgs.nixlore.dev>
In-Reply-To: <513576@nixpkgs.nixlore.dev>
References: <513576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513576/commits/05cc3dede90d92092c93dac0c037bd8809b6c1b6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1n1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 0e2d9009da07..27d8678a7e93 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
       asl20
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sempiternal-aurora ];
     platforms = lib.platforms.aarch64;
   };
 })
