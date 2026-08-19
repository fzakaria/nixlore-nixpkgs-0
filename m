From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlogi: 0.6.25 -> 0.7.1
Date: Wed, 19 Aug 2026 09:07:52 +0000
Message-ID: <554233.patch.27fe93039990@nixpkgs.nixlore.dev>
In-Reply-To: <554233@nixpkgs.nixlore.dev>
References: <554233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554233/commits/27fe93039990b41f2fd679d9513065772c04f748
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlogi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 1d3d98309e70..4cd76fb8dddf 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -34,7 +34,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openlogi";
-  version = "0.6.25";
+  version = "0.7.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,10 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AprilNEA";
     repo = "OpenLogi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JziSstP3TdPVuqpZHtStT5fEy431tdFW7nB6bZvMyVA=";
+    hash = "sha256-+LHtffr/m4abosbqh1KCkD5iy/GANLVIMac+lmjJWxc=";
   };
 
-  cargoHash = "sha256-MVmPZ2IDss6+HmHKGdg4Q3g4W/fJgaQRGKoeUKDiEFU=";
+  cargoHash = "sha256-uTIqDu1vIEdULqevEH1QkrkgGkgAhPqp3ecaEcEbXr0=";
 
   postPatch = ''
     grep -q 'gpui-component?rev=${gpuiComponentThemes.rev}' Cargo.lock || {
