From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: 5.8.1 -> 5.8.2
Date: Mon, 09 Nov 2026 00:43:00 +0000
Message-ID: <585199.patch.0e6afa94bd90@nixpkgs.nixlore.dev>
In-Reply-To: <585199@nixpkgs.nixlore.dev>
References: <585199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585199/commits/0e6afa94bd90844aa9fd9c08ced508c6ce4c4184
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index fcad950527c9..a4f6fe41defd 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
-  version = "5.8.1";
+  version = "5.8.2";
   src = fetchurl {
     name = "altus-${finalAttrs.version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
-    hash = "sha256-FSyXs9thTQ5T5bvCfg/+QXBZMIOyoijAw0dUsvLRGH8=";
+    hash = "sha256-Bfdmd2kQuUTzgdisGnw25JujFbsa6FrJwl2IlDug+oE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
