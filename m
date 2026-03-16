From: "Markus Theil" <markus.theil@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.botan3: fix build with 3.11.0
Date: Mon, 16 Mar 2026 12:31:19 +0000
Message-ID: <500384.patch.c27680e9ac45@nixpkgs.nixlore.dev>
In-Reply-To: <500384@nixpkgs.nixlore.dev>
References: <500384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500384/commits/c27680e9ac45ac3146f374ee02e618b4804629cc
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <markus.theil@secunet.com>
---
 pkgs/development/python-modules/botan3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/botan3/default.nix b/pkgs/development/python-modules/botan3/default.nix
index 998d8e289b9b..634cd19c4036 100644
--- a/pkgs/development/python-modules/botan3/default.nix
+++ b/pkgs/development/python-modules/botan3/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  sourceRoot = "Botan-${version}/src/python";
+  sourceRoot = "source/src/python";
 
   postPatch = ''
     # remove again, when https://github.com/randombit/botan/pull/5040 got
