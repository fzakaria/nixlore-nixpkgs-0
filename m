From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: 5.0.2 -> 5.0.3
Date: Thu, 15 Oct 2026 04:25:29 +0000
Message-ID: <574240.patch.b7b3876ced48@nixpkgs.nixlore.dev>
In-Reply-To: <574240@nixpkgs.nixlore.dev>
References: <574240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574240/commits/b7b3876ced487f02a5fef8edf815ea433d9e7dcc
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index 0cb98ab9165b..1f627aadd7c9 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -8,6 +8,7 @@
   gettext,
   hicolor-icon-theme,
   kdePackages,
+  libevdev,
   libinput,
   nix-update-script,
   pkg-config,
@@ -27,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zhlo+MEKkgCPAmaM70R9n1I6z8CK53AIA8ecQb7wuRo=";
+    hash = "sha256-XTyXzO0rF0zkW9li0sFBSAf+qakU9uFxl1CrQVlbMms=";
   };
 
   passthru = {
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     acl
     fcitx5
     kdePackages.extra-cmake-modules
+    libevdev
     libinput
     pythonEnv
     qt6.qtbase
