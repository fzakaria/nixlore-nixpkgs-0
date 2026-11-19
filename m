From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.teal-language-server: 0.2.1-1 -> 0.3.0-1
Date: Thu, 19 Nov 2026 09:36:32 +0000
Message-ID: <590302.patch.efd4b2e7db88@nixpkgs.nixlore.dev>
In-Reply-To: <590302@nixpkgs.nixlore.dev>
References: <590302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590302/commits/efd4b2e7db88a23a7deb3cf3fbd4e5e2ebb49835
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8484ec4fbc19..de7a401530a0 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6271,31 +6271,29 @@ final: prev: {
       fetchurl,
       ltreesitter,
       lua-cjson,
-      luafilesystem,
       lusc_luv,
       luv,
       tl,
     }:
     buildLuarocksPackage {
       pname = "teal-language-server";
-      version = "0.2.1-1";
+      version = "0.3.0-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/teal-language-server-0.2.1-1.rockspec";
-          sha256 = "0dfqalvzsmvspmxp54pp9z4icx6k7ah6xz99lrnkhx01f798kf8z";
+          url = "mirror://luarocks/teal-language-server-0.3.0-1.rockspec";
+          sha256 = "04grndx65d0r07m290basw56vn0z98lfb0qkrr77ld0nwb9ph20a";
         }).outPath;
       src = fetchFromGitHub {
         owner = "teal-language";
         repo = "teal-language-server";
-        tag = "0.2.1";
-        hash = "sha256-nrgop5L9RARx64ZbyIWzW3/8n9Vm4YSugLHgOnznVSs=";
+        tag = "0.3.0";
+        hash = "sha256-xv15ljjXQuopZxuLItIQ1g5jVrcu+4lrxbmn9aa3qJk=";
       };
 
       propagatedBuildInputs = [
         argparse
         ltreesitter
         lua-cjson
-        luafilesystem
         lusc_luv
         luv
         tl
