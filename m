From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstar: 2026.11.15 -> 2026.11.29
Date: Mon, 30 Nov 2026 19:03:18 +0000
Message-ID: <595729.patch.7442a4f8026d@nixpkgs.nixlore.dev>
In-Reply-To: <595729@nixpkgs.nixlore.dev>
References: <595729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595729/commits/7442a4f8026dea97f960e63d607b9ba8910cdb01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index c52db757a96c..c1c4ee1b1316 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -27,7 +27,7 @@ let
 in
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "fstar";
-  version = "2026.11.15";
+  version = "2026.11.29";
 
   # The custom installPhase installs everything into $out.
   outputs = [ "out" ];
@@ -36,7 +36,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     owner = "FStarLang";
     repo = "FStar";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2+Gvr4QRXaGc57Vmx3zxadp0inV8HGZ9J8Ijv7pTyeU=";
+    hash = "sha256-5jLyvPo7XVxoX2RKH0/6i6ey7y4NU2erZoBU8h+Ovsg=";
   };
 
   nativeBuildInputs = [
