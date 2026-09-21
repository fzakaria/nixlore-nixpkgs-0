From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] egoboo: add iedame as maintainer
Date: Mon, 21 Sep 2026 04:11:16 +0000
Message-ID: <565409.patch.736743b7b751@nixpkgs.nixlore.dev>
In-Reply-To: <565409@nixpkgs.nixlore.dev>
References: <565409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565409/commits/736743b7b7514eec9f36ddae054094c3ce603f52
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egoboo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/eg/egoboo/package.nix b/pkgs/by-name/eg/egoboo/package.nix
index 9ac0b633c04a..1d9128606e87 100644
--- a/pkgs/by-name/eg/egoboo/package.nix
+++ b/pkgs/by-name/eg/egoboo/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "3D dungeon crawling adventure";
     homepage = "https://egoboo.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "egoboo";
   };
