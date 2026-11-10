From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvmetcfg: 0.1.0 -> 0.2.0
Date: Tue, 10 Nov 2026 02:11:48 +0000
Message-ID: <585870.patch.45841b73b420@nixpkgs.nixlore.dev>
In-Reply-To: <585870@nixpkgs.nixlore.dev>
References: <585870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585870/commits/45841b73b4204a97f5face6adcdd517eabeaa446
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vifino/nvmetcfg/compare/v0.1.0...v0.2.0
---
 pkgs/by-name/nv/nvmetcfg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nv/nvmetcfg/package.nix b/pkgs/by-name/nv/nvmetcfg/package.nix
index 4d6cb2a4b636..14027a24e4af 100644
--- a/pkgs/by-name/nv/nvmetcfg/package.nix
+++ b/pkgs/by-name/nv/nvmetcfg/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nvmetcfg";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "vifino";
     repo = "nvmetcfg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LoQTcHM6czzQ5ZwXcklFXf/7WlRsoJTF61UhQ56aleQ=";
+    hash = "sha256-u8V+mhVegv9X7LDRXfC9IVTBLh+96oLRzmsIuTJu6PI=";
   };
 
-  cargoHash = "sha256-c/6tz68ZI42RgD2N4WZI3nzFo2J5gjk8UoPlelQaxIo=";
+  cargoHash = "sha256-h45DRNUw6LfVvEB848oab++r0gP+gzuvneh1XjVtpgM=";
 
   passthru.tests = {
     inherit (nixosTests) nvmetcfg;
