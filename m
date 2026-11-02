From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dust: 1.2.6 -> 1.2.7
Date: Mon, 02 Nov 2026 03:13:47 +0000
Message-ID: <582070.patch.ecf4d85b34ad@nixpkgs.nixlore.dev>
In-Reply-To: <582070@nixpkgs.nixlore.dev>
References: <582070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582070/commits/ecf4d85b34ad89c0bd277b3f6a2544b6cf6d339e
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bootandy/dust/compare/v1.2.6...v1.2.7
Changelog: https://github.com/bootandy/dust/releases/tag/v1.2.7

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index 63fc5dddf7f8..e6cc9e6670bf 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -12,13 +12,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Since then, `dust` has been freed up, allowing this package to take that attribute.
   # However in order for tools like `nix-env` to detect package updates, keep `du-dust` for pname.
   pname = "du-dust";
-  version = "1.2.6";
+  version = "1.2.7";
 
   src = fetchFromGitHub {
     owner = "bootandy";
     repo = "dust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BHlasERvwS/mr6EUfgItvrL/oozFta4/XwwI3hYyMGo=";
+    hash = "sha256-N4kv1ThLG7ILdiEG4/9035e2GvjNh4aSxoX0MWQsw3c=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-oIR10K/vn9sexW+m9vOuGJDqXRk2gjB0WoPj71cT+eg=";
+  cargoHash = "sha256-NkYOELZvqTzDZaawex7/WHFHdaE1rV16Ws5R41A0B8w=";
 
   nativeBuildInputs = [ installShellFiles ];
 
