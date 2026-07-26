From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] license-plist: 3.27.7 -> 3.27.9
Date: Sun, 26 Jul 2026 12:35:42 +0000
Message-ID: <545935.patch.716d16ef5fe6@nixpkgs.nixlore.dev>
In-Reply-To: <545935@nixpkgs.nixlore.dev>
References: <545935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545935/commits/716d16ef5fe67b91ceaabd8a44445800241018f8
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mono0926/LicensePlist/compare/3.27.7...3.27.9

Changelog: https://github.com/mono0926/LicensePlist/releases/tag/3.27.9
---
 pkgs/by-name/li/license-plist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/license-plist/package.nix b/pkgs/by-name/li/license-plist/package.nix
index 95ade33eaca5..8fbddaa4e07f 100644
--- a/pkgs/by-name/li/license-plist/package.nix
+++ b/pkgs/by-name/li/license-plist/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "license-plist";
-  version = "3.27.7";
+  version = "3.27.9";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/mono0926/LicensePlist/releases/download/${finalAttrs.version}/portable_licenseplist.zip";
-    hash = "sha256-Z8jDFRZj0s6X+edexNZ0Qx2qUC8Bm2GC9uOrKWbXtCI=";
+    hash = "sha256-L8/ymkMR+QDajW0qSeX4iEj+qubuJhhQ9nPXO3cUu/k=";
     stripRoot = false;
   };
 
