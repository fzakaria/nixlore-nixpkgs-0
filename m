From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mdbook-cmdrun: 0.6.0-unstable-2024-04-15 -> 0.7.3-unstable-2025-12-22
Date: Tue, 02 Dec 2025 02:23:16 +0000
Message-ID: <467009.patch.bcbe96f8a640@nixpkgs.nixlore.dev>
In-Reply-To: <467009@nixpkgs.nixlore.dev>
References: <467009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467009/commits/bcbe96f8a64090e9d1d0ebf7be7e1f38602a9b3d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This supports mdbook 0.5.
---
 pkgs/by-name/md/mdbook-cmdrun/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-cmdrun/package.nix b/pkgs/by-name/md/mdbook-cmdrun/package.nix
index a82528518412..1d920cbcbb2e 100644
--- a/pkgs/by-name/md/mdbook-cmdrun/package.nix
+++ b/pkgs/by-name/md/mdbook-cmdrun/package.nix
@@ -10,13 +10,14 @@
 
 rustPlatform.buildRustPackage {
   pname = "mdbook-cmdrun";
-  version = "0.6.0-unstable-2024-04-15";
+  version = "0.7.3-unstable-2025-12-22";
 
+  # mdbook 0.5 upgrade: https://github.com/FauconFan/mdbook-cmdrun/pull/23
   src = fetchFromGitHub {
-    owner = "FauconFan";
+    owner = "roberth";
     repo = "mdbook-cmdrun";
-    rev = "d1fef67f100563c2a433b1f5dd5a71810db6b90d";
-    hash = "sha256-Q2h64XCyDxLmmCNC3wTw81pBotaMEUjY5y0Oq6q20cQ=";
+    rev = "3947c797d063352e0f983311c078430215cc1cca";
+    hash = "sha256-0RkyMJ8tsnGcSD0ksGTGAyliH6AihVl0HEesljEmTH8=";
   };
 
   nativeCheckInputs = [
@@ -26,7 +27,7 @@ rustPlatform.buildRustPackage {
     util-linux # used by tests/regression/shell/input.md
   ];
 
-  cargoHash = "sha256-C3Rg+WXHBA7KyUDFdhBz4mOm8CFH/f7UVA8KOLs9ClE=";
+  cargoHash = "sha256-oUlH+z50a1FtzDADXfGKSYjauZGTok0bVMq718HLglY=";
 
   meta = {
     description = "mdbook preprocessor to run arbitrary commands";
