From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] taler-merchant: fix homepage URL redirect
Date: Thu, 05 Nov 2026 14:02:00 +0000
Message-ID: <583622.patch.ce67a69f33e8@nixpkgs.nixlore.dev>
In-Reply-To: <583622@nixpkgs.nixlore.dev>
References: <583622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583622/commits/ce67a69f33e8baa248469342999b1ca2d8f6716f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6f1cb3d874f5e8adb233beaa67bc22a3c8ff520)
---
 pkgs/by-name/ta/taler-merchant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
index 1e407829e186..58f054243cb4 100644
--- a/pkgs/by-name/ta/taler-merchant/package.nix
+++ b/pkgs/by-name/ta/taler-merchant/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       course, this applies mostly for digital goods, as the merchant does not need
       to know the customer's physical address.
     '';
-    homepage = "https://taler.net/";
+    homepage = "https://www.taler.net/en/";
     changelog = "https://git-www.taler.net/merchant.git/tree/ChangeLog?h=v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ astro ];
