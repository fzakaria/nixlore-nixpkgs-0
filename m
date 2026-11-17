From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ipcalc: set meta.changelog
Date: Tue, 17 Nov 2026 02:11:53 +0000
Message-ID: <589282.patch.57c9facb2c43@nixpkgs.nixlore.dev>
In-Reply-To: <589282@nixpkgs.nixlore.dev>
References: <589282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589282/commits/57c9facb2c43e839e19ebb458bb8aa2aba98589c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipcalc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ip/ipcalc/package.nix b/pkgs/by-name/ip/ipcalc/package.nix
index c2b0ea700b8f..ec62872b72e4 100644
--- a/pkgs/by-name/ip/ipcalc/package.nix
+++ b/pkgs/by-name/ip/ipcalc/package.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   meta = {
+    changelog = "https://gitlab.com/ipcalc/ipcalc/-/blob/master/NEWS";
     description = "Simple IP network calculator";
     homepage = "https://gitlab.com/ipcalc/ipcalc";
     license = lib.licenses.gpl2Plus;
