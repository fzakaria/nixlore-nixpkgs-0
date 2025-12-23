From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-12-19 -> 0-unstable-2025-12-23
Date: Tue, 23 Dec 2025 22:17:42 +0000
Message-ID: <473689.patch.189a637b00f2@nixpkgs.nixlore.dev>
In-Reply-To: <473689@nixpkgs.nixlore.dev>
References: <473689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473689/commits/189a637b00f2d8e27e5b90c31e94b93066cd50e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 7e5b74980319..8ed8fee1bdbe 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-12-19";
+  version = "0-unstable-2025-12-23";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "25a49727b134418f22cfd0c5cabe22d16b588810";
-    hash = "sha256-PYMEs0hFm7XqEwHO0RMuw9/IZFWc1r8cv4Iu8Na+XVw=";
+    rev = "d54bc052ebe97f8fc494e9fbb47a5d6266d20066";
+    hash = "sha256-HiIHiiP2AzMkUtshFBgZJ+wheOO0L+eOn44+C7xzYxA=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
