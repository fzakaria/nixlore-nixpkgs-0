From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlex: relax pyyaml dependency
Date: Fri, 24 Oct 2025 18:28:30 +0000
Message-ID: <455320.patch.26ef91ac3513@nixpkgs.nixlore.dev>
In-Reply-To: <455320@nixpkgs.nixlore.dev>
References: <455320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455320/commits/26ef91ac351302045ea4976b46457344c12deb86
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index 731d46ce7c02..87a0d3c28283 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -66,6 +66,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "numpy"
     "pandas"
+    "pyyaml"
   ];
 
   dependencies = [
