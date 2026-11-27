From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnused: set enableParallelBuilding
Date: Fri, 27 Nov 2026 21:10:54 +0000
Message-ID: <594341.patch.3be3fdb76b06@nixpkgs.nixlore.dev>
In-Reply-To: <594341@nixpkgs.nixlore.dev>
References: <594341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594341/commits/3be3fdb76b061b8c204ef56928520d8fe44be11b
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnused/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnused/package.nix b/pkgs/by-name/gn/gnused/package.nix
index ba45205c1359..5cbf8f3d84da 100644
--- a/pkgs/by-name/gn/gnused/package.nix
+++ b/pkgs/by-name/gn/gnused/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
+  enableParallelBuilding = true;
 
   preConfigure = "patchShebangs ./build-aux/help2man";
 
