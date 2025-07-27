From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check50: 3.3.11 -> 3.4.0
Date: Sun, 27 Jul 2025 09:24:23 +0000
Message-ID: <428807.patch.bdcf452409f2@nixpkgs.nixlore.dev>
In-Reply-To: <428807@nixpkgs.nixlore.dev>
References: <428807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428807/commits/bdcf452409f2d6b9edb43596f71814a16d88e33b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check50/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/check50/package.nix b/pkgs/by-name/ch/check50/package.nix
index 4651da8a8150..f82720beca02 100644
--- a/pkgs/by-name/ch/check50/package.nix
+++ b/pkgs/by-name/ch/check50/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "check50";
-  version = "3.3.11";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "check50";
     tag = "v${version}";
-    hash = "sha256-+qyEMzAJG/fyIqj+0mk0HTxTlQk6sHZhvmfd9Hgj/aw=";
+    hash = "sha256-3WxFdXECIjbTxHK65BFnxOroEYzu7iOJwm15gIjitLA=";
   };
 
   build-system = [
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication rec {
     description = "Testing tool for checking student CS50 code";
     homepage = "https://cs50.readthedocs.io/projects/check50/en/latest/";
     downloadPage = "https://github.com/cs50/check50";
-    changelog = "https://github.com/cs50/check50/releases/tag/v${version}";
+    changelog = "https://github.com/cs50/check50/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
