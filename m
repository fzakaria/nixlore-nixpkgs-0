From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] l8w8jwt: unbreak on darwin and aarch64
Date: Wed, 02 Dec 2026 07:37:33 +0000
Message-ID: <596464.patch.60f2e6b4ef1c@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/60f2e6b4ef1c21f06d0fae7aa57d0fbeb6bae20a
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/l8/l8w8jwt/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/l8/l8w8jwt/package.nix b/pkgs/by-name/l8/l8w8jwt/package.nix
index 27729aa7ba03..f40bd211bd31 100644
--- a/pkgs/by-name/l8/l8w8jwt/package.nix
+++ b/pkgs/by-name/l8/l8w8jwt/package.nix
@@ -63,6 +63,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jherland ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
   };
 })
