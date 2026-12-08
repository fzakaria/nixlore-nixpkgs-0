From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: 2026-11-30 -> 2026-12-07
Date: Tue, 08 Dec 2026 22:51:28 +0000
Message-ID: <599619.patch.6f1b920031fa@nixpkgs.nixlore.dev>
In-Reply-To: <599619@nixpkgs.nixlore.dev>
References: <599619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599619/commits/6f1b920031fa9a5d658baa2930feb7d1f294c7bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
