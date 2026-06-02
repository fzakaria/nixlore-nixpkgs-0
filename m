From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmapi: add boltzmannrain to maintainers
Date: Tue, 02 Jun 2026 08:45:45 +0000
Message-ID: <527052.patch.7b944799c984@nixpkgs.nixlore.dev>
In-Reply-To: <527052@nixpkgs.nixlore.dev>
References: <527052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527052/commits/7b944799c98421b873982b4cc8fb3836447eeeb8
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this package and can help approving version bumps like https://github.com/NixOS/nixpkgs/pull/515009
---
 pkgs/by-name/rm/rmapi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmapi/package.nix b/pkgs/by-name/rm/rmapi/package.nix
index 509c11d6ea86..a797bca9e89c 100644
--- a/pkgs/by-name/rm/rmapi/package.nix
+++ b/pkgs/by-name/rm/rmapi/package.nix
@@ -24,7 +24,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ddvk/rmapi";
     changelog = "https://github.com/ddvk/rmapi/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.nickhu ];
+    maintainers = with lib.maintainers; [
+      nickhu
+      boltzmannrain
+    ];
     mainProgram = "rmapi";
   };
 })
