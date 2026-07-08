From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffusers: 0.38.0 -> 0.40.0
Date: Wed, 08 Jul 2026 23:05:10 +0000
Message-ID: <539742.patch.260d7a47a047@nixpkgs.nixlore.dev>
In-Reply-To: <539742@nixpkgs.nixlore.dev>
References: <539742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539742/commits/260d7a47a047f2a648fdb7d9a41ea97a16e8b3e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffusers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
index 34a5b3ae63a6..c74aeeed192d 100644
--- a/pkgs/development/python-modules/diffusers/default.nix
+++ b/pkgs/development/python-modules/diffusers/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "diffusers";
-  version = "0.38.0";
+  version = "0.40.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "diffusers";
     tag = "v${version}";
-    hash = "sha256-FyXQJh4i/m9lAD2Sz45YWc+KIFMA+xQLb3ErudO9voY=";
+    hash = "sha256-MwKzy8Zle1+jXu9SSDmU3qL1ScnLnrBZNKJ9gyIrYAo=";
   };
 
   build-system = [ setuptools ];
