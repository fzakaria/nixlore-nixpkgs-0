From: =?utf-8?q?R=C3=A9mi_Dupr=C3=A9?= <remi@dupre.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dstask: add remidupre to maintainers
Date: Wed, 11 Mar 2026 10:07:06 +0000
Message-ID: <498792.patch.0f2be1f70b1f@nixpkgs.nixlore.dev>
In-Reply-To: <498792@nixpkgs.nixlore.dev>
References: <498792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498792/commits/0f2be1f70b1fb91a99fe21b3820a39bbf5c11e16
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstask/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index b808e6e036da..c852bc13cd1c 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -52,6 +52,9 @@ buildGoModule (finalAttrs: {
     description = "Command line todo list with super-reliable git sync";
     homepage = finalAttrs.src.meta.homepage;
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ stianlagstad ];
+    maintainers = with lib.maintainers; [
+      remidupre
+      stianlagstad
+    ];
   };
 })
