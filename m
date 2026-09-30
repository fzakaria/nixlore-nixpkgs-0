From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qir-runner: 0.9.6 -> 0.9.7
Date: Wed, 30 Sep 2026 23:38:54 +0000
Message-ID: <568816.patch.eb1ea83fbd4a@nixpkgs.nixlore.dev>
In-Reply-To: <568816@nixpkgs.nixlore.dev>
References: <568816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568816/commits/eb1ea83fbd4a4350d4d1cc2bcc1a4e0112b3ed02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qir-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qi/qir-runner/package.nix b/pkgs/by-name/qi/qir-runner/package.nix
index 56662a0894fd..2a80cfea29e6 100644
--- a/pkgs/by-name/qi/qir-runner/package.nix
+++ b/pkgs/by-name/qi/qir-runner/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qir-runner";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "qir-alliance";
     repo = "qir-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5RfcHlJvdRjWfG6RbvIeCoMuos7O3Avu44uGcuOcz90=";
+    hash = "sha256-G8jIO5MC0VJu0hAUVV0/YgOdP8G3qNiRB9m6YIDkutg=";
   };
 
   nativeBuildInputs = [ llvmPackages_20.llvm.dev ];
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     llvmPackages_20.llvm
   ];
 
-  cargoHash = "sha256-0CLYpdfu9T6db6tarDF7i5dkIXjSzsmvtN+yuqZvB6s=";
+  cargoHash = "sha256-5hPgDUhPiIrsnGl/HjYJYp/5Ih/2dHg4B+DJ4Ho3uUs=";
 
   meta = {
     description = "QIR bytecode runner to assist with QIR development and validation";
