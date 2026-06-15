From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] typst: add faukah to maintainers
Date: Mon, 15 Jun 2026 18:03:27 +0000
Message-ID: <532044.patch.d58d5d573ef5@nixpkgs.nixlore.dev>
In-Reply-To: <532044@nixpkgs.nixlore.dev>
References: <532044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532044/commits/d58d5d573ef5499de2c0c0b8d317c78aed1e38c4
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index 6a3a102e978e..cf1ddda744d4 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -83,6 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       kanashimia
       RossSmyth
+      faukah
     ];
   };
 })
