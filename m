From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dislocker: mark broken on darwin
Date: Sat, 17 Oct 2026 07:50:52 +0000
Message-ID: <575164.patch.268eedc2cfe9@nixpkgs.nixlore.dev>
In-Reply-To: <575164@nixpkgs.nixlore.dev>
References: <575164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575164/commits/268eedc2cfe9ea4f1de41c1b9834c74c12ee995e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dislocker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 9b44fbdc4ada..0b87d8d60c72 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       yuannan
     ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
