From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmp: adopt
Date: Mon, 20 Jul 2026 14:30:19 +0000
Message-ID: <543867.patch.407fc9195a80@nixpkgs.nixlore.dev>
In-Reply-To: <543867@nixpkgs.nixlore.dev>
References: <543867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543867/commits/407fc9195a801d497c1261a8a0a9035096c319c0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/6.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index e55838d4216b..e9ed9207b05d 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -109,7 +109,7 @@ let
       '';
 
       platforms = lib.platforms.all;
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ coolcuber ];
     };
   };
 in
