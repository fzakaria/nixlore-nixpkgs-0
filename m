From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwith: remove x86_64-darwin platform
Date: Tue, 30 Jun 2026 04:05:16 +0000
Message-ID: <536887.patch.05ad9431d500@nixpkgs.nixlore.dev>
In-Reply-To: <536887@nixpkgs.nixlore.dev>
References: <536887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536887/commits/05ad9431d50080eff50fa02af9d012424881a28c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs removed support for x86_64-darwin in https://github.com/NixOS/nixpkgs/commit/90796a20f3161359ee63f4bd17b9d0b2f95285b7
---
 pkgs/by-name/op/openwith/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openwith/package.nix b/pkgs/by-name/op/openwith/package.nix
index 527fcd2f438f..7ff5bc4c8d82 100644
--- a/pkgs/by-name/op/openwith/package.nix
+++ b/pkgs/by-name/op/openwith/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ zowoq ];
     platforms = [
       "aarch64-darwin"
-      "x86_64-darwin"
     ];
   };
 }
