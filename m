From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zizmor: 1.31.0 -> 1.31.1
Date: Sun, 18 Oct 2026 15:30:01 +0000
Message-ID: <575638.patch.f2b7f6f02e96@nixpkgs.nixlore.dev>
In-Reply-To: <575638@nixpkgs.nixlore.dev>
References: <575638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575638/commits/f2b7f6f02e9628ee71f417981d5156c55c202b5f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd32d475b67a64e84d44be7210662e218a7c702c)
---
 pkgs/by-name/zi/zizmor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 70be96100cf4..7b55b2184d5b 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -11,16 +11,16 @@
 
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zizmor";
-  version = "1.31.0";
+  version = "1.31.1";
 
   src = fetchFromGitHub {
     owner = "zizmorcore";
     repo = "zizmor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4+0Pr1KgRSPV+pGiLQi8SrrWFAnSp6BpAGahnnMYdXg=";
+    hash = "sha256-eoFgGUBA4OjzW9ktCx25Ydg2ckIcBxLerEDRr4IFFfA=";
   };
 
-  cargoHash = "sha256-Tdi0XyQgyL2823OOYqBxSBL00o1iIidmTV8+q+cFI9w=";
+  cargoHash = "sha256-i1tFtUUg7QOgepVjJH+KWtGh/Cw7oiSDQloh+eqc3yk=";
 
   buildInputs = [
     rust-jemalloc-sys
