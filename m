From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytorch-memlab: 0.3.0 -> 0.3.2
Date: Wed, 10 Jun 2026 04:03:37 +0000
Message-ID: <530211.patch.51144a1a0e2e@nixpkgs.nixlore.dev>
In-Reply-To: <530211@nixpkgs.nixlore.dev>
References: <530211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530211/commits/51144a1a0e2e0ef70daf31bee646fcfff8628aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch-memlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-memlab/default.nix b/pkgs/development/python-modules/pytorch-memlab/default.nix
index c4a7fcf7a830..49d3a25cfe2e 100644
--- a/pkgs/development/python-modules/pytorch-memlab/default.nix
+++ b/pkgs/development/python-modules/pytorch-memlab/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pytorch-memlab";
-  version = "0.3.0";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Stonesjtu";
     repo = "pytorch_memlab";
     tag = version;
-    hash = "sha256-wNgbipvi3vYr9Ka9hA7I+C4y8Nf6AiZXUoXX+qKtZ+I=";
+    hash = "sha256-46C/2RvzhbHt1IHPmPCrLsIk2D3POhzuADNaXqUe0F4=";
   };
 
   build-system = [ setuptools ];
