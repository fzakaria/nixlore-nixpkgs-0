From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] libtree: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:51 +0000
Message-ID: <498095.patch.86d250434790@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/86d2504347903693787ec1a57efe9efcb1ac6d9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtree/package.nix b/pkgs/by-name/li/libtree/package.nix
index 6ad5681d5ddf..0f180a66e848 100644
--- a/pkgs/by-name/li/libtree/package.nix
+++ b/pkgs/by-name/li/libtree/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       version = finalAttrs.version;
     };
     checkCoreUtils =
-      runCommand "${finalAttrs.pname}-ls-test"
+      runCommand "libtree-ls-test"
         {
           nativeBuildInputs = [
             finalAttrs.finalPackage
