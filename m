From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pa-notify: 1.5.0 -> 1.6.1
Date: Thu, 19 Nov 2026 21:31:54 +0000
Message-ID: <590614.patch.e192c8e6b143@nixpkgs.nixlore.dev>
In-Reply-To: <590614@nixpkgs.nixlore.dev>
References: <590614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590614/commits/e192c8e6b143d96149eeb8f8402d732a119029ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pa-notify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
index c996fd76530c..f01d07992623 100644
--- a/pkgs/by-name/pa/pa-notify/package.nix
+++ b/pkgs/by-name/pa/pa-notify/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pa-notify";
-  version = "1.5.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "ikrivosheev";
     repo = "pa-notify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-356qwSxxxAUNJajsVjH3zqGAZQwMOcoLPSKPZdsCmBM=";
+    hash = "sha256-8wWRW92UyYQOHlE8WK6NR6xQ6qtrwPIakr0Df+dvzm0=";
   };
 
   nativeBuildInputs = [
