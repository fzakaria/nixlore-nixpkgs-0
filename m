From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipsw-parser: 1.4.4 -> 1.5.0
Date: Sat, 22 Nov 2025 22:13:27 +0000
Message-ID: <464120.patch.58033ea3eb75@nixpkgs.nixlore.dev>
In-Reply-To: <464120@nixpkgs.nixlore.dev>
References: <464120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464120/commits/58033ea3eb75b0cf70075d47e5a1deea7cc4fd19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipsw-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipsw-parser/default.nix b/pkgs/development/python-modules/ipsw-parser/default.nix
index b88e2e6a04bd..5c0673d1ddda 100644
--- a/pkgs/development/python-modules/ipsw-parser/default.nix
+++ b/pkgs/development/python-modules/ipsw-parser/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "ipsw-parser";
-  version = "1.4.4";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "ipsw_parser";
     tag = "v${version}";
-    hash = "sha256-B9T7c2xzUrzh5BxS7b3rpmPcUDT8Qmb4/5XTMfrOcR8=";
+    hash = "sha256-+lhrRlIuchWIezzxkpTv4gdxXbOpNPWOJrdOU/g1i68=";
   };
 
   build-system = [
