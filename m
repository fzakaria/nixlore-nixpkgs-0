From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openrct2: add schrobingus as maintainer
Date: Mon, 10 Aug 2026 20:49:14 +0000
Message-ID: <551264.patch.ffe4cab9bcca@nixpkgs.nixlore.dev>
In-Reply-To: <551264@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264/commits/ffe4cab9bcca3cd43f246057b2270e3d37f36fc7
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index ea37ebbdaab3..550dff248f59 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -243,6 +243,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       keenanweaver
       kylerisse
+      schrobingus
     ];
     mainProgram = "openrct2";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
