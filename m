From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: 1.13.0 -> 1.13.1
Date: Wed, 03 Dec 2025 09:48:28 +0000
Message-ID: <467423.patch.45ef7b513bf8@nixpkgs.nixlore.dev>
In-Reply-To: <467423@nixpkgs.nixlore.dev>
References: <467423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467423/commits/45ef7b513bf8824f46a497332d7140015259a239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookresearch/faiss/compare/v1.13.0...v1.13.1

Changelog: https://github.com/facebookresearch/faiss/blob/v1.13.1/CHANGELOG.md
---
 pkgs/by-name/fa/faiss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index f7429b62c479..6d68deb5d43b 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -40,7 +40,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
-  version = "1.13.0";
+  version = "1.13.1";
 
   outputs = [ "out" ] ++ lib.optionals pythonSupport [ "dist" ];
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8o66YbAH2pqPjW7yG2pfuEdEyEzoopE2DJNV70XymUY=";
+    hash = "sha256-qRwQhQyCjKkz0y14ryWjPdWuibfyb23Bi4/3cTkO8C4=";
   };
 
   nativeBuildInputs = [
