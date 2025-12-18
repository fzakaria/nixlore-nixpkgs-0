From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] f1_8: make meta.homepage https
Date: Thu, 18 Dec 2025 04:57:07 +0000
Message-ID: <471884.patch.0d1403c63e48@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/0d1403c63e48ab16f3112417930a593787363a72
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f1/f1_8/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/f1/f1_8/package.nix b/pkgs/by-name/f1/f1_8/package.nix
index 0ebe006eda6b..27cf648ee65a 100644
--- a/pkgs/by-name/f1/f1_8/package.nix
+++ b/pkgs/by-name/f1/f1_8/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/f1_8/";
+    homepage = "https://dotcolon.net/font/f1_8/";
     description = "Weighted decorative font";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ minijackson ];
