From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.libluv: 1.52.1-0 -> 1.53.0-0
Date: Thu, 01 Oct 2026 07:54:23 +0000
Message-ID: <568924.patch.071d619895d2@nixpkgs.nixlore.dev>
In-Reply-To: <568924@nixpkgs.nixlore.dev>
References: <568924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568924/commits/071d619895d2a129b1063629350453e383b4cdb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/luv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/luv/default.nix b/pkgs/development/lua-modules/luv/default.nix
index 674380893251..ba7582745f3a 100644
--- a/pkgs/development/lua-modules/luv/default.nix
+++ b/pkgs/development/lua-modules/luv/default.nix
@@ -13,7 +13,7 @@
 
 buildLuarocksPackage rec {
   pname = "luv";
-  version = "1.52.1-0";
+  version = "1.53.0-0";
 
   src = fetchFromGitHub {
     owner = "luvit";
@@ -21,7 +21,7 @@ buildLuarocksPackage rec {
     rev = version;
     # Need deps/lua-compat-5.3 only
     fetchSubmodules = true;
-    hash = "sha256-mU+Gvlpvp6iZE5IpXfTr+21QQ34vZk+tYhnr0b891qg=";
+    hash = "sha256-2jDdLcfscHx0K9cTJPQHnv8t1SCXLGzmTtCnubVemmM=";
   };
 
   # to make sure we dont use bundled deps
