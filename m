From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] luaPackages.luaffi-tkl: 1.0.5-2 -> 1.0.5-3
Date: Wed, 14 Oct 2026 19:04:19 +0000
Message-ID: <574101.patch.9f9d00af2a1a@nixpkgs.nixlore.dev>
In-Reply-To: <574101@nixpkgs.nixlore.dev>
References: <574101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574101/commits/9f9d00af2a1a67e20e05586f2bf5c84a96e46da9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 2521c798ada1..c056ba214ae7 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -3426,17 +3426,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "luaffi-tkl";
-      version = "1.0.5-2";
+      version = "1.0.5-3";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/luaffi-tkl-1.0.5-2.rockspec";
-          sha256 = "1b87mqkvw36bxmdj79mqpna8ydwif23cryr574q2c6f07jaqi6jc";
+          url = "mirror://luarocks/luaffi-tkl-1.0.5-3.rockspec";
+          sha256 = "12cvf4dzklh0v3j5a480kzqdlbn6i0nv42b6dkz27xxhy8mdk6fz";
         }).outPath;
       src = fetchFromGitHub {
         owner = "Tekenlight";
         repo = "luaffifb";
-        tag = "v1.0.5-2";
-        hash = "sha256-6XBWjm7sNoN96uv9lC64dlF43QuF9NE2ky0bycxBkHY=";
+        tag = "v1.0.5-3";
+        hash = "sha256-o183qSWCabF0Z5uUwUK6v4hGah7KcNCkBOTN16H2fSI=";
       };
 
       disabled = luaOlder "5.1";
