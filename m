From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panache: 3.19.0 -> 3.20.0
Date: Wed, 02 Dec 2026 21:10:03 +0000
Message-ID: <596807.patch.b390cec1c434@nixpkgs.nixlore.dev>
In-Reply-To: <596807@nixpkgs.nixlore.dev>
References: <596807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596807/commits/b390cec1c4346bf7e30e7fab8bd88fa9e8690f01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
index 0ffa0fd33fd6..7a0f7cdf2d80 100644
--- a/pkgs/by-name/pa/panache/package.nix
+++ b/pkgs/by-name/pa/panache/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "panache";
-  version = "3.19.0";
+  version = "3.20.0";
 
   src = fetchFromGitHub {
     owner = "jolars";
     repo = "panache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OKqoQISGY+hfLPFxfM+I3xofAwvtn7VNbkpIxNgWjC4=";
+    hash = "sha256-Q9pM7JKQhB1SzKiK1+v8mR1RHs9WeYY8Vi3FiEenBRE=";
   };
 
-  cargoHash = "sha256-ZID/OfMof0s2ZV9zcjFp9qsTREttvQiFbRmt8KzFb/g=";
+  cargoHash = "sha256-tZgsLsmvsdRjbDQtoY2X6yr0kHti9J5zbb1AIUYPWgs=";
 
   nativeBuildInputs = [
     installShellFiles
