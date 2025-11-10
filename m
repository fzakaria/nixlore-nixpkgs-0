From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alacritty-theme: point `homepage` to the source repo
Date: Mon, 10 Nov 2025 20:19:41 +0000
Message-ID: <460462.patch.d2b0504198f3@nixpkgs.nixlore.dev>
In-Reply-To: <460462@nixpkgs.nixlore.dev>
References: <460462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460462/commits/d2b0504198f334cbeac0264c404acff67be7c3e5
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 11e3d0e732d7..30844aa08427 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Collection of Alacritty color schemes";
-    homepage = "https://alacritty.org/";
+    homepage = "https://github.com/alacritty/alacritty-theme";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.nicoo ];
     platforms = lib.platforms.all;
