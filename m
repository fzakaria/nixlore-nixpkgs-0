From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy-groupies: 0.11.3 -> 0.12.3
Date: Fri, 25 Sep 2026 15:52:46 +0000
Message-ID: <566896.patch.532004212702@nixpkgs.nixlore.dev>
In-Reply-To: <566896@nixpkgs.nixlore.dev>
References: <566896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566896/commits/53200421270209cab286b6e56a786ab9961f9e3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy-groupies/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
index 36d3a343565f..6b749eb3c09e 100644
--- a/pkgs/development/python-modules/numpy-groupies/default.nix
+++ b/pkgs/development/python-modules/numpy-groupies/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "numpy-groupies";
-  version = "0.11.3";
+  version = "0.12.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ml31415";
     repo = "numpy-groupies";
     tag = "v${version}";
-    hash = "sha256-pg9hOtIgS8pB/Y9Xqto9Omsdg8TxaA5ZGE1Qh1DCceU=";
+    hash = "sha256-18BarAUWq2ith7nB/o9oqi7zCH5pRY2nSY9go7I2AiA=";
   };
 
   build-system = [
