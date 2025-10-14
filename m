From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuitka: 2.8.10 -> 4.1.3
Date: Tue, 14 Oct 2025 04:34:22 +0000
Message-ID: <451861.patch.07af0c699efb@nixpkgs.nixlore.dev>
In-Reply-To: <451861@nixpkgs.nixlore.dev>
References: <451861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451861/commits/07af0c699efb5f503b6f954bcf62bb81c35d254b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 268e825b5239..0f5bb0b7a06f 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "2.8.10";
+  version = "4.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     tag = version;
-    hash = "sha256-+CevWpYvqY3SX3/QE7SPlbsFtXkdlNTg9m91VtZCHvM=";
+    hash = "sha256-iLjtuYwBkI11+RGhusL9v9i9iVQDp3h1Eym45ZfoU/I=";
   };
 
   build-system = [
