From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] socklog: switch license to bsd3
Date: Wed, 27 Aug 2025 21:37:11 +0000
Message-ID: <437682.patch.1d7006fe9967@nixpkgs.nixlore.dev>
In-Reply-To: <437682@nixpkgs.nixlore.dev>
References: <437682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437682/commits/1d7006fe99672bac50d1533ccbdfe2b00ed11a7b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/g-pape/socklog/blob/main/package/COPYING
---
 pkgs/by-name/so/socklog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/socklog/package.nix b/pkgs/by-name/so/socklog/package.nix
index dd47ebfd69ce..523a9f03aebf 100644
--- a/pkgs/by-name/so/socklog/package.nix
+++ b/pkgs/by-name/so/socklog/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "System and kernel logging services";
     homepage = "https://smarden.org/socklog/";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ joachifm ];
   };
