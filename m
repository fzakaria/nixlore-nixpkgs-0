From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.fzf-lua: 0.0.2777-1 -> 0.0.2781-1
Date: Mon, 23 Nov 2026 09:48:42 +0000
Message-ID: <592048.patch.23f986fcfe40@nixpkgs.nixlore.dev>
In-Reply-To: <592048@nixpkgs.nixlore.dev>
References: <592048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592048/commits/23f986fcfe404d4adfac9c73768b76836847fce5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ibhagwan/fzf-lua/compare/82ddfe6efc56480c052fd213e0cbb2f024dfd754...a8312697c30b4d3b110fa3dc56e3699107aed9a0
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index de7a401530a0..2e6d8832dd71 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1140,15 +1140,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "fzf-lua";
-      version = "0.0.2777-1";
+      version = "0.0.2781-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/fzf-lua-0.0.2777-1.rockspec";
-          sha256 = "17h763k2l9hw5wplj0516p0kvgzqagixljh5cii14iqrnccmn8j4";
+          url = "mirror://luarocks/fzf-lua-0.0.2781-1.rockspec";
+          sha256 = "19w34667jgyxvb44qnjl2klnhfhv2ksxbsgnrmmwskd1mayns2v3";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/ibhagwan/fzf-lua/archive/82ddfe6efc56480c052fd213e0cbb2f024dfd754.zip";
-        sha256 = "18mpxziln65lh1xq07gdb0gv33rrzd1996shkf927i1238fdjypm";
+        url = "https://github.com/ibhagwan/fzf-lua/archive/a8312697c30b4d3b110fa3dc56e3699107aed9a0.zip";
+        sha256 = "0bhbn7z1g0vjp57j98b3jkc002cxk28l8dz5cw6jvrr145cvxdcv";
       };
 
       disabled = luaOlder "5.1";
