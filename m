From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula-de-esser: 3.3.0 -> 3.4.0
Date: Thu, 26 Nov 2026 16:37:31 +0000
Message-ID: <593709.patch.77f9bf14a705@nixpkgs.nixlore.dev>
In-Reply-To: <593709@nixpkgs.nixlore.dev>
References: <593709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593709/commits/77f9bf14a7054f3473e15bef9d20cd2cdfa50304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nebula-de-esser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nebula-de-esser/package.nix b/pkgs/by-name/ne/nebula-de-esser/package.nix
index 919efe3bfc1a..8602ade993f6 100644
--- a/pkgs/by-name/ne/nebula-de-esser/package.nix
+++ b/pkgs/by-name/ne/nebula-de-esser/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nebula-de-esser";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "subhankardas15071992-cloud";
     repo = "Nebula-De-Esser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vV7Qc5WxGvb6h3o1CXTLYZzpWSc3ASt8cq3opI3qjEg=";
+    hash = "sha256-coIVl6CiyD8klDW45OY5WIoPgZwmmPqAlWUCpmo3xSw=";
   };
 
-  cargoHash = "sha256-swhj9JQsDCFYzB/+qKffcdcIOAZ1HXmrgZ/Iy/rxG1M=";
+  cargoHash = "sha256-59CRnTkUq0wDkcsr/gM4Uu2tZHdEr1cDVLneqprC1Wo=";
 
   __structuredAttrs = true;
 
