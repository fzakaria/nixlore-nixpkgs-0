From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ycmd: remove pybind11, as it is bundled with src
Date: Fri, 07 Nov 2025 02:36:00 +0000
Message-ID: <459340.patch.11e6cfbb33a8@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340/commits/11e6cfbb33a890770430abbd5d6ec3df42f55c7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycmd/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
index 3b2b06cbefaa..33ddbdcad837 100644
--- a/pkgs/by-name/yc/ycmd/package.nix
+++ b/pkgs/by-name/yc/ycmd/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation {
     ++ [
       jedi
       jedi-language-server
-      pybind11
     ];
 
   buildPhase = ''
