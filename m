From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.termgraph: 0.7.6 -> 0.8.1
Date: Wed, 28 Oct 2026 04:22:07 +0000
Message-ID: <579920.patch.a6bd127ae8bb@nixpkgs.nixlore.dev>
In-Reply-To: <579920@nixpkgs.nixlore.dev>
References: <579920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579920/commits/a6bd127ae8bb11f3d76d81fe1709123ddae6ca9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/termgraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/termgraph/default.nix b/pkgs/development/python-modules/termgraph/default.nix
index 313e15c194ae..d9bd0c1f1685 100644
--- a/pkgs/development/python-modules/termgraph/default.nix
+++ b/pkgs/development/python-modules/termgraph/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "termgraph";
-  version = "0.7.6";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkaz";
     repo = "termgraph";
     tag = "v${version}";
-    hash = "sha256-ruztSbouRpi88fMB6kijbHFZzS3ZvwqP/BBmTE3DlDs=";
+    hash = "sha256-a1Tq0zJKhD1EJN4EDDajsIVbBLP8eVXJvhEY9TsXZ4Q=";
   };
 
   build-system = [ hatchling ];
