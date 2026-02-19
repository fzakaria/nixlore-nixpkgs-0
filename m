From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaero: set meta.mainProgram
Date: Thu, 19 Feb 2026 23:01:34 +0000
Message-ID: <492292.patch.e15b217f3001@nixpkgs.nixlore.dev>
In-Reply-To: <492292@nixpkgs.nixlore.dev>
References: <492292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492292/commits/e15b217f3001ad31aab78f27e49352f2d0389c1a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jaero/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jaero/package.nix b/pkgs/by-name/ja/jaero/package.nix
index a2945aa3de7b..ce0e678e0e1b 100644
--- a/pkgs/by-name/ja/jaero/package.nix
+++ b/pkgs/by-name/ja/jaero/package.nix
@@ -75,5 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ noderyos ];
+    mainProgram = "JAERO";
   };
 })
