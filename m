From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teleport_18: 18.10.0 -> 18.11.10
Date: Thu, 10 Dec 2026 21:41:26 +0000
Message-ID: <600511.patch.c52113d7d7bf@nixpkgs.nixlore.dev>
In-Reply-To: <600511@nixpkgs.nixlore.dev>
References: <600511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600511/commits/c52113d7d7bf492acd0c83af44c85a705b74f84d
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gravitational/teleport/blob/branch/v18/CHANGELOG.md
Diff: https://github.com/gravitational/teleport/compare/v18.10.0...v18.11.10
---
 pkgs/by-name/te/teleport_18/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
index 5093fc9450d7..05b52d7d3655 100644
--- a/pkgs/by-name/te/teleport_18/package.nix
+++ b/pkgs/by-name/te/teleport_18/package.nix
@@ -7,11 +7,11 @@
 }:
 
 buildTeleport {
-  version = "18.10.0";
-  hash = "sha256-df2VEtMTsnB72WIQj7iButC3b/U7tpv2e6dQEZm5zVA=";
-  vendorHash = "sha256-5uTZuWOSgL4319iUg8QuIqY4rACr4xBUHzdLXyG6Xo0=";
-  pnpmHash = "sha256-Fvp2ROOcr7g0yqjQheiLTaBEMysmyLLyzir6pYh09SQ=";
-  cargoHash = "sha256-cjks+Gv4CdlqWaJFFeyFsIuc3KsE7A/1MEDQB36pTkk=";
+  version = "18.11.10";
+  hash = "sha256-FNRICnGsmNrDoVUnRlpF+ccm81v/gYzpPaOGP2WnPDM=";
+  vendorHash = "sha256-ZAhKa9ipbWZGDBKsqWuK42bFBJucP82mXYahIO+bz4I=";
+  pnpmHash = "sha256-Mk49jHFKGTZIjRkXIPD78Fym081A23lVDsnSQbtktEQ=";
+  cargoHash = "sha256-LDcGziWtPAw5arqoVV3NWnt++7OpZBa9NGKhvWAaf4s=";
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_122;
   # Go is pinned for github.com/charlievieth/strcase, which panics at
