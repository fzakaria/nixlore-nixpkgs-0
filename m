From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustical: 0.19.1 -> 0.20.1
Date: Tue, 24 Nov 2026 18:08:08 +0000
Message-ID: <592664.patch.6ebc3a304a15@nixpkgs.nixlore.dev>
In-Reply-To: <592664@nixpkgs.nixlore.dev>
References: <592664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592664/commits/6ebc3a304a153e2c773a6ca0e52e8498ca6b3f5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
index 18d8c4afb37e..6edf2040a853 100644
--- a/pkgs/by-name/ru/rustical/package.nix
+++ b/pkgs/by-name/ru/rustical/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustical";
-  version = "0.19.1";
+  version = "0.20.1";
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "lennart-k";
     repo = "rustical";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dFGol0iXK84j4/3avefdbpq2IdAfgl+piJCNYvikxAM=";
+    hash = "sha256-mnpaY7r6A4RAfb1jkltR4eZu7H8i03jWgLFUVzpqDvU=";
   };
 
-  cargoHash = "sha256-4SzRE1gjbH4kdjMUpdJUNgqn/PL41oWPl/nOhZoWYJQ=";
+  cargoHash = "sha256-iWuICvdT2gM8xp5MH/jRDMNbge64qW8hLekR6onjh7s=";
 
   nativeBuildInputs = [ pkg-config ];
 
