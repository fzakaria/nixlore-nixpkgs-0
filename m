From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capslock: add sotormd as maintainer
Date: Fri, 11 Sep 2026 02:57:38 +0000
Message-ID: <562099.patch.ca585e9b4b7d@nixpkgs.nixlore.dev>
In-Reply-To: <562099@nixpkgs.nixlore.dev>
References: <562099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562099/commits/ca585e9b4b7d652f8b8730dfacd49287a8c19dbe
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capslock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/capslock/package.nix b/pkgs/by-name/ca/capslock/package.nix
index c74794b83b42..a85c7624c3ea 100644
--- a/pkgs/by-name/ca/capslock/package.nix
+++ b/pkgs/by-name/ca/capslock/package.nix
@@ -31,6 +31,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/google/capslock";
     license = lib.licenses.bsd3;
     mainProgram = "capslock";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sotormd ];
   };
 })
