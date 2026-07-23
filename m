From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neargye-semver: 0.3.1 -> 1.0.1
Date: Thu, 23 Jul 2026 15:39:17 +0000
Message-ID: <544902.patch.b71bd5f8eb96@nixpkgs.nixlore.dev>
In-Reply-To: <544902@nixpkgs.nixlore.dev>
References: <544902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544902/commits/b71bd5f8eb962f1f1bdecb165c2dfc0805a18bc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neargye-semver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neargye-semver/package.nix b/pkgs/by-name/ne/neargye-semver/package.nix
index 948b5bd82a8b..3b3ec07f366a 100644
--- a/pkgs/by-name/ne/neargye-semver/package.nix
+++ b/pkgs/by-name/ne/neargye-semver/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neargye-semver";
-  version = "0.3.1";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Neargye";
     repo = "semver";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-0HOp+xzo8xcCUUgtSh87N9DXP5P0odBaYXhcDzOiiXE=";
+    sha256 = "sha256-ANH6GjtEbxozCVev25xO9agr2LkJb7uDLVTmuL0bZ7M=";
   };
 
   nativeBuildInputs = [
