From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbutils: enable structuredAttrs
Date: Sat, 31 Oct 2026 12:59:50 +0000
Message-ID: <581399.patch.100cca1868c2@nixpkgs.nixlore.dev>
In-Reply-To: <581399@nixpkgs.nixlore.dev>
References: <581399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581399/commits/100cca1868c26cb9d29695b02d70cbd1b11068d8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index ee58c21295cd..8bac4e1b0488 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage ../man/usbreset.1
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://www.linux-usb.org/";
     description = "Tools for working with USB devices, such as lsusb";
