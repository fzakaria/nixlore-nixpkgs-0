From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-classic: 1.0.0-unstable-2025-11-11 -> langchain-core==1.1.1
Date: Fri, 05 Dec 2025 21:46:28 +0000
Message-ID: <468232.patch.6dea2114be43@nixpkgs.nixlore.dev>
In-Reply-To: <468232@nixpkgs.nixlore.dev>
References: <468232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468232/commits/6dea2114be4360506e6de0cd4b76d180b13c63d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-classic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 568329772527..72f20dd70c81 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-classic";
-  version = "1.0.0-unstable-2025-11-11";
+  version = "langchain-core==1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
