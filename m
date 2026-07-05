From: "Markus Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmapi: add wamserma to maintainers
Date: Sun, 05 Jul 2026 08:30:55 +0000
Message-ID: <538605.patch.474395571466@nixpkgs.nixlore.dev>
In-Reply-To: <538605@nixpkgs.nixlore.dev>
References: <538605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538605/commits/4743955714667ee563bd1b5cf86fec0548c0e335
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb6701387038bae58d90d02cfb3238413f66f758)
---
 pkgs/by-name/rm/rmapi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmapi/package.nix b/pkgs/by-name/rm/rmapi/package.nix
index 75f5c7e36699..615a5f5f0bdc 100644
--- a/pkgs/by-name/rm/rmapi/package.nix
+++ b/pkgs/by-name/rm/rmapi/package.nix
@@ -24,7 +24,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ddvk/rmapi";
     changelog = "https://github.com/ddvk/rmapi/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.nickhu ];
+    maintainers = with lib.maintainers; [
+      nickhu
+      wamserma
+    ];
     mainProgram = "rmapi";
   };
 })
