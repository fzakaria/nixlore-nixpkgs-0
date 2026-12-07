From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luaPackages.lua-resty-openidc: 1.9.3-1 -> 1.9.4-1
Date: Mon, 07 Dec 2026 17:52:25 +0000
Message-ID: <598850.patch.e9cad4f9b955@nixpkgs.nixlore.dev>
In-Reply-To: <598850@nixpkgs.nixlore.dev>
References: <598850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598850/commits/e9cad4f9b95545284a66fd7f09b21b68ffd80916
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 pkgs/development/lua-modules/overrides.nix          |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 97a9ffdda5b2..496a1d21d6cc 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2547,17 +2547,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lua-resty-openidc";
-      version = "1.9.3-1";
+      version = "1.9.4-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lua-resty-openidc-1.9.3-1.rockspec";
-          sha256 = "0kzsf5413lxcm7nkrh2q3hv1sdgcz7s39mv1x8qlypk0fwpmzrl8";
+          url = "mirror://luarocks/lua-resty-openidc-1.9.4-1.rockspec";
+          sha256 = "0pdh8mcvl947phd39ys1n5c6kvq5nmdrxn4arrrlwq8zkgry4xnj";
         }).outPath;
       src = fetchFromGitHub {
         owner = "zmartzone";
         repo = "lua-resty-openidc";
-        tag = "v1.9.3";
-        hash = "sha256-MF+dLbHDC8jdHcDBV9Avzxn78mu0cpHBasg5y9fCBnU=";
+        tag = "v1.9.4";
+        hash = "sha256-w7x+XhrTHVlfRnFF87KPRb9foCsrnKOPOH2RA+PfaMw=";
       };
 
       disabled = luaOlder "5.1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 4c2957c1c69d..b8f4b374c986 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -562,7 +562,7 @@ in
   lua-resty-openidc = prev.lua-resty-openidc.overrideAttrs (old: {
     postConfigure = (old.postConfigure or "") + ''
       substituteInPlace "$rockspecFilename" \
-        --replace-fail 'lua-resty-session == 4.2.0-1' 'lua-resty-session >= 4.2.0, < 5.0'
+        --replace-fail 'lua-resty-session == 4.3.0-1' 'lua-resty-session >= 4.3.0, < 5.0'
     '';
   });
 
