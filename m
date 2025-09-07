From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynvim: 0.5.2 -> 0.6.0
Date: Sun, 07 Sep 2025 20:51:15 +0000
Message-ID: <441040.patch.83c7fc132d0d@nixpkgs.nixlore.dev>
In-Reply-To: <441040@nixpkgs.nixlore.dev>
References: <441040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441040/commits/83c7fc132d0d4acc9c1269e3638dfa5b560c4941
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neovim/pynvim/compare/0.5.2...0.6.0

Changelog: https://github.com/neovim/pynvim/releases/tag/0.6.0
---
 pkgs/development/python-modules/pynvim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynvim/default.nix b/pkgs/development/python-modules/pynvim/default.nix
index 275ba924f033..f4e972e0bf41 100644
--- a/pkgs/development/python-modules/pynvim/default.nix
+++ b/pkgs/development/python-modules/pynvim/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pynvim";
-  version = "0.5.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "pynvim";
     tag = version;
-    hash = "sha256-/frugwYPS4rS4L6BRsmNb5pJI8xfLJvbr+PyOLx25a4=";
+    hash = "sha256-Wxn4g/lFelAJx0Zz2yaeXqX56xeOWUJNb2p8EiJgKE0=";
   };
 
   build-system = [ setuptools ];
