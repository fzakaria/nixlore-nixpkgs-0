From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] foks: 0.1.7 -> 0.1.8
Date: Mon, 15 Jun 2026 07:20:19 +0000
Message-ID: <531912.patch.3efb545a1a01@nixpkgs.nixlore.dev>
In-Reply-To: <531912@nixpkgs.nixlore.dev>
References: <531912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531912/commits/3efb545a1a011b3fb7204ef5fef51e283a4e356c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nix-update --run "nix-update --version=0.1.8 foks"`

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 870a998b294a8c78514c96c5463c47f51993931d)
---
 pkgs/by-name/fo/foks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
index e0da01bc3184..bfbab868b3d6 100644
--- a/pkgs/by-name/fo/foks/package.nix
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -19,7 +19,7 @@ let
 in
 buildGoModule (finalAttrs: {
   inherit pname;
-  version = "0.1.7";
+  version = "0.1.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,10 +28,10 @@ buildGoModule (finalAttrs: {
     owner = "foks-proj";
     repo = "go-foks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UZ4BZ2/S44hnG+uLHtWR/qqQtr6tbbQbQOgIrN4ciT0=";
+    hash = "sha256-JY0ec+LNRQf0S8gTeazvQhvQ7LRM3zz1qvopGPaKM1k=";
   };
 
-  vendorHash = "sha256-+ysHa5KNhoxtoXPgOWC9ZDJKYqF+84s7oyxRib2S6a8=";
+  vendorHash = "sha256-W0lyLy7k3xin8VSdxNgeh1FpHprOKIDduHIW3Oqk1LY=";
 
   postPatch = ''
     cd ./server/web/templates
