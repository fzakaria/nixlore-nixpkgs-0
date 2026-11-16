From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gomuks-web: add logn to maintainers
Date: Mon, 16 Nov 2026 20:32:55 +0000
Message-ID: <589161.patch.ee3d7231a84b@nixpkgs.nixlore.dev>
In-Reply-To: <589161@nixpkgs.nixlore.dev>
References: <589161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589161/commits/ee3d7231a84bfa3cf6b15b0d14292b28f17c5b0c
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 57b36291a053..d09909256887 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -83,7 +83,10 @@ buildGoModule (finalAttrs: {
     description = "Matrix client written in Go";
     homepage = "https://github.com/tulir/gomuks";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.zaphyra ];
+    maintainers = with lib.maintainers; [
+      zaphyra
+      logn
+    ];
     platforms = lib.platforms.unix;
   };
 })
