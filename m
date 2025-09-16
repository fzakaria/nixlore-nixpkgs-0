From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rutabaga_gfx: enable debug info
Date: Tue, 16 Sep 2025 20:17:16 +0000
Message-ID: <443556.patch.9c460b6e7492@nixpkgs.nixlore.dev>
In-Reply-To: <443556@nixpkgs.nixlore.dev>
References: <443556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443556/commits/9c460b6e749241d87bc3179fef4d5ef2f4c3825d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rutabaga_gfx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
index 91a1a0116dfd..742b38ec4f68 100644
--- a/pkgs/by-name/ru/rutabaga_gfx/package.nix
+++ b/pkgs/by-name/ru/rutabaga_gfx/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/zeWWL4Mdb/kIJ0J3nky5dastsZUOXm9YTXUjKCDJcY=";
   };
 
+  separateDebugInfo = true;
+
   nativeBuildInputs = [
     cargo
     meson
