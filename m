From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ghmap: 2.0.4 -> 2.0.5
Date: Thu, 22 Oct 2026 11:07:33 +0000
Message-ID: <577282.patch.462c4b1769b6@nixpkgs.nixlore.dev>
In-Reply-To: <577282@nixpkgs.nixlore.dev>
References: <577282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577282/commits/462c4b1769b65bc801a2bc2c1286160d5f8974bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghmap/default.nix b/pkgs/development/python-modules/ghmap/default.nix
index b45e339fcefa..37ff2b0dbf20 100644
--- a/pkgs/development/python-modules/ghmap/default.nix
+++ b/pkgs/development/python-modules/ghmap/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ghmap";
-  version = "2.0.4";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sgl-umons";
     repo = "ghmap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FXeLSCoZRkHVXDtV/L75mACdU3MvOOSe3Cw6U2+6FfE=";
+    hash = "sha256-GRbdTNW61v8ADnVSFrmfCKWl096VkANz2e2nIL9jGcU=";
   };
 
   build-system = [
