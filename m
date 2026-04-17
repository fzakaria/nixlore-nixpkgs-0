From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegli: 0-unstable-2026-03-20 -> 0-unstable-2026-04-13
Date: Fri, 17 Apr 2026 09:38:39 +0000
Message-ID: <510835.patch.98ac9b1e5238@nixpkgs.nixlore.dev>
In-Reply-To: <510835@nixpkgs.nixlore.dev>
References: <510835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510835/commits/98ac9b1e5238823df384a691f4ef3f53ec822636
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpegli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
index 52c8bb62f7d9..33458a90c655 100644
--- a/pkgs/by-name/jp/jpegli/package.nix
+++ b/pkgs/by-name/jp/jpegli/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation {
   pname = "jpegli";
-  version = "0-unstable-2026-03-20";
+  version = "0-unstable-2026-04-13";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "jpegli";
-    rev = "a069db9215c9aab9f3a685d012b55f1c3a85c164";
-    hash = "sha256-YTp69ycZLdZPMZlCsqbmBcao+SX4RW+mY5lOvbogPHA=";
+    rev = "0b846bb0e309b70cf56f64986c4d711c39bfcb49";
+    hash = "sha256-TFf2DYOGpHnmVRl+vXLP+W0agIQ8SNsV63ryvqV/SdI=";
     fetchSubmodules = true;
   };
 
