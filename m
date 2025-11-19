From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rtl8192su: rename to rtl8192su-firmware
Date: Wed, 19 Nov 2025 13:08:42 +0000
Message-ID: <463179.patch.e59fe1842359@nixpkgs.nixlore.dev>
In-Reply-To: <463179@nixpkgs.nixlore.dev>
References: <463179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463179/commits/e59fe1842359563bc665ba86bf7fe460f1f2f8af
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches the by-name path.
---
 pkgs/by-name/rt/rtl8192su-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl8192su-firmware/package.nix b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
index 93c039d30b58..c137dc3189dd 100644
--- a/pkgs/by-name/rt/rtl8192su-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 stdenvNoCC.mkDerivation {
-  pname = "rtl8192su";
+  pname = "rtl8192su-firmware";
   version = "0-unstable-2016-10-05";
 
   src = fetchFromGitHub {
