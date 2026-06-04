From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luaPackages.vicious: fix version string
Date: Thu, 04 Jun 2026 15:24:48 +0000
Message-ID: <528000.patch.4e9d749b3e25@nixpkgs.nixlore.dev>
In-Reply-To: <528000@nixpkgs.nixlore.dev>
References: <528000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528000/commits/4e9d749b3e25e818f4f7d8873ecbe7561ce47579
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index aabb32a7f311..59ef98f45882 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6366,7 +6366,7 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "vicious";
-      version = "2.7.1-3";
+      version = "2.7.1-4";
       knownRockspec =
         (fetchurl {
           url = "mirror://luarocks/vicious-2.7.1-4.rockspec";
