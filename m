From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: add ToasterUwU as maintainer
Date: Mon, 02 Feb 2026 16:49:14 +0000
Message-ID: <486327.patch.570925e7c2a3@nixpkgs.nixlore.dev>
In-Reply-To: <486327@nixpkgs.nixlore.dev>
References: <486327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486327/commits/570925e7c2a37ebd4bbb7f9a3491dd93ca6f5f85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11b3ca9c0f103feb072cda36a3b9ba042aff836d)
---
 pkgs/by-name/su/supersonic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 26accd4952c7..f1ab00cce808 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -98,6 +98,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       zane
       sochotnicky
+      toasteruwu
     ];
   };
 }
