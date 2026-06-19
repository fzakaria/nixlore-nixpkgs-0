From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] luaPackages.kulala-nvim: 6.14.0-1 -> 6.15.3-1
Date: Fri, 19 Jun 2026 21:26:41 +0000
Message-ID: <533436.patch.ebb9bb13d3dd@nixpkgs.nixlore.dev>
In-Reply-To: <533436@nixpkgs.nixlore.dev>
References: <533436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533436/commits/ebb9bb13d3dd285d5d306da0cad01129ae9bc65f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index fd4c1995f5dc..ab89601fa0c3 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1322,22 +1322,22 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "kulala.nvim";
-      version = "6.14.0-1";
+      version = "6.15.3-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/kulala.nvim-6.14.0-1.rockspec";
-          sha256 = "05nj8yy1cqs2ybpx53zg06a4cisz5xwp8nir6p1vamnmmsj8xq06";
+          url = "mirror://luarocks/kulala.nvim-6.15.3-1.rockspec";
+          sha256 = "00ghq3ph0vykphhiilj2k8643hdm5glz3h9iwpnsbahpgwpwppzy";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/mistweaverco/kulala.nvim/archive/v6.14.0.zip";
-        sha256 = "1y8bbc3v9508pg500gx5vip5pd416zx4kkmsqfjjcnq86x8wsl7q";
+        url = "https://github.com/mistweaverco/kulala.nvim/archive/v6.15.3.zip";
+        sha256 = "1friyckh8bxsixsql1r3h1ljfr3a13w061hnw5z7rj92inyx5536";
       };
 
       disabled = luaOlder "5.1";
       propagatedBuildInputs = [ tree-sitter-kulala_http ];
 
       meta = {
-        homepage = "https://kulala.app/usage";
+        homepage = "https://kulala.app";
         license = lib.licenses.mit;
         description = "A fully-featured 🤏 HTTP/GraphQL/gRPC/Websocket-client 🐼 interface 🖥️ for Neovim ❤️, that supports the Jetbrains .http spec (with full scripting support).";
       };
