From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapin: 0.1.1 -> 0.1.2
Date: Sat, 21 Nov 2026 21:53:16 +0000
Message-ID: <591489.patch.7c2f54352078@nixpkgs.nixlore.dev>
In-Reply-To: <591489@nixpkgs.nixlore.dev>
References: <591489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591489/commits/7c2f543520783c180b740b0759486aad83eb771b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/ldapin/compare/0.1.1...0.1.2

Changelog: https://github.com/affolter-engineering/ldapin/releases/tag/0.1.2
---
 pkgs/by-name/ld/ldapin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ldapin/package.nix b/pkgs/by-name/ld/ldapin/package.nix
index 0d4225c944d7..716e90ef3020 100644
--- a/pkgs/by-name/ld/ldapin/package.nix
+++ b/pkgs/by-name/ld/ldapin/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ldapin";
-  version = "0.1.1";
+  version = "0.1.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "affolter-engineering";
     repo = "ldapin";
     tag = finalAttrs.version;
-    hash = "sha256-bo0TY9EVIe2etJKeVJBbhYdS7DEe4XgeClkYq8NGDfA=";
+    hash = "sha256-XYuGoF3bqp6e8pBj9Se+8xgoHhrhO5ThAq0WzmpTJfY=";
   };
 
-  cargoHash = "sha256-0wKHutC6ZXPKQT7ucjZSXd6VbrzrzTlXGjI0ll0ZQvU=";
+  cargoHash = "sha256-aVRXceO6t7z4FfHu5L/gl2I+LngmFvuQqW7gLoUs1bA=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
