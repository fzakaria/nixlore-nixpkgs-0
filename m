From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-classic: 1.0.0-unstable-2025-11-11 -> langchain-xai==1.1.0
Date: Sat, 29 Nov 2025 11:09:53 +0000
Message-ID: <466227.patch.b32bbdc596ab@nixpkgs.nixlore.dev>
In-Reply-To: <466227@nixpkgs.nixlore.dev>
References: <466227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466227/commits/b32bbdc596abda2c722d14954bfb4f6b47f4866f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-classic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 18bf037bebc9..db96425c0ede 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-classic";
-  version = "1.0.0-unstable-2025-11-11";
+  version = "langchain-xai==1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
