From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octorus: add kangazero as maintainer
Date: Thu, 17 Sep 2026 05:56:32 +0000
Message-ID: <564116.patch.912c7ab0b05c@nixpkgs.nixlore.dev>
In-Reply-To: <564116@nixpkgs.nixlore.dev>
References: <564116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564116/commits/912c7ab0b05c65ab4c020db20d75622d5234b37c
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octorus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/octorus/package.nix b/pkgs/by-name/oc/octorus/package.nix
index 81d409cad6cd..1780b6b2cfe6 100644
--- a/pkgs/by-name/oc/octorus/package.nix
+++ b/pkgs/by-name/oc/octorus/package.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       matthiasbeyer
+      kangazero
     ];
     mainProgram = "or";
   };
