From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: 5.8.3 -> 5.8.4
Date: Wed, 25 Nov 2026 10:29:38 +0000
Message-ID: <592974.patch.f5b341a24e54@nixpkgs.nixlore.dev>
In-Reply-To: <592974@nixpkgs.nixlore.dev>
References: <592974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592974/commits/f5b341a24e54f1cad530469199a4728c71c768cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index 1cc0e3ae6875..fe9d30dca40a 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
-  version = "5.8.3";
+  version = "5.8.4";
   src = fetchurl {
     name = "altus-${finalAttrs.version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
-    hash = "sha256-z0uyQ4N5Kx1iW/lyAOmC0flFWaRPPsseKoURs2sp8yg=";
+    hash = "sha256-ZaAM4yXBYZMt0amz9TC4sFOfkZwXLIbRtxgk0SgdhVw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
