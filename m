From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] runit: add meta.mainProgram
Date: Fri, 22 May 2026 13:44:47 +0000
Message-ID: <523043.patch.22c804c6ad17@nixpkgs.nixlore.dev>
In-Reply-To: <523043@nixpkgs.nixlore.dev>
References: <523043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523043/commits/22c804c6ad177ca309199a6513cfcc4ad29f7eb7
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/runit/package.nix b/pkgs/by-name/ru/runit/package.nix
index 4b7cd61ea04a..94e5346abcd7 100644
--- a/pkgs/by-name/ru/runit/package.nix
+++ b/pkgs/by-name/ru/runit/package.nix
@@ -68,5 +68,6 @@ stdenv.mkDerivation rec {
     homepage = "http://smarden.org/runit";
     maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "runit";
   };
 }
