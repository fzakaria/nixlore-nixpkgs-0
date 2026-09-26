From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] lxsession: fix homepage
Date: Sat, 26 Sep 2026 10:22:11 +0000
Message-ID: <567134.patch.bc78ca7beb8e@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/bc78ca7beb8ebadc944376733aa4c60a3b38fb3c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxsession/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxsession/package.nix b/pkgs/by-name/lx/lxsession/package.nix
index d23101981afe..d82ea1c50f8c 100644
--- a/pkgs/by-name/lx/lxsession/package.nix
+++ b/pkgs/by-name/lx/lxsession/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [ ./repect-xml-catalog-file-var.patch ];
 
   meta = {
-    homepage = "https://wiki.lxde.org/en/LXSession";
+    homepage = "https://github.com/lxde/lxsession";
     description = "Classic LXDE session manager";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
