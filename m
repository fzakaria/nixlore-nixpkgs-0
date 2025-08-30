From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-revise: 0.7.0-unstable-2025-01-28 -> 0.7.0
Date: Sat, 30 Aug 2025 18:17:43 +0000
Message-ID: <438692.patch.5801f897967c@nixpkgs.nixlore.dev>
In-Reply-To: <438692@nixpkgs.nixlore.dev>
References: <438692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438692/commits/5801f897967c6929456a8560e87c6b04814f2d95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/git-revise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
index d7ea652184bd..f8989148de5c 100644
--- a/pkgs/development/python-modules/git-revise/default.nix
+++ b/pkgs/development/python-modules/git-revise/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "git-revise";
-  version = "0.7.0-unstable-2025-01-28";
+  version = "0.7.0";
   format = "setuptools";
 
   # Missing tests on PyPI
