From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gnome-online-accounts-gtk: 3.50.12 -> 3.50.13
Date: Wed, 25 Nov 2026 13:00:35 +0000
Message-ID: <593056.patch.968c41dbc112@nixpkgs.nixlore.dev>
In-Reply-To: <593056@nixpkgs.nixlore.dev>
References: <593056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593056/commits/968c41dbc112d7746472bccdc17800b145db1869
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/gnome-online-accounts-gtk/compare/3.50.12...3.50.13
---
 pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
index 617d8ad14a08..182e3d188b1a 100644
--- a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-online-accounts-gtk";
-  version = "3.50.12";
+  version = "3.50.13";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "gnome-online-accounts-gtk";
     rev = finalAttrs.version;
-    hash = "sha256-a/68PB9k1QfT7xx6lnSuGe9xHtm/uePNIN+BIhVZ6kc=";
+    hash = "sha256-Kiwe/3ST5hhC2guy3GOD0Zzuohb8j3DqUzS0124fmNo=";
   };
 
   nativeBuildInputs = [
