From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anndata: 0.12.7 -> 0.12.10
Date: Fri, 19 Dec 2025 00:47:27 +0000
Message-ID: <472233.patch.c71c671bfa24@nixpkgs.nixlore.dev>
In-Reply-To: <472233@nixpkgs.nixlore.dev>
References: <472233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472233/commits/c71c671bfa2463cb85b0879fe84fd75174cfa02a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anndata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 3d909a6e51d2..f26c614dd014 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "anndata";
-  version = "0.12.7";
+  version = "0.12.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scverse";
     repo = "anndata";
     tag = version;
-    hash = "sha256-LVpkLWlt7GtsHoh5rcHPM0JWlTDQqTl/c/38Mz7oBJA=";
+    hash = "sha256-Ex+HDSixlPOvJZarMCR4QAt0h9NKwmdZ20u/WTYRw00=";
   };
 
   build-system = [
