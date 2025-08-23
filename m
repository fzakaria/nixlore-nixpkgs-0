From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nlpo3: 1.4.0-unstable-2024-11-11 -> nlpo3-python-v1.4.0
Date: Sat, 23 Aug 2025 18:27:53 +0000
Message-ID: <436260.patch.fcc32f8fd74e@nixpkgs.nixlore.dev>
In-Reply-To: <436260@nixpkgs.nixlore.dev>
References: <436260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436260/commits/fcc32f8fd74eceb837e4f3d149e7a7649053eed3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nlpo3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
index c0fc956df12f..56ca239840e8 100644
--- a/pkgs/development/python-modules/nlpo3/default.nix
+++ b/pkgs/development/python-modules/nlpo3/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "nlpo3";
-  version = "1.4.0-unstable-2024-11-11";
+  version = "nlpo3-python-v1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
