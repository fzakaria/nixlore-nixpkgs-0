From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypager: 3.0.1 -> 3.0.0
Date: Tue, 26 Aug 2025 03:28:34 +0000
Message-ID: <436993.patch.ed2605918a4e@nixpkgs.nixlore.dev>
In-Reply-To: <436993@nixpkgs.nixlore.dev>
References: <436993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436993/commits/ed2605918a4e862a1f9bc861663a65d96d65317e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypager/default.nix b/pkgs/development/python-modules/pypager/default.nix
index 94ed9f2cc7bd..3e6148526152 100644
--- a/pkgs/development/python-modules/pypager/default.nix
+++ b/pkgs/development/python-modules/pypager/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "pypager";
-  version = "3.0.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
