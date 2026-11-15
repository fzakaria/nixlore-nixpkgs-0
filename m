From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia_113-bin: 1.13.3 -> 1.13.4
Date: Sun, 15 Nov 2026 23:22:12 +0000
Message-ID: <588794.patch.80e1e70a4273@nixpkgs.nixlore.dev>
In-Reply-To: <588794@nixpkgs.nixlore.dev>
References: <588794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588794/commits/80e1e70a427353ac0000b8ec18f21e641f588c85
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 0b4bd7270ebd..d0ef3f4d9905 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -66,11 +66,11 @@ in
   );
   julia_113-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
-      version = "1.13.3";
+      version = "1.13.4";
       sha256 = {
-        x86_64-linux = "1r33bkw1657h37nns4d1lk597h6sypi7jxsfa2ivab1k815wnqaw";
-        aarch64-linux = "00yz3lbsz16xzjjh33dcizzvgag3bn9ddbs0pn4q3yvdxqxhbsww";
-        aarch64-darwin = "0r9pmp20lkq8z1z5sw5z65d6d4wrq0gzlhwb7sm95cxw1x2yiw5r";
+        x86_64-linux = "0c21xka08bakf4nhcjagsahlh3js2bbn856laz6wryli7gqmh5ng";
+        aarch64-linux = "1rad4x05xmb6v39fxxail2mxviby4snf9w2zr78fr8a93sslr0fi";
+        aarch64-darwin = "1zm8p63k5s85rh4rcd30hm53cjs89vxfx1x9cakvkbfb7scs2n4f";
       };
     }) { }
   );
