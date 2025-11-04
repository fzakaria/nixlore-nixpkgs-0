From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lwc: add liberodark to maintainers
Date: Tue, 04 Nov 2025 10:55:21 +0000
Message-ID: <458423.patch.1cba181c01d2@nixpkgs.nixlore.dev>
In-Reply-To: <458423@nixpkgs.nixlore.dev>
References: <458423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458423/commits/1cba181c01d27e96c31c5c7437956f81e7c568ea
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lw/lwc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lw/lwc/package.nix b/pkgs/by-name/lw/lwc/package.nix
index 9018058a0e60..454060ef61f1 100644
--- a/pkgs/by-name/lw/lwc/package.nix
+++ b/pkgs/by-name/lw/lwc/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Live-updating version of the UNIX wc command";
     homepage = "https://github.com/timdp/lwc";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ liberodark ];
     license = lib.licenses.mit;
     mainProgram = "lwc";
   };
