From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.braintree: 4.41.0 -> 4.42.0
Date: Sat, 07 Feb 2026 21:11:50 +0000
Message-ID: <488094.patch.2ea350457cd0@nixpkgs.nixlore.dev>
In-Reply-To: <488094@nixpkgs.nixlore.dev>
References: <488094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488094/commits/2ea350457cd040118872e53c11bdf6cf1fa7e051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/braintree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/braintree/default.nix b/pkgs/development/python-modules/braintree/default.nix
index 13b06a77544e..95de2e8f5a4e 100644
--- a/pkgs/development/python-modules/braintree/default.nix
+++ b/pkgs/development/python-modules/braintree/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "braintree";
-  version = "4.41.0";
+  version = "4.42.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "braintree";
     repo = "braintree_python";
     rev = version;
-    hash = "sha256-5rTYRzlx/XueL6vF0/kM73bgN/QjvM55ZSLIWNI8YiQ=";
+    hash = "sha256-cpQjf/5Exfpb/NY9offI8U8ny2pKHqHW2PGfo8STE9w=";
   };
 
   build-system = [ setuptools ];
