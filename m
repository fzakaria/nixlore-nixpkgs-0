From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openturns: 1.26 -> 1.28
Date: Wed, 22 Apr 2026 03:31:16 +0000
Message-ID: <512243.patch.4e8538013011@nixpkgs.nixlore.dev>
In-Reply-To: <512243@nixpkgs.nixlore.dev>
References: <512243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512243/commits/4e85380130112b1afeee4139187fc7449708086d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openturns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openturns/package.nix b/pkgs/by-name/op/openturns/package.nix
index 25d97942744b..42ec40d76fec 100644
--- a/pkgs/by-name/op/openturns/package.nix
+++ b/pkgs/by-name/op/openturns/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openturns";
-  version = "1.26";
+  version = "1.28";
 
   src = fetchFromGitHub {
     owner = "openturns";
     repo = "openturns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2z4tTTvDpc+AsPbiL528Y5zNf62v1u4nVaUpk22d+wo=";
+    hash = "sha256-aePaNPZXH9mFf4bfP1U3xIGoL6wptnR7N5IyzN/CBLU=";
   };
 
   nativeBuildInputs = [
