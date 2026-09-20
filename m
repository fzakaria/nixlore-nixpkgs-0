From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] cctv-viewer: fix homepage
Date: Sun, 20 Sep 2026 03:09:33 +0000
Message-ID: <565116.patch.7f068565256f@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/7f068565256fcb2e1efb9bd6ddcc451a6b40f593
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cctv-viewer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
index 089b55b0c568..bfa3192e0b23 100644
--- a/pkgs/by-name/cc/cctv-viewer/package.nix
+++ b/pkgs/by-name/cc/cctv-viewer/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Viewer and mounter for video streams";
-    homepage = "https://cctv-viewer.org";
+    homepage = "https://github.com/iEvgeny/cctv-viewer";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ teohz ];
     platforms = lib.platforms.linux;
