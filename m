From: "Markus Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmapi: add wamserma to maintainers
Date: Fri, 26 Jun 2026 07:11:50 +0000
Message-ID: <535517.patch.fb6701387038@nixpkgs.nixlore.dev>
In-Reply-To: <535517@nixpkgs.nixlore.dev>
References: <535517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535517/commits/fb6701387038bae58d90d02cfb3238413f66f758
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmapi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rm/rmapi/package.nix b/pkgs/by-name/rm/rmapi/package.nix
index 3aeeab18f490..27d86cea7ae8 100644
--- a/pkgs/by-name/rm/rmapi/package.nix
+++ b/pkgs/by-name/rm/rmapi/package.nix
@@ -27,6 +27,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       nickhu
       boltzmannrain
+      wamserma
     ];
     mainProgram = "rmapi";
   };
