From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx.rustscheds: 1.1.0 -> 1.1.1
Date: Fri, 15 May 2026 13:11:56 +0000
Message-ID: <520437.patch.291bc9457b3c@nixpkgs.nixlore.dev>
In-Reply-To: <520437@nixpkgs.nixlore.dev>
References: <520437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520437/commits/291bc9457b3c069f57f38f959003afb45ca95103
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index b866310550b4..42d8e672d7e0 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -14,16 +14,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx_rustscheds";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kPOAiy2siIKZ6/zz43qPW7bp27T98MOhwmZMxpVpito=";
+    hash = "sha256-/EE1+mlbCQmeLqhbHM+k1JwrRw1Z1mOZmq/ffR1l4bg=";
   };
 
-  cargoHash = "sha256-nXiprz5ryGJeTy9nnKaLSKE0FSl17YE88xFt9bUTTL8=";
+  cargoHash = "sha256-1alU6Hl7wHM69JK1ZRWzhT843ROs0WhkBUuDDweZSvk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -86,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "scx_chaos"
     "scx_cosmos"
     "scx_flash"
+    "scx_flow"
     "scx_lavd"
     "scx_layered"
     "scx_mitosis"
@@ -95,7 +96,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "scx_rustland"
     "scx_rusty"
     "scx_tickless"
-    "scx_wd40"
   ];
 
   meta = {
