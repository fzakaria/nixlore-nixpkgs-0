From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffimg: 0.3.0 -> 0.1.5
Date: Sun, 31 Aug 2025 05:34:38 +0000
Message-ID: <438807.patch.928e9c242e13@nixpkgs.nixlore.dev>
In-Reply-To: <438807@nixpkgs.nixlore.dev>
References: <438807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438807/commits/928e9c242e1383e086ff676d609ec2e60e3833f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffimg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/diffimg/default.nix b/pkgs/development/python-modules/diffimg/default.nix
index 183af28cf4fb..ff59933d82be 100644
--- a/pkgs/development/python-modules/diffimg/default.nix
+++ b/pkgs/development/python-modules/diffimg/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "diffimg";
-  version = "0.3.0"; # github recognized 0.1.3, there's a v0.1.5 tag and setup.py says 0.3.0
+  version = "0.1.5"; # github recognized 0.1.3, there's a v0.1.5 tag and setup.py says 0.3.0
   format = "setuptools";
 
   src = fetchFromGitHub {
