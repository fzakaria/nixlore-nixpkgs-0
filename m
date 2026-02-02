From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-deprecated: 1.3.1.20251101 -> 1.3.1.20260130
Date: Mon, 02 Feb 2026 03:11:10 +0000
Message-ID: <486141.patch.4632cf32353b@nixpkgs.nixlore.dev>
In-Reply-To: <486141@nixpkgs.nixlore.dev>
References: <486141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486141/commits/4632cf32353b6e1a79d0bf61b5d148fdfe599618
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-deprecated/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-deprecated/default.nix b/pkgs/development/python-modules/types-deprecated/default.nix
index b9d6243a8657..60820ab5295d 100644
--- a/pkgs/development/python-modules/types-deprecated/default.nix
+++ b/pkgs/development/python-modules/types-deprecated/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-deprecated";
-  version = "1.3.1.20251101";
+  version = "1.3.1.20260130";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_deprecated";
     inherit version;
-    hash = "sha256-8ALSZrcyAfRuxvxxLB8BYGfsbLRDV1Wc21DIawEJUac=";
+    hash = "sha256-cmsF5eZtQjWbHWYxg1sV3mJwJYjIpZuHeqSx4ThFNFA=";
   };
 
   build-system = [ setuptools ];
