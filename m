From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-revise: 0.7.0-unstable-2025-01-28 -> 0.7.0
Date: Thu, 11 Sep 2025 06:21:20 +0000
Message-ID: <441976.patch.4ad956335cdf@nixpkgs.nixlore.dev>
In-Reply-To: <441976@nixpkgs.nixlore.dev>
References: <441976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441976/commits/4ad956335cdf8e79dac1b9acef1cc9255cfe5853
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
