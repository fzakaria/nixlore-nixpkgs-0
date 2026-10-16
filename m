From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xpra: drop numinit as maintainer
Date: Fri, 16 Oct 2026 05:47:47 +0000
Message-ID: <574712.patch.24049158fbbd@nixpkgs.nixlore.dev>
In-Reply-To: <574712@nixpkgs.nixlore.dev>
References: <574712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574712/commits/24049158fbbd035b47b36411513e8ea2c7effd1e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project helped get me into NixOS, thanks for the memories:

https://github.com/numinit/armokweb

I don't maintain or use it much anymore, sadly.
---
 pkgs/by-name/xp/xpra/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index df55a20e8d31..576684efde32 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -300,7 +300,6 @@ effectiveBuildPythonApplication (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      numinit
       mvnetbiz
     ];
   };
