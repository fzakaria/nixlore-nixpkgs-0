From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dust: 1.2.7 -> 1.2.8
Date: Wed, 25 Nov 2026 19:27:42 +0000
Message-ID: <593241.patch.a3a170af1369@nixpkgs.nixlore.dev>
In-Reply-To: <593241@nixpkgs.nixlore.dev>
References: <593241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593241/commits/a3a170af13695a0c5b828b64ad1b4fa7b5729ff9
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bootandy/dust/releases/tag/v1.2.8
Diff: https://github.com/bootandy/dust/compare/v1.2.7...v1.2.8
---
 pkgs/by-name/du/dust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index e6cc9e6670bf..782de81223ac 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -12,13 +12,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Since then, `dust` has been freed up, allowing this package to take that attribute.
   # However in order for tools like `nix-env` to detect package updates, keep `du-dust` for pname.
   pname = "du-dust";
-  version = "1.2.7";
+  version = "1.2.8";
 
   src = fetchFromGitHub {
     owner = "bootandy";
     repo = "dust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N4kv1ThLG7ILdiEG4/9035e2GvjNh4aSxoX0MWQsw3c=";
+    hash = "sha256-xwhC4Aly1Lnsu5T6NZV7Rbe8JWPRj429ynC7HiTteFE=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-NkYOELZvqTzDZaawex7/WHFHdaE1rV16Ws5R41A0B8w=";
+  cargoHash = "sha256-5mv4fVf0b6hraVaUe1pCobXk1yQu8Gy+GW/uVm85TCo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
