From: "Matt" <mattdef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/by-name/ru/rustrland/package.nix
Date: Wed, 13 Aug 2025 22:17:33 +0000
Message-ID: <433510.patch.2d40694c4285@nixpkgs.nixlore.dev>
In-Reply-To: <433510@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510/commits/2d40694c42851ea0398b81b9dae1126e65cab884
X-GitHub-Login: mattdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/ru/rustrland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
index 908c6f1d71c9..3cd12789d1dd 100644
--- a/pkgs/by-name/ru/rustrland/package.nix
+++ b/pkgs/by-name/ru/rustrland/package.nix
@@ -36,4 +36,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
-}
+})
