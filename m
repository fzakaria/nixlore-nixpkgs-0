From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lua-resty-openssl: 1.10.0-1 -> 1.10.1-1
Date: Thu, 10 Dec 2026 10:07:30 +0000
Message-ID: <600264.patch.d46fd8461278@nixpkgs.nixlore.dev>
In-Reply-To: <600264@nixpkgs.nixlore.dev>
References: <600264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600264/commits/d46fd8461278ca5583ecd151066d83e71c1c86d7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fffonion/lua-resty-openssl/compare/1.10.0...1.10.1
---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 1f28d173afda..d50773c5dcd8 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2595,17 +2595,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lua-resty-openssl";
-      version = "1.10.0-1";
+      version = "1.10.1-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lua-resty-openssl-1.10.0-1.rockspec";
-          sha256 = "160zgcjvchn805n8nrdr1a7nlxgp9pb4y7fvi8320byydd4ipdk1";
+          url = "mirror://luarocks/lua-resty-openssl-1.10.1-1.rockspec";
+          sha256 = "0r1hxvrsznbm3jppy4bgdrfv0p7k5cinbxmq227f0vp60pbx1xi5";
         }).outPath;
       src = fetchFromGitHub {
         owner = "fffonion";
         repo = "lua-resty-openssl";
-        tag = "1.10.0";
-        hash = "sha256-mW00UE0M23nZ34Q9zp+XxH6O+BegWQ/xquUs846zzOw=";
+        tag = "1.10.1";
+        hash = "sha256-5URa5s6M03Qi9V10GpbsgPM/Aduds/qHcSv5f23uZqY=";
       };
 
       meta = {
