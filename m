From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.17.0-dev.1 -> 0.17.0-dev.2
Date: Thu, 07 Aug 2025 00:38:25 +0000
Message-ID: <431634.patch.b03d6023c692@nixpkgs.nixlore.dev>
In-Reply-To: <431634@nixpkgs.nixlore.dev>
References: <431634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431634/commits/b03d6023c6921bc19902c5ac8ea2733228b75630
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/uiua-lang/uiua/blob/refs/tags/0.17.0-dev.2/changelog.md
Diff: https://github.com/uiua-lang/uiua/compare/0.17.0-dev.1...0.17.0-dev.2
---
 pkgs/by-name/ui/uiua/package.nix  | 2 +-
 pkgs/by-name/ui/uiua/unstable.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 70a7de5e5ac0..1c40d2b0e89a 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runCommand "uiua-test-run" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
       ''
         uiua init
-        diff -U3 --color=auto <(uiua run main.ua) <(echo '"Hello, World!"')
+        diff -U3 --color=auto <(uiua run main.ua 2>&1) <(echo '"Hello, World!"')
         touch $out
       '';
 
diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index f43652f62b4f..846d1f944500 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,7 +1,7 @@
 rec {
-  version = "0.17.0-dev.1";
+  version = "0.17.0-dev.2";
   tag = version;
-  hash = "sha256-Tsj0De4qdV8R4XVP5Oihk7HlgG4EysfQ9aUo0MZO94A=";
-  cargoHash = "sha256-upBPtoivWh07w87jNu5mjS5Yj+slsJtAIMAOjX1MZaM=";
+  hash = "sha256-n6gNlDL5Dcc8d/t9QSi3LPY3wTyvckkDwucnhpcgkCg=";
+  cargoHash = "sha256-VXIU5NMboEl56IUXhEkc2ebbVajkhcE9T+X4uTOh48A=";
   updateScript = ./update-unstable.sh;
 }
