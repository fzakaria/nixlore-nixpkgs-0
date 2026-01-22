From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] sdl3: fix zenity substitution
Date: Thu, 22 Jan 2026 11:51:14 +0000
Message-ID: <482654.patch.e0b8e52723ae@nixpkgs.nixlore.dev>
In-Reply-To: <482654@nixpkgs.nixlore.dev>
References: <482654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482654/commits/e0b8e52723ae015484e906599f17ea2675e61a71
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 607380908ffd..17d94c3ab2ef 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -16,6 +16,7 @@
   libpulseaudio,
   libusb1,
   libxkbcommon,
+  libxtst,
   libgbm,
   libX11,
   libxcb,
@@ -25,7 +26,6 @@
   libXfixes,
   libXi,
   libXrandr,
-  libxtst,
   ninja,
   nix-update-script,
   nixosTests,
