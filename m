From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] luaPackages.lua-resty-core: 0.1.32 -> 0.1.34rc3
Date: Wed, 19 Aug 2026 16:27:39 +0000
Message-ID: <554357.patch.69a5f0cfd1f9@nixpkgs.nixlore.dev>
In-Reply-To: <554357@nixpkgs.nixlore.dev>
References: <554357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554357/commits/69a5f0cfd1f92578d7e3d9257724902cfe19e49e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version is the one compatible with nginxModules.lua v0.10.31.
There is no non-rc for 0.1.33 and 0.1.34, even though 0.1.35rc1 is already created
---
 pkgs/top-level/lua-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 873e872640ab..18c083addd28 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -165,13 +165,12 @@ rec {
     { fetchFromGitHub }:
     buildLuaPackage rec {
       pname = "lua-resty-core";
-      version = "0.1.32";
 
       src = fetchFromGitHub {
         owner = "openresty";
         repo = "lua-resty-core";
         rev = "v${version}";
-        sha256 = "sha256-ba/ahIl8BDfyXIbaN6zVCh3UwY6JbAqqZEpXktOfeYo=";
+        sha256 = "sha256-+rtbaHEqKSvaba+zZwRUnUsdu3Jndi8OVGUtFC55Fts=";
       };
 
       propagatedBuildInputs = [ lua-resty-lrucache ];
