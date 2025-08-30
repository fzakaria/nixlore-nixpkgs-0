From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cmsis-svd: 0.4-unstable-2024-01-25 -> python-0.6
Date: Sat, 30 Aug 2025 05:52:49 +0000
Message-ID: <438520.patch.6d5ed369019e@nixpkgs.nixlore.dev>
In-Reply-To: <438520@nixpkgs.nixlore.dev>
References: <438520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438520/commits/6d5ed369019ea6e6921b23a0077fdf8321151c42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmsis-svd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
index b3197b6f89ef..8b84aea1cde8 100644
--- a/pkgs/development/python-modules/cmsis-svd/default.nix
+++ b/pkgs/development/python-modules/cmsis-svd/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "cmsis-svd";
-  version = "0.4-unstable-2024-01-25";
+  version = "python-0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
