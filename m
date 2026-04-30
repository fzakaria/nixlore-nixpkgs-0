From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glauth: fix meta.changelog
Date: Thu, 30 Apr 2026 18:02:21 +0000
Message-ID: <515119.patch.e63ce9ebe2ec@nixpkgs.nixlore.dev>
In-Reply-To: <515119@nixpkgs.nixlore.dev>
References: <515119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515119/commits/e63ce9ebe2eca270958f724982054f5492d55b87
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref. https://github.com/NixOS/nixpkgs/issues/514132.
---
 pkgs/by-name/gl/glauth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glauth/package.nix b/pkgs/by-name/gl/glauth/package.nix
index f78d7c78483c..1b53399e46e3 100644
--- a/pkgs/by-name/gl/glauth/package.nix
+++ b/pkgs/by-name/gl/glauth/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Lightweight LDAP server for development, home use, or CI";
     homepage = "https://github.com/glauth/glauth";
-    changelog = "https://github.com/glauth/glauth/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/glauth/glauth/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       bjornfor
