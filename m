From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dislocker: mark broken on darwin
Date: Sat, 17 Oct 2026 14:09:41 +0000
Message-ID: <575277.patch.0eec664e06bd@nixpkgs.nixlore.dev>
In-Reply-To: <575277@nixpkgs.nixlore.dev>
References: <575277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575277/commits/0eec664e06bdbb1ea3bd88f5db7bc9af3e9c6a3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 268eedc2cfe9ea4f1de41c1b9834c74c12ee995e)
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
