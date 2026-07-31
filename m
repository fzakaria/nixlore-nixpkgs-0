From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] taler-exchange: fix homepage URL redirect
Date: Fri, 31 Jul 2026 07:28:19 +0000
Message-ID: <547659.patch.0cbef9a542ae@nixpkgs.nixlore.dev>
In-Reply-To: <547659@nixpkgs.nixlore.dev>
References: <547659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547659/commits/0cbef9a542ae60901f1946d086604f9230cb2362
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-exchange/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
index bfbaee281870..0353f2beff15 100644
--- a/pkgs/by-name/ta/taler-exchange/package.nix
+++ b/pkgs/by-name/ta/taler-exchange/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
       Taler includes code examples to help Merchants integrate Taler as a
       payment system.
     '';
-    homepage = "https://taler.net/";
+    homepage = "https://www.taler.net/en/";
     changelog = "https://git-www.taler.net/exchange.git/tree/ChangeLog?h=v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ astro ];
