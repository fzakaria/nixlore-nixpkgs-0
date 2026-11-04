From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armbian-firmware: 0-unstable-2023-09-16 -> 0-unstable-2026-10-29
Date: Wed, 04 Nov 2026 00:32:15 +0000
Message-ID: <582929.patch.43df21c8c178@nixpkgs.nixlore.dev>
In-Reply-To: <582929@nixpkgs.nixlore.dev>
References: <582929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582929/commits/43df21c8c178fd44969d111a6412b2bd0533c959
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/by-name/ar/armbian-firmware/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/armbian-firmware/package.nix b/pkgs/by-name/ar/armbian-firmware/package.nix
index adb54adc6e44..0ca7eea36100 100644
--- a/pkgs/by-name/ar/armbian-firmware/package.nix
+++ b/pkgs/by-name/ar/armbian-firmware/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "armbian-firmware";
-  version = "0-unstable-2023-09-16";
+  version = "0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "armbian";
     repo = "firmware";
-    rev = "01f9809bb0c4bd60c0c84b9438486b02d58b03f7";
-    hash = "sha256-ozKADff7lFjIT/Zf5dkNlCe8lOK+kwYb/60NaCJ8i2k=";
+    rev = "f7fa5956ecca08af42991633a4a8f09d3b1926e5";
+    hash = "sha256-cH+re0zE1ihJjOoz/Z9ZIBNJNp1uk9deZGEsMvkoxkU=";
   };
 
   installPhase = ''
