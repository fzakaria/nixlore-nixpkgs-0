From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-12-23 -> 0-unstable-2025-12-29
Date: Mon, 29 Dec 2025 23:31:05 +0000
Message-ID: <475174.patch.c2c70fc7b655@nixpkgs.nixlore.dev>
In-Reply-To: <475174@nixpkgs.nixlore.dev>
References: <475174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475174/commits/c2c70fc7b6555fc0cfa7b40e98149090ad59489b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 8ed8fee1bdbe..4a582a1a6055 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-12-23";
+  version = "0-unstable-2025-12-29";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "d54bc052ebe97f8fc494e9fbb47a5d6266d20066";
-    hash = "sha256-HiIHiiP2AzMkUtshFBgZJ+wheOO0L+eOn44+C7xzYxA=";
+    rev = "53afc6aefb7b7f777c7b708098e7dbf83bd3797a";
+    hash = "sha256-I79MLfT9rCJK7LOfJNN23wM9/lJsVL+fw3hBUPykIxM=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
