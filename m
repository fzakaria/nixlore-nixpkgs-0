From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] putzen: 3.3.2 -> 3.3.3
Date: Wed, 22 Jul 2026 12:25:29 +0000
Message-ID: <544531.patch.f8300dea9489@nixpkgs.nixlore.dev>
In-Reply-To: <544531@nixpkgs.nixlore.dev>
References: <544531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544531/commits/f8300dea948997b06fbb10b300e4af08d87c737a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/putzen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/putzen/package.nix b/pkgs/by-name/pu/putzen/package.nix
index 45b0110038e4..b6e347e1f644 100644
--- a/pkgs/by-name/pu/putzen/package.nix
+++ b/pkgs/by-name/pu/putzen/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "putzen";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "sassman";
     repo = "putzen-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OYWsylJo7odN0BCUbM2hrrsiRbvMIapYeSBwCfY0srk=";
+    hash = "sha256-lxMePdG8R8JHI1Rn7RkrSZK2Od/AGjsQNr9DxFbjR6U=";
   };
 
-  cargoHash = "sha256-RqTBJCCJnvqujknJp7tK4oXMfBir9McfLaA5dtgYU90=";
+  cargoHash = "sha256-kp1p2JxcQnLfRA4utiKm7uWjZ1RbbV1uGDf6jO5GCQg=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
