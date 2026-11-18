From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/41] python3Packages.langchain-community: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:14 +0000
Message-ID: <590152.patch.46ae7869f022@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/46ae7869f02211b88825334385eef309e5afcd96
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-community/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 67f3e1488e35..491ed2163719 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -56,6 +56,7 @@ buildPythonPackage rec {
 
   # Only needed for mixed python 3.12/3.13 builds
   pythonRelaxDeps = [
+    "langchain-core"
     "numpy"
   ];
 
