From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.9.10.20260911 -> 2026.9.29.20261005
Date: Fri, 16 Oct 2026 01:32:22 +0000
Message-ID: <574669.patch.dd56d5ce7e74@nixpkgs.nixlore.dev>
In-Reply-To: <574669@nixpkgs.nixlore.dev>
References: <574669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574669/commits/dd56d5ce7e74aec27424f6cd0b2ea5f418e6f6a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index 7d82113d7a77..b6761f4f5718 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.9.10.20260911";
+  version = "2026.9.29.20261005";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-BJuD7rySw4//KDREtARvWKXepFv+ogw1K8UVkwgXW2o=";
+    hash = "sha256-VEuPW0Xk0Q49MiLJL4KAQmWIzJj9NOseLFMR98aKQYk=";
   };
 
   build-system = [ setuptools ];
