From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-pyright: 0-unstable-2026-11-01 -> 0-unstable-2026-12-01
Date: Mon, 07 Dec 2026 09:41:06 +0000
Message-ID: <598683.patch.8f11fe2fa413@nixpkgs.nixlore.dev>
In-Reply-To: <598683@nixpkgs.nixlore.dev>
References: <598683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598683/commits/8f11fe2fa4133e3302ebe5a3fcf6a4e9f60b4438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-pyright/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-pyright/package.nix b/pkgs/by-name/co/coc-pyright/package.nix
index 38116817af78..23123cdaa7f4 100644
--- a/pkgs/by-name/co/coc-pyright/package.nix
+++ b/pkgs/by-name/co/coc-pyright/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage {
   pname = "coc-pyright";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-pyright";
     # No tagged releases, this commit corresponds to the latest release of the package.
-    rev = "692b1e88b6df9de2ee033618414ddc72f3e6855d";
-    hash = "sha256-rquFuEOK4/zx4iAqgVLUcYpnO8GSVr0JJme+I69IRv4=";
+    rev = "9209d32d217fbe6f87ecdc20ece8d5261e0d5353";
+    hash = "sha256-/j6rIBrh/bBXH5l2Ywyw9nlkBsmXbghFD5HXCMrrVIM=";
   };
 
-  npmDepsHash = "sha256-bProL/Mu0D7Pih75Mlko2B+o0RtImVIjd8yWJukOeTs=";
+  npmDepsHash = "sha256-a8j3idca2lY5UAhkv5Hym0s1EDnvp/UBNpH7HSXFGBQ=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
