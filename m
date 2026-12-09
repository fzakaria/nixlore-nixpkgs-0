From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.fcitx5-configtool: 5.1.16 -> 5.1.18
Date: Wed, 09 Dec 2026 23:52:29 +0000
Message-ID: <600101.patch.0caea3038b16@nixpkgs.nixlore.dev>
In-Reply-To: <600101@nixpkgs.nixlore.dev>
References: <600101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600101/commits/0caea3038b1623fdfecad990d246a82d3eacf023
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
index fddc2cbe8cb2..7fac690ba86f 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-configtool";
-  version = "5.1.16";
+  version = "5.1.18";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-d+BQgULy6X3GP5/DqQtY+QzNPYyKy8z1N1yiw7jaicY=";
+    hash = "sha256-kOmZbNbfOVFTxzbKDP4nMfbgmGVqdL8K7EJehdK3Ty0=";
   };
 
   cmakeFlags = [
