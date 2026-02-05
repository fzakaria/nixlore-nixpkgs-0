From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.standardwebhooks: 1.4.1 -> 1.4.2
Date: Thu, 05 Feb 2026 16:52:15 +0000
Message-ID: <487343.patch.a37935c8af29@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/a37935c8af29e73af0c7bdf73ff7079ea8e6cee7
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/standardwebhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/standardwebhooks/default.nix b/pkgs/development/python-modules/standardwebhooks/default.nix
index aa9911c01cc0..994f2235d387 100644
--- a/pkgs/development/python-modules/standardwebhooks/default.nix
+++ b/pkgs/development/python-modules/standardwebhooks/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "standardwebhooks";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-kfS9kvz46TMjlTk21N1QpNlwUK7HQQvEjzCU41B+Kx8=";
+    hash = "sha256-IXBJLwnVkiGJozpFICsA9HgFH6nw09y6G/rg/I3GanU=";
   };
 
   build-system = [ hatchling ];
