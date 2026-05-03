From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frp: add self as maintainer
Date: Sun, 03 May 2026 13:14:01 +0000
Message-ID: <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
In-Reply-To: <516105@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105/commits/d8123742614a8a56dfe2d7cca4af27e190a9ab8a
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
index 7766e6ce5ca6..25b5cde69a00 100644
--- a/pkgs/by-name/fr/frp/package.nix
+++ b/pkgs/by-name/fr/frp/package.nix
@@ -47,5 +47,6 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/fatedier/frp";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ epireyn ];
   };
 })
