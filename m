From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: fix FOD
Date: Mon, 17 Nov 2025 16:21:38 +0000
Message-ID: <462612.patch.0fc980ab89fd@nixpkgs.nixlore.dev>
In-Reply-To: <462612@nixpkgs.nixlore.dev>
References: <462612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462612/commits/0fc980ab89fdb6d70b57cc320f88b6e769d60c3b
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltspice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
index ff4e0e9f7a0d..dcb6e4fafced 100644
--- a/pkgs/by-name/lt/ltspice/package.nix
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -13,8 +13,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ltspice";
   version = "24.1.10";
   src = fetchurl {
-    url = "https://web.archive.org/web/20251028221949/https://ltspice.analog.com/software/LTspice64.msi";
-    hash = "sha256-LSK84ogbBk9kP7LKg8rzCGDqq36XfsK4Kzn2Zwea8C4=";
+    url = "https://web.archive.org/web/20251117140534if_/https://ltspice.analog.com/software/LTspice64.msi";
+    hash = "sha256-2t/6idUniSRHLdJQ+5OuvcRNGRIs2PR0iiezpZ0ovY8=";
   };
   dontUnpack = true;
   dontConfigure = true;
