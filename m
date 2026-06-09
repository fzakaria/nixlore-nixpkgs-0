From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] usbmuxd: add ProxyVT as maintainer
Date: Tue, 09 Jun 2026 17:51:27 +0000
Message-ID: <530024.patch.fc66b8dc68ba@nixpkgs.nixlore.dev>
In-Reply-To: <530024@nixpkgs.nixlore.dev>
References: <530024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530024/commits/fc66b8dc68bade639caaeb731d7b7c6d39cda541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aaf2bd4a4d8b0eee6c2be0a486c0d6699f3881df)
---
 pkgs/by-name/us/usbmuxd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/usbmuxd/package.nix b/pkgs/by-name/us/usbmuxd/package.nix
index 7708e5f5cc60..e9d9d019415f 100644
--- a/pkgs/by-name/us/usbmuxd/package.nix
+++ b/pkgs/by-name/us/usbmuxd/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ProxyVT ];
     mainProgram = "usbmuxd";
   };
 })
