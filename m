From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pomegranate: 1.1.2 -> 1.1.0
Date: Tue, 26 Aug 2025 17:48:23 +0000
Message-ID: <437207.patch.95d76ca2354f@nixpkgs.nixlore.dev>
In-Reply-To: <437207@nixpkgs.nixlore.dev>
References: <437207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437207/commits/95d76ca2354f59810156c4b3494fa4feba0003f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pomegranate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 5c2fab375a15..c161e1553688 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "1.1.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
