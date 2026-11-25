From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemat: 0.5.14 -> 0.5.16
Date: Wed, 25 Nov 2026 08:49:24 +0000
Message-ID: <592933.patch.aca83c6cf53f@nixpkgs.nixlore.dev>
In-Reply-To: <592933@nixpkgs.nixlore.dev>
References: <592933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592933/commits/aca83c6cf53f1a839854c6c2378cde82f8785b18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/schemat/package.nix b/pkgs/by-name/sc/schemat/package.nix
index 5c80e3c16393..a4d939f0530a 100644
--- a/pkgs/by-name/sc/schemat/package.nix
+++ b/pkgs/by-name/sc/schemat/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "schemat";
-  version = "0.5.14";
+  version = "0.5.16";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "schemat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DxRm9lfBMw6yj4eU2SW5WUnNZ7BNUHgfQx0xXWr0XwA=";
+    hash = "sha256-YGPDpjgZPdOkesf0IhxqqzjDRILn9FV+0wOtt/ZlxUM=";
   };
 
-  cargoHash = "sha256-x2QOt/rsFcRz1nNle+qcxOx1UN7fzXhohQ6cpWJMvcw=";
+  cargoHash = "sha256-iw8IIftMMisnkE8ayyWEJiClOzZ9ZxnJYcYU+zxX+bM=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
