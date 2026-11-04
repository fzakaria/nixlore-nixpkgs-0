From: "pi" <pi@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/appimage: re-add libgpg-error
Date: Wed, 04 Nov 2026 07:59:49 +0000
Message-ID: <583037.patch.24cf456b74c7@nixpkgs.nixlore.dev>
In-Reply-To: <583037@nixpkgs.nixlore.dev>
References: <583037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583037/commits/24cf456b74c77cce20f502a7cd3abf576324d804
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index dddeaefd252f..2b6f06349414 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -229,6 +229,7 @@ rec {
 
         harfbuzz
         e2fsprogs
+        libgpg-error
         keyutils.lib
         libjack2
         fribidi
