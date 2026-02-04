From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.sqlmodel: 0.0.31 -> 0.0.32
Date: Wed, 04 Feb 2026 08:37:12 +0000
Message-ID: <486857.patch.e37b67f9d113@nixpkgs.nixlore.dev>
In-Reply-To: <486857@nixpkgs.nixlore.dev>
References: <486857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486857/commits/e37b67f9d11345b03aeb2fe546dbe84421de7af9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tiangolo/sqlmodel/compare/0.0.31...0.0.32

Changelog: https://github.com/fastapi/sqlmodel/releases/tag/0.0.32
---
 pkgs/development/python-modules/sqlmodel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 174c24138d48..b11aca64f425 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "sqlmodel";
-  version = "0.0.31";
+  version = "0.0.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiangolo";
     repo = "sqlmodel";
     tag = version;
-    hash = "sha256-HJ8we0gYySagUvs7NEKcwe9l7KEcqmJ8+CTW/rjBdME=";
+    hash = "sha256-+92QPpWFHs2qUUR5au6MKO/wHIk+4lXYX/gFfxKzafo=";
   };
 
   build-system = [ pdm-backend ];
