From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] typst: enable __structuredAttrs
Date: Mon, 15 Jun 2026 18:03:28 +0000
Message-ID: <532044.patch.4b600f083cbb@nixpkgs.nixlore.dev>
In-Reply-To: <532044@nixpkgs.nixlore.dev>
References: <532044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532044/commits/4b600f083cbb8f08f73e1b6851c1609767675bae
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index cf1ddda744d4..3dbfb978d647 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -13,6 +13,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typst";
   version = "0.15.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "typst";
