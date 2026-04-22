From: "Lukas Beierlieb" <lukas.beierlieb@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbvfiod: add snu as maintainer
Date: Wed, 22 Apr 2026 12:26:28 +0000
Message-ID: <512367.patch.0abdfa2133ec@nixpkgs.nixlore.dev>
In-Reply-To: <512367@nixpkgs.nixlore.dev>
References: <512367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512367/commits/0abdfa2133ecd0fc18d35cf9fde78965bf359b80
X-GitHub-Login: lbeierlieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbvfiod/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/us/usbvfiod/package.nix b/pkgs/by-name/us/usbvfiod/package.nix
index e554caf3757b..240990a780b0 100644
--- a/pkgs/by-name/us/usbvfiod/package.nix
+++ b/pkgs/by-name/us/usbvfiod/package.nix
@@ -39,6 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "usbvfiod";
     maintainers = with lib.maintainers; [
       lbeierlieb
+      snu
     ];
     platforms = [
       "aarch64-linux"
