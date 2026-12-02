From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] i3lock-color: unbreak on darwin
Date: Wed, 02 Dec 2026 03:16:23 +0000
Message-ID: <596391.patch.b90df057cc75@nixpkgs.nixlore.dev>
In-Reply-To: <596391@nixpkgs.nixlore.dev>
References: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391/commits/b90df057cc75b1c8220da246bc511aafffac9fec
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/i3/i3lock-color/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3lock-color/package.nix b/pkgs/by-name/i3/i3lock-color/package.nix
index 5c87ce58ce26..84bc86d1541b 100644
--- a/pkgs/by-name/i3/i3lock-color/package.nix
+++ b/pkgs/by-name/i3/i3lock-color/package.nix
@@ -92,6 +92,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
 
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
