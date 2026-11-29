From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] muon: 0.7.0 -> 0.7.1
Date: Sun, 29 Nov 2026 07:47:44 +0000
Message-ID: <594934.patch.190e95543ae5@nixpkgs.nixlore.dev>
In-Reply-To: <594934@nixpkgs.nixlore.dev>
References: <594934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594934/commits/190e95543ae5ffc0e8912eae9a903acf08e17124
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index 2e3bf83b0682..11b389cfeb70 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -26,7 +26,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "muon" + lib.optionalString embedSamurai "-embedded-samurai";
-  version = "0.7.0";
+  version = "0.7.1";
 
   srcs = builtins.attrValues (lib.filterAttrs (_: v: v.use or true) finalAttrs.passthru.srcsAttrs);
 
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "~lattis";
       repo = "muon";
       tag = finalAttrs.version;
-      hash = "sha256-OJvduSTJSSVWMynDP2DnMMqEirQjsvTIGXNYatGHdd4=";
+      hash = "sha256-ZW0X24psjOfRfoC/ZlHr9pGFjK8LGEWgNrkjs+fnG0A=";
     };
     meson-docs = fetchFromGitHub {
       name = "meson-docs";
