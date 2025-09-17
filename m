From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mongoquery: 1.4.2 -> 1.4.3
Date: Wed, 17 Sep 2025 19:45:49 +0000
Message-ID: <443847.patch.4ef23df814ce@nixpkgs.nixlore.dev>
In-Reply-To: <443847@nixpkgs.nixlore.dev>
References: <443847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443847/commits/4ef23df814ce9a8e4505c28fac116dd97256b1b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mongoquery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mongoquery/default.nix b/pkgs/development/python-modules/mongoquery/default.nix
index 551dd1bb4d56..4c2289e18c84 100644
--- a/pkgs/development/python-modules/mongoquery/default.nix
+++ b/pkgs/development/python-modules/mongoquery/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "mongoquery";
-  version = "1.4.2";
+  version = "1.4.3";
   format = "setuptools";
 
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "bd19fc465f0aa9feb3070f144fde41fc68cf28ea32dd3b7565f7df3ab6fc0ac2";
+    sha256 = "sha256-6QH4buWvfvbtovLCb0vSz+g4DYHxeLfjYH27zc7pcjk=";
   };
 
   propagatedBuildInputs = [ six ];
