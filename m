From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylint: 4.0.7 -> 4.1.3
Date: Sat, 17 Oct 2026 01:18:45 +0000
Message-ID: <575066.patch.835760b14d4c@nixpkgs.nixlore.dev>
In-Reply-To: <575066@nixpkgs.nixlore.dev>
References: <575066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575066/commits/835760b14d4cd3a3427b06d0751e87ccdac85cb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index c37b95a46cda..a1e0049a05de 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylint";
-  version = "4.0.7";
+  version = "4.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
