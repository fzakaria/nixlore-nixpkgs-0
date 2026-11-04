From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scdl: 3.0.8 -> 3.0.9
Date: Wed, 04 Nov 2026 20:30:49 +0000
Message-ID: <583313.patch.36be63a0a849@nixpkgs.nixlore.dev>
In-Reply-To: <583313@nixpkgs.nixlore.dev>
References: <583313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583313/commits/36be63a0a8493f6aa56fcdcb0955a35d8aec1b0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
index 249e6bbfa624..f67eae68db10 100644
--- a/pkgs/by-name/sc/scdl/package.nix
+++ b/pkgs/by-name/sc/scdl/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "scdl";
-  version = "3.0.8";
+  version = "3.0.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dThICN/QF79LemNj621gX9EW4SXOs/hqPHLh0NGLxi8=";
+    hash = "sha256-vNWU6rLBoNH0CsAlOyYuO4HY3cNf636JMGqoc57ejWs=";
   };
 
   build-system = [ python3Packages.setuptools ];
