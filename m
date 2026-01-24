From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.libusb-package: add platform darwin
Date: Sat, 24 Jan 2026 13:20:06 +0000
Message-ID: <483361.patch.d5b6b8d37724@nixpkgs.nixlore.dev>
In-Reply-To: <483361@nixpkgs.nixlore.dev>
References: <483361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483361/commits/d5b6b8d377249b2c09d395efb2bcc25d302820b8
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libusb-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
index 7cc3d6602712..154e3554e69b 100644
--- a/pkgs/development/python-modules/libusb-package/default.nix
+++ b/pkgs/development/python-modules/libusb-package/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/pyocd/libusb-package/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.brianmcgillion ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
