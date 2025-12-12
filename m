From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-classic: 1.0.0-unstable-2025-11-11 -> langchain-openai==1.1.2
Date: Fri, 12 Dec 2025 16:28:45 +0000
Message-ID: <470186.patch.1557a6f372ed@nixpkgs.nixlore.dev>
In-Reply-To: <470186@nixpkgs.nixlore.dev>
References: <470186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470186/commits/1557a6f372edf625f3081c12c0174b61d645b956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-classic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 568329772527..78644d15ae95 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-classic";
-  version = "1.0.0-unstable-2025-11-11";
+  version = "langchain-openai==1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
