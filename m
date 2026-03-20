From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docplex: fix build
Date: Fri, 20 Mar 2026 00:13:02 +0000
Message-ID: <501469.patch.07e94bb25d30@nixpkgs.nixlore.dev>
In-Reply-To: <501469@nixpkgs.nixlore.dev>
References: <501469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501469/commits/07e94bb25d309f821e70ef14883a7bfb88771a02
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docplex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docplex/default.nix b/pkgs/development/python-modules/docplex/default.nix
index 3f3f7674cda1..30af5f3b3ba0 100644
--- a/pkgs/development/python-modules/docplex/default.nix
+++ b/pkgs/development/python-modules/docplex/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools~=68.2.2" "setuptools>=68.2.2"
+      --replace-fail "setuptools~=78.1.1" "setuptools"
   '';
 
   build-system = [ setuptools ];
