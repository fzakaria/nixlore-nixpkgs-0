From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua54Packages.xml2lua: update disabled lua versions
Date: Sat, 21 Feb 2026 14:09:59 +0000
Message-ID: <492784.patch.3da47f944196@nixpkgs.nixlore.dev>
In-Reply-To: <492784@nixpkgs.nixlore.dev>
References: <492784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492784/commits/3da47f94419699d90e2ab79ce76e43e4a562930f
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 7c2c4ddbebc1..6aa0dcf40ec2 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5287,6 +5287,7 @@ final: prev: {
       buildLuarocksPackage,
       fetchFromGitHub,
       fetchurl,
+      luaAtLeast,
       luaOlder,
     }:
     buildLuarocksPackage {
@@ -5304,7 +5305,7 @@ final: prev: {
         hash = "sha256-4il5mmRLtuyCJ2Nm1tKv2hXk7rmiq7Fppx9LMbjkne0=";
       };
 
-      disabled = luaOlder "5.1";
+      disabled = luaOlder "5.1" || luaAtLeast "5.5";
 
       meta = {
         homepage = "http://manoelcampos.github.io/xml2lua/";
