From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petl: 1.7.16 -> 1.7.17
Date: Wed, 16 Jul 2025 11:56:54 +0000
Message-ID: <425769.patch.857b85ca6cb0@nixpkgs.nixlore.dev>
In-Reply-To: <425769@nixpkgs.nixlore.dev>
References: <425769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425769/commits/857b85ca6cb0a08858d1dfabd809edaf51a556b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index 188bbeba821f..0b9c0d8a5bae 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "petl";
-  version = "1.7.16";
+  version = "1.7.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petl-developers";
     repo = "petl";
     tag = "v${version}";
-    hash = "sha256-rew/+GXQq2l1LlsR4yqHJZ/iY21HJ2Lf86KS55L8jsQ=";
+    hash = "sha256-zYR/9WdaVCmdaCzOFfHirVE4Gg+CVLvWu1RpWXdqLSc=";
   };
 
   build-system = [
