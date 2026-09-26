From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] pcmanfm: fix homepage
Date: Sat, 26 Sep 2026 10:22:18 +0000
Message-ID: <567134.patch.afd8e49614c6@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/afd8e49614c6227336fa02cd9afd4813d11be6d0
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmanfm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index 57f59547b037..4da19f012ac2 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://blog.lxde.org/category/pcmanfm/";
+    homepage = "https://github.com/lxde/pcmanfm";
     license = lib.licenses.gpl2Plus;
     description = "File manager with GTK interface";
     maintainers = [ ];
