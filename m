From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luaPackages.fzf-lua: 0.0.2781-1 -> 0.0.2786-1
Date: Mon, 07 Dec 2026 17:52:24 +0000
Message-ID: <598850.patch.d1b241a3c24b@nixpkgs.nixlore.dev>
In-Reply-To: <598850@nixpkgs.nixlore.dev>
References: <598850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598850/commits/d1b241a3c24b27e4d7a02e28ea630ee0f72621c8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 2e6d8832dd71..97a9ffdda5b2 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1140,15 +1140,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "fzf-lua";
-      version = "0.0.2781-1";
+      version = "0.0.2786-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/fzf-lua-0.0.2781-1.rockspec";
-          sha256 = "19w34667jgyxvb44qnjl2klnhfhv2ksxbsgnrmmwskd1mayns2v3";
+          url = "mirror://luarocks/fzf-lua-0.0.2786-1.rockspec";
+          sha256 = "1l9b90v62vlc78w58vdf9gcz8saxbp6dmp6s8zwwgqlx9p8x8hbz";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/ibhagwan/fzf-lua/archive/a8312697c30b4d3b110fa3dc56e3699107aed9a0.zip";
-        sha256 = "0bhbn7z1g0vjp57j98b3jkc002cxk28l8dz5cw6jvrr145cvxdcv";
+        url = "https://github.com/ibhagwan/fzf-lua/archive/ab9617d6f61075aec53d648416d61aa9c0b1f8cf.zip";
+        sha256 = "04n5m10nc6xcijpqvr31p5p858wdl2wpa81lq6cy87rmczn6si2i";
       };
 
       disabled = luaOlder "5.1";
