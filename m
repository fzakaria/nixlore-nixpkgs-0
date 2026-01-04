From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneko: fix build by disabling -Wincompatible-pointer-types
Date: Sun, 04 Jan 2026 08:53:48 +0000
Message-ID: <476800.patch.3b284ab94d6d@nixpkgs.nixlore.dev>
In-Reply-To: <476800@nixpkgs.nixlore.dev>
References: <476800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476800/commits/3b284ab94d6d9f215eeb19c297bbc45127f2024d
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneko/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/oneko/package.nix b/pkgs/by-name/on/oneko/package.nix
index 050bc76770c4..524fdbfde59b 100644
--- a/pkgs/by-name/on/oneko/package.nix
+++ b/pkgs/by-name/on/oneko/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     "-Wno-implicit-function-declaration"
     "-Wno-endif-labels"
     "-Wno-implicit-int"
+    "-Wno-incompatible-pointer-types"
   ];
 
   installTargets = [
