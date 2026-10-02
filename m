From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luaPackages.fzf-lua: 0.0.2711-1 -> 0.0.2714-1
Date: Fri, 02 Oct 2026 04:14:37 +0000
Message-ID: <569283.patch.8d44b1596136@nixpkgs.nixlore.dev>
In-Reply-To: <569283@nixpkgs.nixlore.dev>
References: <569283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569283/commits/8d44b15961367b3f5c0a09c388f3e9b703112f9f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 05ce3beb6c51..6917fb5451b2 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1140,15 +1140,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "fzf-lua";
-      version = "0.0.2711-1";
+      version = "0.0.2714-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/fzf-lua-0.0.2711-1.rockspec";
-          sha256 = "0wvhwis8i5a0jx3y3icjzfgha22yvwvggas8mkdhv9q74gd2pip7";
+          url = "mirror://luarocks/fzf-lua-0.0.2714-1.rockspec";
+          sha256 = "12n50papw242f4wih2fndxg9wbxcl6zbxf92sqknz48b3h76yvc5";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/ibhagwan/fzf-lua/archive/ed0e0ead1789ee349cbf025900931fb402b1e05e.zip";
-        sha256 = "13c4csfvkpicyjr69cbh46klz8bf6bjsk5ad4ljh2ic86m0y475n";
+        url = "https://github.com/ibhagwan/fzf-lua/archive/d9725e6446b82ed38186686fe9d4f9826a98c269.zip";
+        sha256 = "1qc0wvsgzpdp1n65g9dbygd9pb288dq1a50g0r4450ayrdafsapb";
       };
 
       disabled = luaOlder "5.1";
