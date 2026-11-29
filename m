From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0.1.6-unstable-2026-11-13 -> 0.1.6-unstable-2026-11-25
Date: Sun, 29 Nov 2026 06:04:38 +0000
Message-ID: <594905.patch.00cf0b16a7c4@nixpkgs.nixlore.dev>
In-Reply-To: <594905@nixpkgs.nixlore.dev>
References: <594905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594905/commits/00cf0b16a7c4c5aeb964e8699354a22f03f168c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index f30a4e9d30e8..bd7174e83624 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -7,20 +7,20 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "nufmt";
-  version = "0.1.6-unstable-2026-11-13";
+  version = "0.1.6-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "13f2f8c3873ae73ba7e95e5e8fd4bdac6c019f5f";
-    hash = "sha256-q4rzrcjJnRq5cgpfZp1Ld6lr52TR7OMD0vB3zlJBekc=";
+    rev = "330ff3cf2a052036028080d60ed96ea12a13c046";
+    hash = "sha256-ScAWEUe773Sb8aftDgBmyE1zHZlE8l7OQ40ancTE5rg=";
   };
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
   ];
 
-  cargoHash = "sha256-MU33Z9Ekp0U1cyEHVu5DyKO3KShJlQuhSg/aisGxlYE=";
+  cargoHash = "sha256-sQoridy1d6jEGUN7IJB2OSojwRlIaWp+QyB13I1tcMQ=";
 
   # NOTE: Patch follows similar intention upstream https://github.com/nushell/nufmt/commit/074930a23bc89a5f720a0d46ac2853f3153817c2
   postPatch = ''
