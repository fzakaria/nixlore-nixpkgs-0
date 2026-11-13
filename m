From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] span-lite: fix license
Date: Fri, 13 Nov 2026 11:32:07 +0000
Message-ID: <587622.patch.8d0922f6b8ac@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/8d0922f6b8ac48c29dfbe768766a6832320501f8
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/span-lite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/span-lite/package.nix b/pkgs/by-name/sp/span-lite/package.nix
index 51c42aea259e..50a8d2c906af 100644
--- a/pkgs/by-name/sp/span-lite/package.nix
+++ b/pkgs/by-name/sp/span-lite/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++20-like span for C++98, C++11 and later in a single-file header-only library";
     homepage = "https://github.com/nonstd-lite/span-lite";
-    license = lib.licenses.bsd1;
+    license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ icewind1991 ];
     platforms = lib.platforms.all;
   };
