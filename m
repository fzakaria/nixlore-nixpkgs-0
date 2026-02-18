From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keyboard: 0.13.5-unstable-2023-01-31 -> 0.13.5
Date: Wed, 18 Feb 2026 16:33:56 +0000
Message-ID: <491804.patch.16135e4d8b8e@nixpkgs.nixlore.dev>
In-Reply-To: <491804@nixpkgs.nixlore.dev>
References: <491804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491804/commits/16135e4d8b8e932357340a3f2717047f77f3b8be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keyboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
index 7d59269338c7..fe7a2d057602 100644
--- a/pkgs/development/python-modules/keyboard/default.nix
+++ b/pkgs/development/python-modules/keyboard/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage {
   pname = "keyboard";
   # the commit tagged v0.13.5 on github actually has version 0.13.4,
   # and fetchPypi reports 404 error; very strange!
-  version = "0.13.5-unstable-2023-01-31";
+  version = "0.13.5";
 
   src = fetchFromGitHub {
     owner = "boppreh";
