From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula-lighthouse-service: 2.0.0 -> 2.0.1
Date: Tue, 09 Dec 2025 12:48:39 +0000
Message-ID: <469277.patch.8464a3a1744b@nixpkgs.nixlore.dev>
In-Reply-To: <469277@nixpkgs.nixlore.dev>
References: <469277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469277/commits/8464a3a1744bba5e98008c9d6e3fc74a1ee003bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9fef2f42ec9683d7460704cb54e983fedb8478d)
---
 pkgs/by-name/ne/nebula-lighthouse-service/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nebula-lighthouse-service/package.nix b/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
index 47c431ec67af..532f334f244d 100644
--- a/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
+++ b/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "nebula-lighthouse-service";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "manuels";
     repo = "nebula-lighthouse-service";
     tag = "v${version}";
-    hash = "sha256-cRwmOGuPEYlURVbaf9AwaSmhvUzzZvATv5RGPUztnbY=";
+    hash = "sha256-I2eoofEAY1Bbk17opx5cHWK4R+n2RE8JOUVGX1409Xk=";
   };
 
   postPatch = ''
