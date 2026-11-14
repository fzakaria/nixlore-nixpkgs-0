From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgdog: 0.1.64 -> 0.1.65
Date: Sat, 14 Nov 2026 09:16:56 +0000
Message-ID: <588037.patch.44c4c57bd9b5@nixpkgs.nixlore.dev>
In-Reply-To: <588037@nixpkgs.nixlore.dev>
References: <588037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588037/commits/44c4c57bd9b59748ff1f3b2e3a425a37285982f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgdog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index 17bfe022a968..ce14ec313eda 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -22,16 +22,16 @@ let
 in
 rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "pgdog";
-  version = "0.1.64";
+  version = "0.1.65";
 
   src = fetchFromGitHub {
     owner = "pgdogdev";
     repo = "pgdog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8jk7kBGiYsqVeMXpnLjUX9NM0C940QeNL+ePZ3rR9pg=";
+    hash = "sha256-/R5g0UenVd+CBXjnkkWiF6pHRxYKTtG6QakH0tgA/vM=";
   };
 
-  cargoHash = "sha256-b/pIyN/Dp3xZQfO1GA31c6xmgxS/BopwHQcY3FxMaPo=";
+  cargoHash = "sha256-oKJmgx6FeIxn5z/W6gfl0RKXfMZiRUd2A4cpSEnFeDU=";
 
   # Hardcoded paths for C compiler and linker
   postPatch = ''
