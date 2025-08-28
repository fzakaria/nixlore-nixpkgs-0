From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.contexttimer: unstable-2024-09-05 -> 0.3.3
Date: Thu, 28 Aug 2025 03:38:30 +0000
Message-ID: <437769.patch.3c47d0ddb5a7@nixpkgs.nixlore.dev>
In-Reply-To: <437769@nixpkgs.nixlore.dev>
References: <437769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437769/commits/3c47d0ddb5a728c1751c5bcf5b7dee1728ee97a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/contexttimer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
index 987339bc9922..0a8e6be72de0 100644
--- a/pkgs/development/python-modules/contexttimer/default.nix
+++ b/pkgs/development/python-modules/contexttimer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "contexttimer";
-  version = "unstable-2024-09-05";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
