From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usb-blaster-udev-rules: set pname and version instead of name
Date: Tue, 11 Aug 2026 08:19:42 +0000
Message-ID: <551397.patch.bc28bfac5056@nixpkgs.nixlore.dev>
In-Reply-To: <551397@nixpkgs.nixlore.dev>
References: <551397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551397/commits/bc28bfac505648ad8e144579e687e21482d5eef6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usb-blaster-udev-rules/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usb-blaster-udev-rules/package.nix b/pkgs/by-name/us/usb-blaster-udev-rules/package.nix
index 6e1741869220..1f683dd2bbb9 100644
--- a/pkgs/by-name/us/usb-blaster-udev-rules/package.nix
+++ b/pkgs/by-name/us/usb-blaster-udev-rules/package.nix
@@ -5,7 +5,8 @@
 }:
 
 stdenvNoCC.mkDerivation rec {
-  name = "usb-blaster-udev-rules";
+  pname = "usb-blaster-udev-rules";
+  version = "0";
 
   udevRules = ./usb-blaster.rules;
   dontUnpack = true;
