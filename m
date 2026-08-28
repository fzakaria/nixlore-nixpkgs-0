From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-gateway: 3.4.0 -> 3.5.0
Date: Fri, 28 Aug 2026 23:17:25 +0000
Message-ID: <557543.patch.7a1522ed9e2a@nixpkgs.nixlore.dev>
In-Reply-To: <557543@nixpkgs.nixlore.dev>
References: <557543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557543/commits/7a1522ed9e2aa1d6edd1bd907a2d40187b8a5e9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-gateway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-gateway/package.nix b/pkgs/by-name/mc/mcp-gateway/package.nix
index 743ecd3c131a..d99ddaaf2712 100644
--- a/pkgs/by-name/mc/mcp-gateway/package.nix
+++ b/pkgs/by-name/mc/mcp-gateway/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcp-gateway";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "MikkoParkkola";
     repo = "mcp-gateway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-shn2cv463SnegamsMu6NmfylnNaFzGJLoL2H7QhETY8=";
+    hash = "sha256-aR11lOw+4owxL0qUw6o77vIs7lm7O2/DcloFXW17pvo=";
   };
 
-  cargoHash = "sha256-XuOYuYapb2l7RHQIgLDfcDPtSdMDpEgti8Ud5ssuGC8=";
+  cargoHash = "sha256-0H+RJ7iSXfgPedSWgon27KDBUvTsJ0f5ba92Ab0h6vI=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
