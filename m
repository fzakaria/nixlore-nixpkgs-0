From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktailctl: 0.22.2 -> 0.22.3
Date: Fri, 16 Oct 2026 00:22:26 +0000
Message-ID: <574649.patch.ad6eb3d1f89b@nixpkgs.nixlore.dev>
In-Reply-To: <574649@nixpkgs.nixlore.dev>
References: <574649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574649/commits/ad6eb3d1f89b118a8ec3ffb39f9bdcb76e263b19
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/f-koehler/KTailctl/compare/v0.22.2...v0.22.3

Changelog: https://github.com/f-koehler/KTailctl/releases/tag/v0.22.3
---
 pkgs/by-name/kt/ktailctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kt/ktailctl/package.nix b/pkgs/by-name/kt/ktailctl/package.nix
index 666d96a8cbfc..6ff81955c950 100644
--- a/pkgs/by-name/kt/ktailctl/package.nix
+++ b/pkgs/by-name/kt/ktailctl/package.nix
@@ -11,13 +11,13 @@
 }:
 
 let
-  version = "0.22.2";
+  version = "0.22.3";
 
   src = fetchFromGitHub {
     owner = "f-koehler";
     repo = "KTailctl";
     tag = "v${version}";
-    hash = "sha256-FcWhetRUlIxZ3tdDyklxZ1ctQhE7IZao91xP0V3rjYA=";
+    hash = "sha256-HroxzuXBws4Hr5Q0381gf56alm+g50xJiLGcAsO8inY=";
   };
 
   goDeps =
@@ -25,7 +25,7 @@ let
       pname = "ktailctl-go-wrapper";
       inherit src version;
       modRoot = "src/tailscale/wrapper";
-      vendorHash = "sha256-Skuff6OoeYHg8TxJAPuFNzN5G3tS21QBAc5WSEB3jk0=";
+      vendorHash = "sha256-QaKaYdPuKxb75lFpnR5RqzrgJaWSCmiFUnKDz64TsaI=";
     }).goModules;
 in
 stdenv.mkDerivation {
