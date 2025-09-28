From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] wip
Date: Sun, 28 Sep 2025 16:08:14 +0000
Message-ID: <446934.patch.eb305129652b@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/eb305129652b823534d918019320f3f7771b62d7
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-ponytail-daemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
index 30c8bc7ce509..daebf66ef751 100644
--- a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Sort of a bridge for dogtail for GNOME on Wayland";
-    mainProgram = "gnome-ponytail-daemo";
+    mainProgram = "gnome-ponytail-daemon";
     homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ ];
