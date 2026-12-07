From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elan: 4.4.0 -> 4.5.0
Date: Mon, 07 Dec 2026 21:50:07 +0000
Message-ID: <598951.patch.6789d3a93940@nixpkgs.nixlore.dev>
In-Reply-To: <598951@nixpkgs.nixlore.dev>
References: <598951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598951/commits/6789d3a93940e228f5d235a98dc24afc68d2a3be
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/leanprover/elan/blob/v4.5.0/CHANGELOG.md

Assisted-by: Claude Code
---
 pkgs/by-name/el/elan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/elan/package.nix b/pkgs/by-name/el/elan/package.nix
index ba794b522b5b..6dc221cf094c 100644
--- a/pkgs/by-name/el/elan/package.nix
+++ b/pkgs/by-name/el/elan/package.nix
@@ -18,16 +18,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "elan";
-  version = "4.4.0";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "elan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PvxX6Ob+MLFVZYuDM1cPSDOVKyDXN0mPHJicdu3KhHM=";
+    hash = "sha256-NlFy+Xjabi9MTN7EMQKYf8dqLj2nLajv0+kMXY0sraI=";
   };
 
-  cargoHash = "sha256-n831U4SwgeZqc3GQvpsuHrnPMwIYdDvGg2aR6PclDC8=";
+  cargoHash = "sha256-/x4giXlTCQg4gRZAMyfdQq+pcHmeBW5qq3gk//jwRXk=";
 
   nativeBuildInputs = [
     pkg-config
