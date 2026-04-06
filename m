From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-last-updated-by-git: 0.3.8-unstable-2026-03-22 -> 0.3.8
Date: Mon, 06 Apr 2026 12:09:38 +0000
Message-ID: <507249.patch.682dd02478d4@nixpkgs.nixlore.dev>
In-Reply-To: <507249@nixpkgs.nixlore.dev>
References: <507249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507249/commits/682dd02478d4d9b1246161cd00d9f2b61800136b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-last-updated-by-git/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix b/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix
index 02d0af67b0a1..f5ce19a32f58 100644
--- a/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix
+++ b/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix
@@ -12,7 +12,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-last-updated-by-git";
-  version = "0.3.8-unstable-2026-03-22";
+  version = "0.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
