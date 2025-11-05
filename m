From: "Alessandro Di Federico" <ale@rev.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] uclibc-ng: add aleclearmind as maintainer
Date: Wed, 05 Nov 2025 20:43:12 +0000
Message-ID: <458935.patch.fe557e14e68e@nixpkgs.nixlore.dev>
In-Reply-To: <458935@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935/commits/fe557e14e68e0b3f21f6b4929475526c354a8689
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index bbef143c6e2a..ba87265142b7 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       experimental and need more testing.
     '';
     license = lib.licenses.lgpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ aleclearmind ];
     platforms = lib.platforms.linux;
     badPlatforms = lib.platforms.aarch64;
   };
