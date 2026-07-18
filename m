From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] jank: fix extra whitespace
Date: Sat, 18 Jul 2026 04:18:19 +0000
Message-ID: <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/ea0bc2ad8c1232487e05fe6cdb59d1d5e6b067ae
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SandaruKasa <SandaruKasa@ya.ru>
---
 pkgs/by-name/ja/jank/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index b33c8dcdaa3b..45002b078c55 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -46,7 +46,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     rev = "7d185b25dacce7950bf7194830aad90c5b1bb6aa";
     hash = "sha256-og8BVjFAQwlS2M9js6+5lk6VMZXLuySH+eC5pLvmA8I=";
     fetchSubmodules = true;
-
   };
 
   nativeBuildInputs = [
