From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.telescope-nvim: scm-1 -> 0.1.9
Date: Wed, 12 Nov 2025 00:25:53 +0000
Message-ID: <460812.patch.6b7ef80971fa@nixpkgs.nixlore.dev>
In-Reply-To: <460812@nixpkgs.nixlore.dev>
References: <460812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460812/commits/6b7ef80971fa145140f7bcbd3e06ce8bd5787f76
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/lua-modules/generated-packages.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index c59f7408556a..6d2268bd94aa 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4991,25 +4991,25 @@ final: prev: {
       buildLuarocksPackage,
       fetchFromGitHub,
       fetchurl,
-      lua,
+      luaOlder,
       plenary-nvim,
     }:
     buildLuarocksPackage {
       pname = "telescope.nvim";
-      version = "scm-1";
+      version = "0.1.9-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/telescope.nvim-scm-1.rockspec";
-          sha256 = "07mjkv1nv9b3ifxk2bbpbhvp0awblyklyz6aaqw418x4gm4q1g35";
+          url = "mirror://luarocks/telescope.nvim-0.1.9-1.rockspec";
+          sha256 = "sha256-FyphN6M4vOOxsA0Z4GrEGqfdE2EKGLL0LgLoOuzgvc0=";
         }).outPath;
       src = fetchFromGitHub {
         owner = "nvim-telescope";
         repo = "telescope.nvim";
-        rev = "0294ae3eafe662c438addb8692d9c98ef73a983e";
-        hash = "sha256-9u2S9Tn1ZhB6JTm8k34FcFV4ex4FL4eAn5InGrWPgD0=";
+        tag = "v0.1.9";
+        hash = "sha256-xYHyojNJjG/ipt8jKWrTWV3+7Dpx9oNDEleZY7Likdg=";
       };
 
-      disabled = lua.luaversion != "5.1";
+      disabled = luaOlder "5.1";
       propagatedBuildInputs = [ plenary-nvim ];
 
       meta = {
