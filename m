From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.sphinx: relax docutils constraint
Date: Mon, 13 Jul 2026 09:37:20 +0000
Message-ID: <541370.patch.5300c0dff9aa@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/5300c0dff9aa98500a53006f0c84d6fa1c0a101f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index b0733c1289e5..bd67cc2959d4 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -83,6 +83,8 @@ buildPythonPackage rec {
     sphinxcontrib-websupport
   ];
 
+  pythonRelaxDeps = [ "docutils" ];
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
