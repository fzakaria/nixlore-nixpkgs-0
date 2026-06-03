From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-mla: 0-unstable-2026-03-31 -> 0-unstable-2026-04-29
Date: Wed, 03 Jun 2026 09:09:47 +0000
Message-ID: <527487.patch.ad0dfd673b78@nixpkgs.nixlore.dev>
In-Reply-To: <527487@nixpkgs.nixlore.dev>
References: <527487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527487/commits/ad0dfd673b78423761da4be3875471b39c9ee4af
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flash-mla/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flash-mla/default.nix b/pkgs/development/python-modules/flash-mla/default.nix
index e301ce5b1454..34533a683320 100644
--- a/pkgs/development/python-modules/flash-mla/default.nix
+++ b/pkgs/development/python-modules/flash-mla/default.nix
@@ -28,17 +28,18 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flash-mla";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-29";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deepseek-ai";
     repo = "FlashMLA";
-    rev = "71c737929f2567bd0a094ae140f8f60f390b1232";
+    rev = "9241ae3ef9bac614dd25e45e507e089f888280e0";
     # Using the cutlass git subodules is necessary to get cutlass/util/command_line.h which is not
     # shipped in cudaPackages.cutlass
     fetchSubmodules = true;
-    hash = "sha256-d8Hh+1QFwD6cl9fE8/XSYdWiJJjY9bSRk5h4N2sEV2U=";
+    hash = "sha256-rHHoDGEbBIvLRT0ZYOWQHrqyPBWtCpmF/AIcqFieomE=";
   };
 
   patches = [
