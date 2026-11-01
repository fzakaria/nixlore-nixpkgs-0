From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.easy-floorplan: 3.1.0 -> 3.2.0
Date: Sun, 01 Nov 2026 13:06:25 +0000
Message-ID: <581746.patch.30ca3cdd0adf@nixpkgs.nixlore.dev>
In-Reply-To: <581746@nixpkgs.nixlore.dev>
References: <581746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581746/commits/30ca3cdd0adf634b9eea2b438038c52177b85e63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/easy-floorplan/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
index 8c4d11b071cd..c09397dbabec 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "easy-floorplan";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "nicosandller";
     repo = "easy-floorplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PavhBlVsuCL1cG2zVhiWKUmmsCbj9nEvXXXX8ehlL64=";
+    hash = "sha256-Rx7FiIufLGE5zRZFoCQPQByYzs4LvH6XZSKlMlsxlZ0=";
   };
 
   npmDepsHash = "sha256-hY9YRAac/gr2iOQD5ionYKh1mCh4tgXGIpXjFPjcHeE=";
