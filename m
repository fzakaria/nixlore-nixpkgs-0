From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jshon: fix license
Date: Mon, 07 Dec 2026 20:05:47 +0000
Message-ID: <598904.patch.ff4e322fa49e@nixpkgs.nixlore.dev>
In-Reply-To: <598904@nixpkgs.nixlore.dev>
References: <598904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598904/commits/ff4e322fa49ea392a33a32ba11b139e4894259b2
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jshon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jshon/package.nix b/pkgs/by-name/js/jshon/package.nix
index f45b5b9660f6..9f8039f4dce1 100644
--- a/pkgs/by-name/js/jshon/package.nix
+++ b/pkgs/by-name/js/jshon/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/keenerd/jshon";
     description = "JSON parser designed for maximum convenience within the shell";
     mainProgram = "jshon";
-    license = lib.licenses.free;
+    license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ rushmorem ];
   };
