From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optype: 0.14.0-unstable-2025-11-10 -> 0.14.0
Date: Mon, 01 Dec 2025 07:11:29 +0000
Message-ID: <466755.patch.72a9942abf88@nixpkgs.nixlore.dev>
In-Reply-To: <466755@nixpkgs.nixlore.dev>
References: <466755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466755/commits/72a9942abf88cb62dac91278776a993cc86a03ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index 22eec60da22c..1477f354290b 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "optype";
-  version = "0.14.0-unstable-2025-11-10";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
