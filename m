From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foks: 0.1.8 -> 0.1.9
Date: Mon, 24 Aug 2026 05:07:30 +0000
Message-ID: <555954.patch.83b329f826c5@nixpkgs.nixlore.dev>
In-Reply-To: <555954@nixpkgs.nixlore.dev>
References: <555954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555954/commits/83b329f826c543a8f71e179f91033c93e2d06daa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45cec779fb71e524e79abae0ceab612bff05705e)
---
 pkgs/by-name/fo/foks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
index e2fc73f21d2b..104916aeeae0 100644
--- a/pkgs/by-name/fo/foks/package.nix
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -19,7 +19,7 @@ let
 in
 buildGoModule (finalAttrs: {
   inherit pname;
-  version = "0.1.8";
+  version = "0.1.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,10 +28,10 @@ buildGoModule (finalAttrs: {
     owner = "foks-proj";
     repo = "go-foks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JY0ec+LNRQf0S8gTeazvQhvQ7LRM3zz1qvopGPaKM1k=";
+    hash = "sha256-HnxMcYGb0fyGkZd1hRhQvb0eInay+/t8/cgI/SDlR24=";
   };
 
-  vendorHash = "sha256-W0lyLy7k3xin8VSdxNgeh1FpHprOKIDduHIW3Oqk1LY=";
+  vendorHash = "sha256-vI4MzpjCCtNnd0pv3MgDpttslUUk6JU/wcp+QTcZqgw=";
 
   postPatch = ''
     cd ./server/web/templates
