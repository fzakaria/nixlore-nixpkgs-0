From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyeiscp: 0.0.7 -> 1.1.10
Date: Wed, 27 Aug 2025 20:15:27 +0000
Message-ID: <437655.patch.ead0290662ce@nixpkgs.nixlore.dev>
In-Reply-To: <437655@nixpkgs.nixlore.dev>
References: <437655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437655/commits/ead0290662ce2ce46832f4e9cbd55b0586eb6c36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyeiscp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyeiscp/default.nix b/pkgs/development/python-modules/pyeiscp/default.nix
index ea6138f3ed28..aad138fef308 100644
--- a/pkgs/development/python-modules/pyeiscp/default.nix
+++ b/pkgs/development/python-modules/pyeiscp/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "pyeiscp";
-  version = "0.0.7";
+  version = "1.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
