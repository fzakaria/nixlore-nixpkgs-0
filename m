From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] rust-analyzer-unwrapped: 2026-11-30 -> 2026-12-07
Date: Wed, 09 Dec 2026 16:42:44 +0000
Message-ID: <599916.patch.25d0b8a54007@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/25d0b8a54007412c97c707c8428653d684b4f9df
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/rust-lang/rust-analyzer/releases/2026-12-07
---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index 87bf7440a2d3..66e4f33c4b65 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -15,15 +15,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-analyzer-unwrapped";
-  version = "2026-11-30";
+  version = "2026-12-07";
 
-  cargoHash = "sha256-g8f03wFX0mO3viuk/9E1VzsY9MqhtXkFlx5kvJZdxcU=";
+  cargoHash = "sha256-fNsGx1llOkvN7ojjNwoCSpCTDGt0zr3JGYUZEETQrZk=";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = finalAttrs.version;
-    hash = "sha256-KE1qmB81n6AhfKj6s+ARLYb2W51zkoe9eNCqB/orgso=";
+    hash = "sha256-fNGYi66o5X8i9zzaIiTPjlUW5mekpgVaQsP/JjhEMxU=";
   };
 
   cargoBuildFlags = [
