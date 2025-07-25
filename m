From: =?utf-8?q?Alexander_Lagerstr=C3=B6m?= <edika32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feishin: 0.19.0 -> 0.20.0
Date: Fri, 25 Jul 2025 11:08:24 +0000
Message-ID: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
In-Reply-To: <428283@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283/commits/5a6811ccfe7bb5a9f3083be5aea48af94fc38051
X-GitHub-Login: lagerstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 8d3556b22d45..ed2611135822 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  electron_36,
+  electron_37,
   typescript,
   nodejs,
   pnpm,
@@ -13,23 +13,23 @@
   ...
 }:
 let
-  electron = electron_36;
+  electron = electron_37;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "feishin";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2Jry/wulzkS1P4tughDlH5klqNngPNmFuC5Nqe9sakM=";
+    hash = "sha256-+pBN23IKdUVBlfm6Sydg78RYFSfzwX/Sc86FWjB0Nzg=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 1;
-    hash = "sha256-4cbrK+3nFD2NgoaGoAQdQ0+/07WiUiFUAyJFOsge8X8=";
+    hash = "sha256-toVWebJoh2PB4mWTulEs1iVrzEtnWtbBd6Ga2uTxU8k=";
   };
 
   nativeBuildInputs = [
