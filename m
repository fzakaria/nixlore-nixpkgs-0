From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibjpeg-openjpeg: 2.5.0 -> 2.6.0
Date: Thu, 01 Oct 2026 11:13:13 +0000
Message-ID: <568989.patch.097dbf18d965@nixpkgs.nixlore.dev>
In-Reply-To: <568989@nixpkgs.nixlore.dev>
References: <568989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568989/commits/097dbf18d965ed96e65029a2a1f043374ca18158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pylibjpeg-openjpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-openjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg-openjpeg/default.nix
index 8a256d8e0b8d..804b0662281c 100644
--- a/pkgs/development/python-modules/pylibjpeg-openjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-openjpeg/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pylibjpeg-openjpeg";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydicom";
     repo = "pylibjpeg-openjpeg";
     tag = "v${version}";
-    hash = "sha256-siZ/Mm1wmd7dWhGa4rdH9Frxis2jB9av/Kw2dEe5dpI=";
+    hash = "sha256-LLYinJ6cePXPkY+QhCr/xOeD2tWk9OyU8J/6yWgSXoI=";
   };
 
   # don't use vendored openjpeg submodule:
