From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libpass: 1.9.3 -> 1.9.4
Date: Mon, 19 Oct 2026 22:12:53 +0000
Message-ID: <576138.patch.4dbd2c94d869@nixpkgs.nixlore.dev>
In-Reply-To: <576138@nixpkgs.nixlore.dev>
References: <576138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576138/commits/4dbd2c94d869552ca5e00d83f8671b769145df31
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ThirVondukr/passlib/compare/1.9.3...1.9.4

Changelog: https://github.com/ThirVondukr/passlib/blob/1.9.4/CHANGELOG.md
---
 pkgs/development/python-modules/libpass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpass/default.nix b/pkgs/development/python-modules/libpass/default.nix
index 412de0e08820..9befd5626403 100644
--- a/pkgs/development/python-modules/libpass/default.nix
+++ b/pkgs/development/python-modules/libpass/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "libpass";
-  version = "1.9.3";
+  version = "1.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ThirVondukr";
     repo = "passlib";
     tag = version;
-    hash = "sha256-fzI9HpGE3wNK41ZSOeA5NAr5T4r3Jzdqe5+SHoWVXUs=";
+    hash = "sha256-d+iBTJrUzzLXAnbIJ56NHg8dZrv7Qd3ikNWOhXBiUzM=";
   };
 
   build-system = [ hatchling ];
