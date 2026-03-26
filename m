From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] greetd: correct license
Date: Thu, 26 Mar 2026 20:36:15 +0000
Message-ID: <503844.patch.29b576c757ba@nixpkgs.nixlore.dev>
In-Reply-To: <503844@nixpkgs.nixlore.dev>
References: <503844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503844/commits/29b576c757ba2a7f7591f6179b5c9c6ba0fa3f1c
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~kennylevinsen/greetd/tree/1bf47d7b2029233361be3c772a66384bb54a458d/item/greetd/Cargo.toml#L6
---
 pkgs/by-name/gr/greetd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index 0e13f6b07c9f..c2dfaf7ac8de 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://sr.ht/~kennylevinsen/greetd/";
     mainProgram = "greetd";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
