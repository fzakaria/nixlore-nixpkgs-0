From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipv6calc: add kamadorueda to maintainers
Date: Tue, 24 Nov 2026 08:14:00 +0000
Message-ID: <592474.patch.e71c6471ecd6@nixpkgs.nixlore.dev>
In-Reply-To: <592474@nixpkgs.nixlore.dev>
References: <592474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592474/commits/e71c6471ecd6f85a2389ba63a5e012b0f04bffb7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipv6calc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipv6calc/package.nix b/pkgs/by-name/ip/ipv6calc/package.nix
index 533ca9257a5d..4617c485a162 100644
--- a/pkgs/by-name/ip/ipv6calc/package.nix
+++ b/pkgs/by-name/ip/ipv6calc/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://www.deepspace6.net/projects/ipv6calc.html";
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.linux;
   };
 })
