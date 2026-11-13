From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twm: 0.13.0 -> 0.13.1
Date: Fri, 13 Nov 2026 21:17:10 +0000
Message-ID: <587841.patch.5e068b984bac@nixpkgs.nixlore.dev>
In-Reply-To: <587841@nixpkgs.nixlore.dev>
References: <587841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587841/commits/5e068b984bac493eaa094be0c9d0debe06cff864
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twm/package.nix b/pkgs/by-name/tw/twm/package.nix
index 3f98c9203fa4..6d18f7a33b4e 100644
--- a/pkgs/by-name/tw/twm/package.nix
+++ b/pkgs/by-name/tw/twm/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "twm";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "vinnymeller";
     repo = "twm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GJTy0uIYALp3tp/ZO+zEQoQk8fF/5R8jbWBy92ID7aU=";
+    hash = "sha256-ZJI1qFWmmZ0OJZN5qc7gpTGnhxrNAp3ZUsjqbWRPM+8=";
   };
 
-  cargoHash = "sha256-ctpYZCVGGrnS7eHeia0NnK1uc0rLi8GpmmBhAIz5WzY=";
+  cargoHash = "sha256-VxVl/Ugcr56IrG+Y+R5PbdGsyHWdya+m/JgAK02CI2U=";
 
   nativeBuildInputs = [
     pkg-config
