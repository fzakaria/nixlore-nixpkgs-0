From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.9.29.20261005 -> 2026.9.29.20261017
Date: Wed, 28 Oct 2026 03:18:59 +0000
Message-ID: <579910.patch.88fde4612359@nixpkgs.nixlore.dev>
In-Reply-To: <579910@nixpkgs.nixlore.dev>
References: <579910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579910/commits/88fde4612359162be340e2c11307b240adbe6a81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index b6761f4f5718..214d7a953fb3 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.9.29.20261005";
+  version = "2026.9.29.20261017";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-VEuPW0Xk0Q49MiLJL4KAQmWIzJj9NOseLFMR98aKQYk=";
+    hash = "sha256-HrDSH3czHg+HJo7rGnXErIAlZlohHG4ui6CEUEscKZ8=";
   };
 
   build-system = [ setuptools ];
