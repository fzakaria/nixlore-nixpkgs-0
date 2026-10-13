From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyperscan: 0.8.2 -> 0.9.1
Date: Tue, 13 Oct 2026 06:44:13 +0000
Message-ID: <573509.patch.afcdcaf8aacc@nixpkgs.nixlore.dev>
In-Reply-To: <573509@nixpkgs.nixlore.dev>
References: <573509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573509/commits/afcdcaf8aacc76ff21670476491eed3c0163d6ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperscan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyperscan/default.nix b/pkgs/development/python-modules/hyperscan/default.nix
index 33d8286fe3bb..3a7d19c0ce35 100644
--- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -23,7 +23,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "hyperscan";
-  version = "0.8.2";
+  version = "0.9.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "darvid";
     repo = "python-hyperscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jIDUfl6ReWvypfWecM8hReux6YxzXSsLCFU3AO97xUY=";
+    hash = "sha256-zy2yDAD2xOc0YXcCJ3KbSN0WPTLlCme+5l3mTUvsYwo=";
   };
 
   env.CMAKE_ARGS = lib.toString [
