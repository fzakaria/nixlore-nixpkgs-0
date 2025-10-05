From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyunormalize: 16.0.0 -> 17.0.0
Date: Sun, 05 Oct 2025 08:51:57 +0000
Message-ID: <448771.patch.b8c41335e080@nixpkgs.nixlore.dev>
In-Reply-To: <448771@nixpkgs.nixlore.dev>
References: <448771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448771/commits/b8c41335e080ef83a5510b146479b4cfb9893711
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyunormalize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
index 450eb8ebd4e2..53f11f755a4f 100644
--- a/pkgs/development/python-modules/pyunormalize/default.nix
+++ b/pkgs/development/python-modules/pyunormalize/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "pyunormalize";
-  version = "16.0.0";
+  version = "17.0.0";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Lh37tKEYFUrib3BxBCalKjZLkmyRkfdkYB9ajLEnYfc=";
+    hash = "sha256-CUmj5WgX4of+vK8bDMS1rfC7EHYo03kzWTgECUfux5I=";
   };
 
   build-system = [ setuptools ];
