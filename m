From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prjpeppercorn: 1.13 -> 1.15
Date: Mon, 26 Oct 2026 01:25:03 +0000
Message-ID: <579038.patch.c1b6192a3eb1@nixpkgs.nixlore.dev>
In-Reply-To: <579038@nixpkgs.nixlore.dev>
References: <579038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579038/commits/c1b6192a3eb104d73a842a4e98ba7802cab9fd29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prjpeppercorn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prjpeppercorn/package.nix b/pkgs/by-name/pr/prjpeppercorn/package.nix
index b11b6d3600c7..55ce9e4d2181 100644
--- a/pkgs/by-name/pr/prjpeppercorn/package.nix
+++ b/pkgs/by-name/pr/prjpeppercorn/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prjpeppercorn";
-  version = "1.13";
+  version = "1.15";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "prjpeppercorn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vlwb/lWVUUdI95GPE887jque7WmNWtBSxSIRcK6k7cU=";
+    hash = "sha256-nGN0NkUfeV8jzgxd6IdS2RL7RxUEzeovjKUrmpMNIr4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libgm";
