From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snipes: use --replace-fail
Date: Sat, 05 Dec 2026 13:18:11 +0000
Message-ID: <597921.patch.bfab66ac0965@nixpkgs.nixlore.dev>
In-Reply-To: <597921@nixpkgs.nixlore.dev>
References: <597921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597921/commits/bfab66ac0965cea652e09a9d4f6ba32f90d44285
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sn/snipes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snipes/package.nix b/pkgs/by-name/sn/snipes/package.nix
index 1f1f2217068f..8c3431dbb518 100644
--- a/pkgs/by-name/sn/snipes/package.nix
+++ b/pkgs/by-name/sn/snipes/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substitute config-sample.h config.h \
-      --replace SnipesConsole.ttf $out/share/snipes/SnipesConsole.ttf
+      --replace-fail SnipesConsole.ttf $out/share/snipes/SnipesConsole.ttf
   '';
 
   enableParallelBuilding = true;
