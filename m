From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocrs: 0.12.2 -> 0.14.0
Date: Tue, 10 Nov 2026 01:43:13 +0000
Message-ID: <585840.patch.813976e76a69@nixpkgs.nixlore.dev>
In-Reply-To: <585840@nixpkgs.nixlore.dev>
References: <585840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585840/commits/813976e76a6907f8b16a05b85921597a5e398cb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocrs/package.nix b/pkgs/by-name/oc/ocrs/package.nix
index 28f4b0b4a56c..868f15e5637d 100644
--- a/pkgs/by-name/oc/ocrs/package.nix
+++ b/pkgs/by-name/oc/ocrs/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ocrs";
-  version = "0.12.2";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "robertknight";
     repo = "ocrs";
     tag = "ocrs-v${finalAttrs.version}";
-    hash = "sha256-OJnWFM6EfpcPI2QwdjiNqS1JzfwxvE4YhSyR0ZHpYg4=";
+    hash = "sha256-ZThOqEyuCH+E2U+2OOOC2Ib2jQK7wgIOFnqN/cpcQ/U=";
   };
 
-  cargoHash = "sha256-3p9kFdzv1N+fyTavzu09pyarn5WtMu0IoWNzzm2IalU=";
+  cargoHash = "sha256-q0FRXAMpvqYrR3JDYgH/Gwcr2osz4SxRSWRUP5tLlp0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
