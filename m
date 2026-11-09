From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrow-adbc: fix license
Date: Mon, 09 Nov 2026 09:58:44 +0000
Message-ID: <585358.patch.fa26f7e1952e@nixpkgs.nixlore.dev>
In-Reply-To: <585358@nixpkgs.nixlore.dev>
References: <585358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585358/commits/fa26f7e1952e92576f77991e3a32bb0df96e5de3
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ar/arrow-adbc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arrow-adbc/package.nix b/pkgs/by-name/ar/arrow-adbc/package.nix
index cc47bd159438..6ab3767cf023 100644
--- a/pkgs/by-name/ar/arrow-adbc/package.nix
+++ b/pkgs/by-name/ar/arrow-adbc/package.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Database connectivity API standard and libraries for Apache Arrow";
     homepage = "https://arrow.apache.org/adbc/";
     changelog = "https://github.com/apache/arrow-adbc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.afl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ doronbehar ];
     platforms = lib.platforms.all;
   };
