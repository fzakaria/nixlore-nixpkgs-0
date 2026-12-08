From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tabulate: 0.10.0.20261006 -> 0.10.0.20261206
Date: Tue, 08 Dec 2026 18:51:19 +0000
Message-ID: <599532.patch.6fc163d4d0b7@nixpkgs.nixlore.dev>
In-Reply-To: <599532@nixpkgs.nixlore.dev>
References: <599532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599532/commits/6fc163d4d0b70d9a378a1496c2e6fbe2a3ee0da7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tabulate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index fa8841602948..cee060715662 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-tabulate";
-  version = "0.10.0.20261006";
+  version = "0.10.0.20261206";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tabulate";
     inherit version;
-    hash = "sha256-UFu0VeM36F8s8d+lbCUyLvcAWfCVZzhhEURE+uPp6Nc=";
+    hash = "sha256-Xc0czwcmyRqRVL7hA5emzBsrGhdkQAm9ZoIxJpo+5qE=";
   };
 
   build-system = [ setuptools ];
