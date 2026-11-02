From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lerc: enable structuredAttrs
Date: Mon, 02 Nov 2026 11:38:56 +0000
Message-ID: <582197.patch.17b1396f3495@nixpkgs.nixlore.dev>
In-Reply-To: <582197@nixpkgs.nixlore.dev>
References: <582197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582197/commits/17b1396f3495e85b75f8fa4de9fa292cff516673
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lerc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/lerc/package.nix b/pkgs/by-name/le/lerc/package.nix
index 4e7631b42f31..55c414eca775 100644
--- a/pkgs/by-name/le/lerc/package.nix
+++ b/pkgs/by-name/le/lerc/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     package = finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/Esri/lerc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "C++ library for Limited Error Raster Compression";
