From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apkit: unstable-2022-08-23 -> release_0.2
Date: Sat, 13 Sep 2025 22:09:54 +0000
Message-ID: <442748.patch.648fb13b8643@nixpkgs.nixlore.dev>
In-Reply-To: <442748@nixpkgs.nixlore.dev>
References: <442748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442748/commits/648fb13b8643d1d90646c8b92a750155f050028b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/apkit/default.nix b/pkgs/development/python-modules/apkit/default.nix
index ab07a00ddb46..b64255f2f15c 100644
--- a/pkgs/development/python-modules/apkit/default.nix
+++ b/pkgs/development/python-modules/apkit/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "apkit";
-  version = "unstable-2022-08-23";
+  version = "release_0.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
