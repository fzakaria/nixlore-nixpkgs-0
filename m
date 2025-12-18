From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add usbutils to env
Date: Thu, 18 Dec 2025 23:32:57 +0000
Message-ID: <472217.patch.7c9e17052c2d@nixpkgs.nixlore.dev>
In-Reply-To: <472217@nixpkgs.nixlore.dev>
References: <472217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472217/commits/7c9e17052c2dc992be2fd500b879e86f2518bc56
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index fe3bc2dddf86..f1cd1abe3fef 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -51,6 +51,7 @@ let
             lsb-release # not documented, called from Big Picture
             pciutils # not documented, complains about lspci on startup
             glibc_multi.bin
+            usbutils # not documented, complains about lsusb on startup (needed for the 'Enter VR Mode' button to appear)
             xdg-utils # calls xdg-open occasionally
             xz
             zenity
