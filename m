From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kphotoalbum: add cmake to nativeBuildInputs
Date: Wed, 22 Jul 2026 13:30:45 +0000
Message-ID: <544557.patch.97e3b2f3fce4@nixpkgs.nixlore.dev>
In-Reply-To: <544557@nixpkgs.nixlore.dev>
References: <544557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544557/commits/97e3b2f3fce499972d8ae973a2b299ad13d8b26e
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kp/kphotoalbum/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/kp/kphotoalbum/package.nix b/pkgs/by-name/kp/kphotoalbum/package.nix
index 80075abbc1eb..cfb248f4bc35 100644
--- a/pkgs/by-name/kp/kphotoalbum/package.nix
+++ b/pkgs/by-name/kp/kphotoalbum/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchurl,
   lib,
+  cmake,
   exiv2,
   ffmpeg,
   libvlc,
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    cmake
     kdePackages.extra-cmake-modules
     kdePackages.wrapQtAppsHook
   ];
