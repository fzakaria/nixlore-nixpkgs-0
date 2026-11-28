From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pure-prompt: remove euxane from its maintainers
Date: Sat, 28 Nov 2026 21:08:02 +0000
Message-ID: <594717.patch.87c8a7cfaeb8@nixpkgs.nixlore.dev>
In-Reply-To: <594717@nixpkgs.nixlore.dev>
References: <594717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594717/commits/87c8a7cfaeb802e85507671e6e23cc0e8a405c7c
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pure-prompt/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pu/pure-prompt/package.nix b/pkgs/by-name/pu/pure-prompt/package.nix
index 29bfb9d0b67a..42bbfa6cfa73 100644
--- a/pkgs/by-name/pu/pure-prompt/package.nix
+++ b/pkgs/by-name/pu/pure-prompt/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      euxane
       pablovsky
     ];
   };
