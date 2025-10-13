From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-last-updated-by-git: 0.3.8-unstable-2025-08-26 -> 0.3.8
Date: Mon, 13 Oct 2025 09:38:35 +0000
Message-ID: <451613.patch.9f2a1e889131@nixpkgs.nixlore.dev>
In-Reply-To: <451613@nixpkgs.nixlore.dev>
References: <451613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451613/commits/9f2a1e889131205a64ebf82ae9cf3830e316c391
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-last-updated-by-git/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix b/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix
index 282fb5031ac1..066abf244999 100644
--- a/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix
+++ b/pkgs/development/python-modules/sphinx-last-updated-by-git/default.nix
@@ -12,7 +12,7 @@
 }:
 buildPythonPackage rec {
   pname = "sphinx-last-updated-by-git";
-  version = "0.3.8-unstable-2025-08-26";
+  version = "0.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
