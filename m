From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] librewolf-bin-unwrapped: 154.0-2 -> 155.0-1
Date: Mon, 07 Sep 2026 10:26:19 +0000
Message-ID: <560828.patch.4aa0ae9858f1@nixpkgs.nixlore.dev>
In-Reply-To: <560828@nixpkgs.nixlore.dev>
References: <560828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560828/commits/4aa0ae9858f16ffee9561c4140f555105cdb8772
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 125b9c9b29d5870ab05595f7e0ef079f6dab1cfe)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index e6e69af03db0..03257de0f292 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "154.0-2";
+  version = "155.0-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-uJs6+QdLmpUShD3rLMLGM7nuJ5zv5FudqNQdsPN3vFo=";
-        aarch64-linux = "sha256-aZ03NALjjOexc0cnP3amdc7Pu11p9CNfTWdpD+yxG5A=";
+        x86_64-linux = "sha256-18RcWxgz9yzUl6kaMUpGXOwtNnE/Y/iEdC0RZffaDN0=";
+        aarch64-linux = "sha256-3M+TjAir29waGPhT7Ka3h7+WYaX4CyclI5WGLlqcFpY=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
