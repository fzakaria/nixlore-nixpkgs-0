From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] cctv-viewer: fix homepage
Date: Sat, 26 Sep 2026 10:23:30 +0000
Message-ID: <567135.patch.56aa334b227d@nixpkgs.nixlore.dev>
In-Reply-To: <567135@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135/commits/56aa334b227d25fa7e262d0aee7d5908f14c1a5c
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
