From: "Lukas Beierlieb" <lukas.beierlieb@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usbvfiod: fix links for homepage and changelog
Date: Wed, 22 Apr 2026 12:26:27 +0000
Message-ID: <512367.patch.b171a8787782@nixpkgs.nixlore.dev>
In-Reply-To: <512367@nixpkgs.nixlore.dev>
References: <512367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512367/commits/b171a87877822900218258a73e8026df6a6c13c5
X-GitHub-Login: lbeierlieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbvfiod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usbvfiod/package.nix b/pkgs/by-name/us/usbvfiod/package.nix
index db6f8ffc2ecb..e554caf3757b 100644
--- a/pkgs/by-name/us/usbvfiod/package.nix
+++ b/pkgs/by-name/us/usbvfiod/package.nix
@@ -29,9 +29,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "https://github.com/cloud-hypervisor/cloud-hypervisor";
+    homepage = "https://github.com/cyberus-technology/usbvfiod";
     description = "A tool for USB device pass-through using the vfio-user protocol.";
-    changelog = "https://github.com/cyberus-technology/usb/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/cyberus-technology/usbvfiod/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       asl20
       mit
