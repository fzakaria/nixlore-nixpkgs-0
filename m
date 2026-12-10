From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] turbo-unwrapped: 2.11.13 -> 2.11.14
Date: Thu, 10 Dec 2026 17:36:39 +0000
Message-ID: <600436.patch.9206b0d72d91@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/9206b0d72d9177fa3f55938379faf00aa0ad4a98
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 1e048c1f0ab8..f0023f77b1dd 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -17,7 +17,7 @@
 }:
 let
   pname = "turbo-unwrapped";
-  version = "2.11.13";
+  version = "2.11.14";
 
   ghostty-src = fetchFromGitHub {
     owner = "ghostty-org";
@@ -33,10 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "vercel";
     repo = "turborepo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OoQfMDSp1EE9J2M9Yel1FsXuQwxTLFqR02NQQ6PkYF4=";
+    hash = "sha256-RuDgSFgTS4Ahi4MRQX5802HWHDHaAlZajxyMlgvw+tw=";
   };
 
-  cargoHash = "sha256-SxMcMDWrIqwVFJWTXCFVYlKmtm8kQMtCq3BNpEI4wxE=";
+  cargoHash = "sha256-9chjITucKCVIY+WFDOwKKSbsaZFRyGvZ4EoYYvzX7xI=";
 
   nativeBuildInputs = [
     capnproto
