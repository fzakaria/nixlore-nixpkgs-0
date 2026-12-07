From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luaPackages.lua-resty-session: 4.3.0-1 -> 4.5.0-1
Date: Mon, 07 Dec 2026 17:52:26 +0000
Message-ID: <598850.patch.557f43e4d253@nixpkgs.nixlore.dev>
In-Reply-To: <598850@nixpkgs.nixlore.dev>
References: <598850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598850/commits/557f43e4d25312dc51242256e6bd8a54cee9863d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 496a1d21d6cc..1f28d173afda 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2629,17 +2629,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lua-resty-session";
-      version = "4.3.0-1";
+      version = "4.5.0-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lua-resty-session-4.3.0-1.rockspec";
-          sha256 = "073whf5xc2bpigdnisq2w5lg6zqrd86xb44ncpim1ccq231cp2h7";
+          url = "mirror://luarocks/lua-resty-session-4.5.0-1.rockspec";
+          sha256 = "1bb9ij6qgwmymiiydj43nsn2x35hchhi1n801wc4ncaxiyv5fhda";
         }).outPath;
       src = fetchFromGitHub {
         owner = "bungle";
         repo = "lua-resty-session";
-        tag = "v4.3.0";
-        hash = "sha256-TnOTsr0ouMWuzePMpG77Km6ToP+CLlBF63+M8EDRWaE=";
+        tag = "v4.5.0";
+        hash = "sha256-nmPMpmFYE+H3FssRHFan25fKAomM/KSHno6fmrzi+XA=";
       };
 
       disabled = luaOlder "5.1";
