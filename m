From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: 5.8.2 -> 5.8.3
Date: Thu, 19 Nov 2026 09:38:20 +0000
Message-ID: <590306.patch.6bba0a1b1df4@nixpkgs.nixlore.dev>
In-Reply-To: <590306@nixpkgs.nixlore.dev>
References: <590306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590306/commits/6bba0a1b1df456ab45884619a98be75bb7e8237b
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amanharwara/altus/compare/5.8.2...5.8.3

Changelog: https://github.com/amanharwara/altus/releases/tag/v5.8.3
---
 pkgs/by-name/al/altus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index a4f6fe41defd..1cc0e3ae6875 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
-  version = "5.8.2";
+  version = "5.8.3";
   src = fetchurl {
     name = "altus-${finalAttrs.version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
-    hash = "sha256-Bfdmd2kQuUTzgdisGnw25JujFbsa6FrJwl2IlDug+oE=";
+    hash = "sha256-z0uyQ4N5Kx1iW/lyAOmC0flFWaRPPsseKoURs2sp8yg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
