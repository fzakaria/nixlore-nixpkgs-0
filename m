From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: add ToasterUwU as maintainer
Date: Mon, 02 Feb 2026 09:55:38 +0000
Message-ID: <486218.patch.11b3ca9c0f10@nixpkgs.nixlore.dev>
In-Reply-To: <486218@nixpkgs.nixlore.dev>
References: <486218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486218/commits/11b3ca9c0f103feb072cda36a3b9ba042aff836d
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supersonic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 454106b06ba2..b6cd18631ba8 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -104,6 +104,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       zane
       sochotnicky
+      toasteruwu
     ];
   };
 }
