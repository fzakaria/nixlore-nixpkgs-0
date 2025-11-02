From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kombu: 5.5.4 -> 5.6.1
Date: Sun, 02 Nov 2025 06:00:55 +0000
Message-ID: <457718.patch.0b93c225227a@nixpkgs.nixlore.dev>
In-Reply-To: <457718@nixpkgs.nixlore.dev>
References: <457718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457718/commits/0b93c225227a57e8052a7cecf6bf1e7824943544
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kombu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kombu/default.nix b/pkgs/development/python-modules/kombu/default.nix
index e40453eeee4c..dcc22c3ed13a 100644
--- a/pkgs/development/python-modules/kombu/default.nix
+++ b/pkgs/development/python-modules/kombu/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "kombu";
-  version = "5.5.4";
+  version = "5.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-iGYAFoJ16+rak7iI6DE1L+V4FoNC8NHVgz2Iug2Ec2M=";
+    hash = "sha256-kPH+u1etT1PKMnqHWYGRslIODHk8deo7iNmOOxESguQ=";
   };
 
   build-system = [ setuptools ];
