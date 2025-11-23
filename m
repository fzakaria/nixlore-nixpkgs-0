From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backrefs: 6.0.1 -> 6.1
Date: Sun, 23 Nov 2025 02:49:56 +0000
Message-ID: <464164.patch.689f5648babd@nixpkgs.nixlore.dev>
In-Reply-To: <464164@nixpkgs.nixlore.dev>
References: <464164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464164/commits/689f5648babdc4f02cfbbbab27225661af000332
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/backrefs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backrefs/default.nix b/pkgs/development/python-modules/backrefs/default.nix
index cbcce0a60d9c..fb1c6ef011f0 100644
--- a/pkgs/development/python-modules/backrefs/default.nix
+++ b/pkgs/development/python-modules/backrefs/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "backrefs";
-  version = "6.0.1";
+  version = "6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facelessuser";
     repo = "backrefs";
     tag = version;
-    hash = "sha256-7kB8z8pNU6eLuz4eSYXkSDL5npowlYsm0hjjh8zcAK0=";
+    hash = "sha256-MeQsEKHIB7WnITMUtRP4vLLr2DjvrorKHKWxgd07qko=";
   };
 
   build-system = [
