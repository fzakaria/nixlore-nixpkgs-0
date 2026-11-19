From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.lua-resty-openssl: 1.9.0-1 -> 1.10.0-1
Date: Thu, 19 Nov 2026 09:36:31 +0000
Message-ID: <590302.patch.84a19225ccbf@nixpkgs.nixlore.dev>
In-Reply-To: <590302@nixpkgs.nixlore.dev>
References: <590302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590302/commits/84a19225ccbfebdc497e5cf2bb7b79e35629d328
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 60d7ffe5134e..8484ec4fbc19 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2595,17 +2595,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lua-resty-openssl";
-      version = "1.9.0-1";
+      version = "1.10.0-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lua-resty-openssl-1.9.0-1.rockspec";
-          sha256 = "0sjxc1h1ys148h6al6jrh40yj0si68a8hka1y7616i5ljm9kbwya";
+          url = "mirror://luarocks/lua-resty-openssl-1.10.0-1.rockspec";
+          sha256 = "160zgcjvchn805n8nrdr1a7nlxgp9pb4y7fvi8320byydd4ipdk1";
         }).outPath;
       src = fetchFromGitHub {
         owner = "fffonion";
         repo = "lua-resty-openssl";
-        tag = "1.9.0";
-        hash = "sha256-zMJw0lHbiPaTRh4zMw6Hwo5EMEwznQtTWEUfCaNy+lk=";
+        tag = "1.10.0";
+        hash = "sha256-mW00UE0M23nZ34Q9zp+XxH6O+BegWQ/xquUs846zzOw=";
       };
 
       meta = {
