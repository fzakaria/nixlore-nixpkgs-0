From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyrefly: update repo owner
Date: Tue, 01 Dec 2026 06:54:17 +0000
Message-ID: <595980.patch.b14dbf2dd6a6@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980/commits/b14dbf2dd6a63ed5e70211a0272df6558dbd37e0
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 29ee931f6960..dc10e8a3ede1 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.4.1";
 
   src = fetchFromGitHub {
-    owner = "meta";
+    owner = "pyrefly-org";
     repo = "pyrefly";
     tag = finalAttrs.version;
     hash = "sha256-hzHMT9xZnBT8tYt7JeJd4dglCKmOc/2sfJmPHI2o4uU=";
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Fast type checker and IDE for Python";
-    homepage = "https://github.com/meta/pyrefly";
+    homepage = "https://github.com/pyrefly-org/pyrefly";
     license = lib.licenses.mit;
     mainProgram = "pyrefly";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
