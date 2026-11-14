From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] rhine: fix license
Date: Sat, 14 Nov 2026 01:42:48 +0000
Message-ID: <587931.patch.a0c112ba2b6e@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/a0c112ba2b6e67cb332727c60929b3105060ea52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://codeberg.org/Sivecano/rhine/src/tag/0.4.1/LICENSE
---
 pkgs/by-name/rh/rhine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
index de9f0cf0631e..128799a9a052 100644
--- a/pkgs/by-name/rh/rhine/package.nix
+++ b/pkgs/by-name/rh/rhine/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       atemu
     ];
     license = with lib.licenses; [
-      gpl3Only
+      agpl3Only
     ];
     mainProgram = "rhine";
   };
