From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] sharedown: fix version date
Date: Fri, 07 Aug 2026 01:26:49 +0000
Message-ID: <550063.patch.10639d5827a9@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/10639d5827a92ee5279dbb5b662aa1ae4e493aae
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kylon/Sharedown/commit/5d0cbe2d25de6e288e35bd549f436b090d6e287a was made at 2026-02-22
---
 pkgs/by-name/sh/sharedown/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sharedown/package.nix b/pkgs/by-name/sh/sharedown/package.nix
index fedaa6db4cef..e381f3d061d9 100644
--- a/pkgs/by-name/sh/sharedown/package.nix
+++ b/pkgs/by-name/sh/sharedown/package.nix
@@ -21,7 +21,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "Sharedown";
-  version = "5.3.6-unstable-2025-12-16";
+  version = "5.3.6-unstable-2026-02-22";
 
   src = fetchFromGitHub {
     owner = "kylon";
