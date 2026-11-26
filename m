From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: 2026.5 -> 2026.6
Date: Thu, 26 Nov 2026 13:23:15 +0000
Message-ID: <593628.patch.81564980fe83@nixpkgs.nixlore.dev>
In-Reply-To: <593628@nixpkgs.nixlore.dev>
References: <593628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593628/commits/81564980fe83d154a0214a67b1186b3c7bf45a68
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fff0cbd3bf337e878f23de41b89d56cef7fb3b42)
---
 pkgs/by-name/mu/mullvad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index 1cae1a69faa8..ca987c6307fb 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mullvad";
-  version = "2026.5";
+  version = "2026.6";
 
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "mullvadvpn-app";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-ZhXOzoAPIftwvdMskwC0kbwfjPTK3b+0pP9ZI/rNn4E=";
+    hash = "sha256-bnyzuYfD4G55BSVGbNYI6NrJK24L2t2pG6p7nLqfonc=";
   };
 
   cargoHash = "sha256-qOBCfswWGwP7pWvd0ZAKTX7kYSJTMeJ5z1jHYjHyWZs=";
