From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! WIP: add pkgsReverseCross
Date: Fri, 02 Oct 2026 16:37:57 +0000
Message-ID: <569501.patch.5ac7e1835772@nixpkgs.nixlore.dev>
In-Reply-To: <569501@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501/commits/5ac7e1835772dbc3a3da7787c239cbab1785a334
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 69abb3c1d0a8..5ad62743561e 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -211,7 +211,7 @@ let
       n: localSystem:
       nixpkgsFun {
         inherit localSystem;
-        crossSystem = stdenv.hostPlatform.system;
+        crossSystem = stdenv.hostPlatform;
       }
     ) lib.systems.examples;
 
