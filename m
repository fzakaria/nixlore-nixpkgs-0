From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula-lighthouse-service: 2.0.0 -> 2.0.1
Date: Tue, 09 Dec 2025 06:19:42 +0000
Message-ID: <469197.patch.b9fef2f42ec9@nixpkgs.nixlore.dev>
In-Reply-To: <469197@nixpkgs.nixlore.dev>
References: <469197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469197/commits/b9fef2f42ec9683d7460704cb54e983fedb8478d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
