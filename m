From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.warna: use LuaRocks mirror for rockspec
Date: Mon, 05 Oct 2026 12:00:54 +0000
Message-ID: <570489.patch.5e02b83fb6af@nixpkgs.nixlore.dev>
In-Reply-To: <570489@nixpkgs.nixlore.dev>
References: <570489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570489/commits/5e02b83fb6af65525d77d3a7814ad039b138bed1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 09ffade3a304..1dbcaebd5140 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6821,7 +6821,7 @@ final: prev: {
       version = "0.3.5-2";
       knownRockspec =
         (fetchurl {
-          url = "https://luarocks.org/warna-0.3.5-2.rockspec";
+          url = "mirror://luarocks/warna-0.3.5-2.rockspec";
           sha256 = "0vkkpldgaav9cnx63wal6851rlcq6n93fpv5xpvm9al308q45d0r";
         }).outPath;
       src = fetchFromGitHub {
