From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-bugbear: 26.9.9 -> 26.9.30
Date: Wed, 07 Oct 2026 14:25:56 +0000
Message-ID: <571341.patch.61bc2337fdb4@nixpkgs.nixlore.dev>
In-Reply-To: <571341@nixpkgs.nixlore.dev>
References: <571341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571341/commits/61bc2337fdb4c4e32cf08939c51594c4c01536ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-bugbear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index 27f6a6cbd6d0..f75e08c5ec42 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
-  version = "26.9.9";
+  version = "26.9.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8-bugbear";
     tag = version;
-    hash = "sha256-0vJRGe4bna+O2N4ykjGe8+HdK27NRuFec4WzR33VcTQ=";
+    hash = "sha256-urF+vc9sKW98AetQbskHnQq5f1GVzJP+a1wgd9FBTvU=";
   };
 
   build-system = [ setuptools ];
