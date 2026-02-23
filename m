From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.git-revise: 0.7.0-unstable-2025-01-28 -> 0.8.0
Date: Mon, 23 Feb 2026 12:44:53 +0000
Message-ID: <493304.patch.8230b75e93be@nixpkgs.nixlore.dev>
In-Reply-To: <493304@nixpkgs.nixlore.dev>
References: <493304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493304/commits/8230b75e93be851ddb6fdd26ccc4f3ec813d2f19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/git-revise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
index b7c099dd5b8b..e6ae1a607c8f 100644
--- a/pkgs/development/python-modules/git-revise/default.nix
+++ b/pkgs/development/python-modules/git-revise/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "git-revise";
-  version = "0.7.0-unstable-2025-01-28";
+  version = "0.8.0";
   format = "setuptools";
 
   # Missing tests on PyPI
