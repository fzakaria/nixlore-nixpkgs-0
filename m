From: "Joshua Perry" <josh@6bit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edgetx: 2.11.0-rc3 -> 2.11.2
Date: Sat, 26 Jul 2025 21:33:46 +0000
Message-ID: <428712.patch.83bc8f05d912@nixpkgs.nixlore.dev>
In-Reply-To: <428712@nixpkgs.nixlore.dev>
References: <428712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428712/commits/83bc8f05d912e700f94a238ab1a1126b40a581d4
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds pl18u and st16 simulators
---
 pkgs/by-name/ed/edgetx/package.nix | 4 ++--
 pkgs/by-name/ed/edgetx/targets.nix | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 7e3a704eab36..42dd8342713b 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -40,14 +40,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edgetx";
-  version = "2.11.0-rc3";
+  version = "2.11.2";
 
   src = fetchFromGitHub {
     owner = "EdgeTX";
     repo = "edgetx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ipiGkc+R7/itmnRRrlrc4iXn+fLWm4OKc227NfevFhI=";
+    hash = "sha256-F3T1lX0FSSUIQxSlqLQHj7JrfF+20Ndv63zDA0sRzFQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ed/edgetx/targets.nix b/pkgs/by-name/ed/edgetx/targets.nix
index d835799ff0b7..3e988ffb2ce9 100644
--- a/pkgs/by-name/ed/edgetx/targets.nix
+++ b/pkgs/by-name/ed/edgetx/targets.nix
@@ -32,6 +32,8 @@
   "el18"
   "pl18"
   "pl18ev"
+  "pl18u"
+  "st16"
   "x10"
   "x10express"
   "x12s"
