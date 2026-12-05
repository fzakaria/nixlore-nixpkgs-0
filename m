From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: 2026-11-23 -> 2026-11-30
Date: Sat, 05 Dec 2026 21:57:31 +0000
Message-ID: <598116.patch.c7d2f3988b21@nixpkgs.nixlore.dev>
In-Reply-To: <598116@nixpkgs.nixlore.dev>
References: <598116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598116/commits/c7d2f3988b21b3610fb9b2604d0fad3dc68f5453
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/rust-lang/rust-analyzer/releases/2026-11-30
---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index 0a95a994dee6..87bf7440a2d3 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -15,15 +15,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-analyzer-unwrapped";
-  version = "2026-11-23";
+  version = "2026-11-30";
 
-  cargoHash = "sha256-cHPXHEzpv7/2FvXBpqGeOU2KGVrDLJl/Jp1TO/dgcKw=";
+  cargoHash = "sha256-g8f03wFX0mO3viuk/9E1VzsY9MqhtXkFlx5kvJZdxcU=";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = finalAttrs.version;
-    hash = "sha256-hZfnhkmliBbx1rw19SpSMNXJ+BxdhAeYy2L3/Iz33q4=";
+    hash = "sha256-KE1qmB81n6AhfKj6s+ARLYb2W51zkoe9eNCqB/orgso=";
   };
 
   cargoBuildFlags = [
