From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] fxlinuxprintutil: fix homepage
Date: Fri, 25 Sep 2026 22:34:08 +0000
Message-ID: <566991.patch.a8543e0c8258@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/a8543e0c8258eb26c31f0a207554d5790ffde161
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fx/fxlinuxprintutil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fx/fxlinuxprintutil/package.nix b/pkgs/by-name/fx/fxlinuxprintutil/package.nix
index 2bc0a978e924..119d5de7e92c 100644
--- a/pkgs/by-name/fx/fxlinuxprintutil/package.nix
+++ b/pkgs/by-name/fx/fxlinuxprintutil/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Optional configuration tool for fxlinuxprint";
-    homepage = "https://onlinesupport.fujixerox.com";
+    homepage = "https://support-fb.fujifilm.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = [ ];
