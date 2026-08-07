From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python314Packages.ts1-signatures: fix version date
Date: Fri, 07 Aug 2026 01:26:40 +0000
Message-ID: <550063.patch.b8cb924fb697@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/b8cb924fb6975eef3ad442925df975ba13d57599
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yifeikong/th1/commit/efa682bd37c668ae00d2225deb753e01f6cd1406 was made at 2024-04-17
---
 pkgs/development/python-modules/ts1-signatures/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ts1-signatures/default.nix b/pkgs/development/python-modules/ts1-signatures/default.nix
index fca8f786323b..0e0d3039ec98 100644
--- a/pkgs/development/python-modules/ts1-signatures/default.nix
+++ b/pkgs/development/python-modules/ts1-signatures/default.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage {
   pname = "ts1-signatures";
-  version = "0-unstable-2024-08-10";
+  version = "0-unstable-2024-04-17";
   pyproject = true;
 
   src = fetchFromGitHub {
