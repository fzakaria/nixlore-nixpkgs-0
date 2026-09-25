From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libmpc: adopt
Date: Fri, 25 Sep 2026 18:06:22 +0000
Message-ID: <566920.patch.3df71c0f48a4@nixpkgs.nixlore.dev>
In-Reply-To: <566920@nixpkgs.nixlore.dev>
References: <566920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566920/commits/3df71c0f48a46a50ac5bc02bf4aee82300dd1416
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit daa56924a964cc9ed839fdccd2c58258b8b7b1fd)
---
 pkgs/by-name/li/libmpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmpc/package.nix b/pkgs/by-name/li/libmpc/package.nix
index 0e42f376c497..de407e1c4dab 100644
--- a/pkgs/by-name/li/libmpc/package.nix
+++ b/pkgs/by-name/li/libmpc/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
 
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
