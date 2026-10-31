From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-bugbear: 26.9.30 -> 26.10.27
Date: Sat, 31 Oct 2026 01:30:51 +0000
Message-ID: <581219.patch.ba2623cfa0a9@nixpkgs.nixlore.dev>
In-Reply-To: <581219@nixpkgs.nixlore.dev>
References: <581219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581219/commits/ba2623cfa0a9d3451e1075a22036c5e5370fc44c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-bugbear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index f75e08c5ec42..a8612bb286f5 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
-  version = "26.9.30";
+  version = "26.10.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8-bugbear";
     tag = version;
-    hash = "sha256-urF+vc9sKW98AetQbskHnQq5f1GVzJP+a1wgd9FBTvU=";
+    hash = "sha256-5TJtTikMmJPHx7h4euOYmu+DxM2TGpLwoyklrKndCGA=";
   };
 
   build-system = [ setuptools ];
