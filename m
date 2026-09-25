From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] windows10-icons: fix homepage
Date: Fri, 25 Sep 2026 22:34:10 +0000
Message-ID: <566993.patch.50286b3d5617@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/50286b3d5617e4947bd92657e3b5915e4189e290
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windows10-icons/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/windows10-icons/package.nix b/pkgs/by-name/wi/windows10-icons/package.nix
index 2507dd07187d..a617e386e001 100644
--- a/pkgs/by-name/wi/windows10-icons/package.nix
+++ b/pkgs/by-name/wi/windows10-icons/package.nix
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Windows 10 icon theme";
-    homepage = "http://b00merang.weebly.com/windows-10.html";
+    homepage = "https://github.com/B00merang-Artwork/Windows-10";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ mib ];
     platforms = lib.platforms.linux;
