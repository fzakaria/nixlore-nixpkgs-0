From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tesla-powerwall: 0.5.2 -> 0.5.3
Date: Fri, 05 Jun 2026 20:36:54 +0000
Message-ID: <528566.patch.825b3e6b2590@nixpkgs.nixlore.dev>
In-Reply-To: <528566@nixpkgs.nixlore.dev>
References: <528566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528566/commits/825b3e6b2590fc8889709fdbed4e8c8750e94768
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tesla-powerwall/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-powerwall/default.nix b/pkgs/development/python-modules/tesla-powerwall/default.nix
index 086bfb6c994a..be0de76f02a7 100644
--- a/pkgs/development/python-modules/tesla-powerwall/default.nix
+++ b/pkgs/development/python-modules/tesla-powerwall/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "tesla-powerwall";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrester";
     repo = "tesla_powerwall";
     tag = "v${version}";
-    hash = "sha256-cAsJKFM0i0e7w2T4HP4a5ybJGuDvBAGCGmPEKFzNFAY=";
+    hash = "sha256-IFJ3NmQtMTPUQ4FA3CQOEPgqAhoW0V9p+JSGx+8WF+A=";
   };
 
   nativeBuildInputs = [ setuptools ];
