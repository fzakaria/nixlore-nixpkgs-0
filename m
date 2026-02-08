From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_111: 1.11.8 -> 1.11.9
Date: Sun, 08 Feb 2026 17:45:23 +0000
Message-ID: <488402.patch.4a687cabf9c8@nixpkgs.nixlore.dev>
In-Reply-To: <488402@nixpkgs.nixlore.dev>
References: <488402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488402/commits/4a687cabf9c889f7d25c002e2265003e57107a99
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 03d2e87f47c3..32772cef03be 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -76,8 +76,8 @@ in
   julia_111 = wrapJulia (
     callPackage
       (import ./generic.nix {
-        version = "1.11.8";
-        hash = "sha256-ACblvJzyoRlzaWMZL/1ieF4izdNuhCvYgxvPrtCyJBo=";
+        version = "1.11.9";
+        hash = "sha256-SX5jIfJfxQQfP2P5sCGtglFn+GZlOIyHgnQ3qrr8GSI=";
       })
       {
         stdenv = gcc14Stdenv;
