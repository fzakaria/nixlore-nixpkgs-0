From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] geogebra: add maintainer iedame
Date: Fri, 17 Oct 2025 06:12:13 +0000
Message-ID: <452834.patch.c6042c0b9d74@nixpkgs.nixlore.dev>
In-Reply-To: <452834@nixpkgs.nixlore.dev>
References: <452834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452834/commits/c6042c0b9d74b31932b68355ca8a30637518c4fc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geogebra/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index af4dec8c0c3d..00e8f159e7f5 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -48,6 +48,7 @@ let
     maintainers = with maintainers; [
       sikmir
       soupglasses
+      iedame
     ];
     license = with licenses; [
       gpl3
