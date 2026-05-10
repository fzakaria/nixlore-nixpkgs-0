From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocrs: 0.12.0 -> 0.12.2
Date: Sun, 10 May 2026 17:49:00 +0000
Message-ID: <518781.patch.5d3d86187f5b@nixpkgs.nixlore.dev>
In-Reply-To: <518781@nixpkgs.nixlore.dev>
References: <518781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518781/commits/5d3d86187f5b03edf5edbd65e662cec7f2e63183
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocrs/package.nix b/pkgs/by-name/oc/ocrs/package.nix
index 0cf5be2214e6..28f4b0b4a56c 100644
--- a/pkgs/by-name/oc/ocrs/package.nix
+++ b/pkgs/by-name/oc/ocrs/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ocrs";
-  version = "0.12.0";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "robertknight";
     repo = "ocrs";
     tag = "ocrs-v${finalAttrs.version}";
-    hash = "sha256-MHtMuUAFxfbbXI7jkS9mHbap9TbSmSilekFnSaI76Ac=";
+    hash = "sha256-OJnWFM6EfpcPI2QwdjiNqS1JzfwxvE4YhSyR0ZHpYg4=";
   };
 
-  cargoHash = "sha256-zYXhXGEWapAsEav3wpc17VWT8glFkys3BERCmhsUkZk=";
+  cargoHash = "sha256-3p9kFdzv1N+fyTavzu09pyarn5WtMu0IoWNzzm2IalU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
