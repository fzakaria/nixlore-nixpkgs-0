From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmp: adopt
Date: Mon, 20 Jul 2026 18:41:58 +0000
Message-ID: <543935.patch.e4289e41dd4c@nixpkgs.nixlore.dev>
In-Reply-To: <543935@nixpkgs.nixlore.dev>
References: <543935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543935/commits/e4289e41dd4c3c5daeec7c6ec3835c74bd74d208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 407fc9195a801d497c1261a8a0a9035096c319c0)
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
