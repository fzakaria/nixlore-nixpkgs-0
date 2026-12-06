From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtop: 0.11.3 -> 0.11.4
Date: Sun, 06 Dec 2026 07:05:05 +0000
Message-ID: <598231.patch.a3e5ad2ad4b2@nixpkgs.nixlore.dev>
In-Reply-To: <598231@nixpkgs.nixlore.dev>
References: <598231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598231/commits/a3e5ad2ad4b2b11d7b03fd9149037259250d6681
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtop/package.nix b/pkgs/by-name/dt/dtop/package.nix
index 8a4d064a04eb..c3b5b6d6abfc 100644
--- a/pkgs/by-name/dt/dtop/package.nix
+++ b/pkgs/by-name/dt/dtop/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dtop";
-  version = "0.11.3";
+  version = "0.11.4";
 
   src = fetchFromGitHub {
     owner = "amir20";
     repo = "dtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xd1w5+gEX9h9trXYR3JzoNrrKisuc3cGTK1Mv5H4ugo=";
+    hash = "sha256-byRWzqKc5Xl9qAicNT/scuqO9WZSV2z+AFW7zsSnQvU=";
   };
 
-  cargoHash = "sha256-4PjSHRvLXkRfJOZXcmCZoZjqU9idefDBexu8czSe6qE=";
+  cargoHash = "sha256-vTT80iBUAFWqyhGj6bsNgNxqA3TS99FueC07fUyps78=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
