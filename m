From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yagrc: 1.1.3 -> 1.1.4
Date: Sun, 29 Nov 2026 11:57:11 +0000
Message-ID: <595001.patch.37e1a29cbc3f@nixpkgs.nixlore.dev>
In-Reply-To: <595001@nixpkgs.nixlore.dev>
References: <595001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595001/commits/37e1a29cbc3f2b3bb10f831c01a088a0430b6ba3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yagrc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yagrc/default.nix b/pkgs/development/python-modules/yagrc/default.nix
index fb85b5fee809..b2dd9dc7d569 100644
--- a/pkgs/development/python-modules/yagrc/default.nix
+++ b/pkgs/development/python-modules/yagrc/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "yagrc";
-  version = "1.1.3";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sparky8512";
     repo = "yagrc";
     tag = "v${version}";
-    hash = "sha256-7Bfelh4U/TyKkFzu/orBZ2BwI3CrXMgfzh9psTgF4vQ=";
+    hash = "sha256-koE/RIVwCfZDUalYocAPvQ+VmnBg0jdtFOEXV68kC/o=";
   };
 
   build-system = [
