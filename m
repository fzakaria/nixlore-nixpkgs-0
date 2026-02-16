From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expect9: add randomizedcoder as maintainer
Date: Mon, 16 Feb 2026 03:59:25 +0000
Message-ID: <490930.patch.ff7632f67cd6@nixpkgs.nixlore.dev>
In-Reply-To: <490930@nixpkgs.nixlore.dev>
References: <490930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490930/commits/ff7632f67cd65078cf1e94cd20916bf38d0a67f2
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/development/tcl-modules/by-name/ex/expect9/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect9/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect9/package.nix
index b0687ea2e241..83aefc2da369 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect9/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect9/package.nix
@@ -370,6 +370,6 @@ tcl-9_0.mkTclDerivation rec {
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.unix;
     mainProgram = "expect";
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    maintainers = with lib.maintainers; [ SuperSandro2000 randomizedcoder ];
   };
 }
