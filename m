From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] python3Packages.volkswagencarnet: 5.4.1 -> 5.4.5
Date: Fri, 23 Jan 2026 21:40:45 +0000
Message-ID: <483194.patch.6ceb9b345d4f@nixpkgs.nixlore.dev>
In-Reply-To: <483194@nixpkgs.nixlore.dev>
References: <483194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483194/commits/6ceb9b345d4faf1613abbb53e0e589357c1e3493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robinostlund/volkswagencarnet/compare/v5.4.1...v5.4.5

Changelog: https://github.com/robinostlund/volkswagencarnet/releases/tag/v5.4.5
---
 pkgs/development/python-modules/volkswagencarnet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/volkswagencarnet/default.nix b/pkgs/development/python-modules/volkswagencarnet/default.nix
index 1f50f904b9ef..4e509ec84296 100644
--- a/pkgs/development/python-modules/volkswagencarnet/default.nix
+++ b/pkgs/development/python-modules/volkswagencarnet/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "volkswagencarnet";
-  version = "5.4.1";
+  version = "5.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
