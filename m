From: "encode42" <me@encode42.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] modrinth-app,modrinth-app-unwrapped: add encode42 as maintainer
Date: Sun, 01 Feb 2026 20:33:26 +0000
Message-ID: <486021.patch.83c6ab78ac25@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/83c6ab78ac25055d9dca175c25006b25c210a55c
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed827a0d5b0a1f0461eefe3cdbc5ce994b6e0e7e)
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index f81de2faec95..8c568942f67d 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -163,6 +163,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       getchoo
       hythera
+      encode42
     ];
     mainProgram = "ModrinthApp";
     platforms = with lib; platforms.linux ++ platforms.darwin;
