From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgdog: 0.1.65 -> 0.1.66
Date: Fri, 20 Nov 2026 11:24:18 +0000
Message-ID: <590820.patch.bae111d332a9@nixpkgs.nixlore.dev>
In-Reply-To: <590820@nixpkgs.nixlore.dev>
References: <590820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590820/commits/bae111d332a90435c663ac362a749992dcf4b9b9
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgdog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index ce14ec313eda..e6702292a1c5 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -22,16 +22,16 @@ let
 in
 rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "pgdog";
-  version = "0.1.65";
+  version = "0.1.66";
 
   src = fetchFromGitHub {
     owner = "pgdogdev";
     repo = "pgdog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/R5g0UenVd+CBXjnkkWiF6pHRxYKTtG6QakH0tgA/vM=";
+    hash = "sha256-O9nIoKGKwYnbLLg4Ms6EDdopyrzwoFdm2s/ujDWm+U4=";
   };
 
-  cargoHash = "sha256-oKJmgx6FeIxn5z/W6gfl0RKXfMZiRUd2A4cpSEnFeDU=";
+  cargoHash = "sha256-gRMbEVQg/GpA6Pjjdo+hDKRnfX5yBMukr5wc++mM5HY=";
 
   # Hardcoded paths for C compiler and linker
   postPatch = ''
