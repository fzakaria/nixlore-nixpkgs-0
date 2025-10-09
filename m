From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bili-live-tool: 0.3.9 -> 0.3.10
Date: Thu, 09 Oct 2025 20:53:44 +0000
Message-ID: <450443.patch.b9a6ef5fca05@nixpkgs.nixlore.dev>
In-Reply-To: <450443@nixpkgs.nixlore.dev>
References: <450443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450443/commits/b9a6ef5fca05376f32fa6ffc946b6d756f5e2210
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bili-live-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bili-live-tool/package.nix b/pkgs/by-name/bi/bili-live-tool/package.nix
index 4e00973669dd..ae6d25d74d2d 100644
--- a/pkgs/by-name/bi/bili-live-tool/package.nix
+++ b/pkgs/by-name/bi/bili-live-tool/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.3.9";
+  version = "0.3.10";
 in
 python3Packages.buildPythonApplication {
   pname = "bili-live-tool";
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication {
     owner = "chenxi-Eumenides";
     repo = "bilibili_live_tool";
     tag = "v${version}";
-    hash = "sha256-gNzR9cDy4sixQOSWAXeX5qOoGkaFOjBU//+iHvG0lG8=";
+    hash = "sha256-0VqNGw3SUCPqJocHh5u6r0isj1Rg+guP2x/LsWqH4Ug=";
   };
 
   postPatch = ''
