From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/63] cosmic-applibrary: 1.0.0-alpha.7 -> 1.0.0-beta.1
Date: Sun, 07 Sep 2025 14:19:02 +0000
Message-ID: <440950.patch.a60faa5177b0@nixpkgs.nixlore.dev>
In-Reply-To: <440950@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950/commits/a60faa5177b05e55f8ff8b1ec21dea1911522a95
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-applibrary/compare/refs/tags/epoch-1.0.0-alpha.7...epoch-1.0.0-beta.1
---
 pkgs/by-name/co/cosmic-applibrary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
index f28d8ed3b3c3..ce6ab9e9658b 100644
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-applibrary";
-  version = "1.0.0-alpha.7";
+  version = "1.0.0-beta.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-applibrary";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-2rGw4Jmr2rL9X1URA5wVPIZocuroS8yaQs42sJqiTbw=";
+    hash = "sha256-ka5idl8msH0gzh+In9Sd7rGzBE8ZLaa1y09c7AtqXEk=";
   };
 
-  cargoHash = "sha256-+nkXcbAPcIkg+p4ct/E0bm5O0n1MGN43AaWPjw13t9s=";
+  cargoHash = "sha256-f5uMgscentTlcPXFSan1kKcKh1nk88/3kQPTSuc0wz4=";
 
   nativeBuildInputs = [
     just
