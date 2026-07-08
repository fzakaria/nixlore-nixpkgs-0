From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazy: 1.6 -> 2.0
Date: Wed, 08 Jul 2026 00:16:49 +0000
Message-ID: <539420.patch.23054e2043ec@nixpkgs.nixlore.dev>
In-Reply-To: <539420@nixpkgs.nixlore.dev>
References: <539420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539420/commits/23054e2043ecd712bfa8f327d2ee9793c151d51d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazy/default.nix b/pkgs/development/python-modules/lazy/default.nix
index ba9bdc9a6256..d123b94ff882 100644
--- a/pkgs/development/python-modules/lazy/default.nix
+++ b/pkgs/development/python-modules/lazy/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "lazy";
-  version = "1.6";
+  version = "2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cScyTscJ6DJPCMtGEcGr4Bd2vaU7uc5o3F36RsoO0+k=";
+    hash = "sha256-+S7A0y3WvRFd3sTjMjRz68C2gq1Yxqynjr/Z5tGqV3c=";
   };
 
   build-system = [ setuptools ];
