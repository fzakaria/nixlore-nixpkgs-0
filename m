From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iplotx: 1.7.1 -> 1.9.0
Date: Thu, 09 Jul 2026 03:44:06 +0000
Message-ID: <539815.patch.aed0012c9030@nixpkgs.nixlore.dev>
In-Reply-To: <539815@nixpkgs.nixlore.dev>
References: <539815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539815/commits/aed0012c9030116e7c4e2c7133c0d8d098a7ce14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iplotx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iplotx/default.nix b/pkgs/development/python-modules/iplotx/default.nix
index 1c5b1dceeac8..39ea43b19baa 100644
--- a/pkgs/development/python-modules/iplotx/default.nix
+++ b/pkgs/development/python-modules/iplotx/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iplotx";
-  version = "1.7.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabilab";
     repo = "iplotx";
     tag = finalAttrs.version;
-    hash = "sha256-vLYjTYdt3ctaUwnzV73vNWu2uKpER92SH8uqeLR/G7M=";
+    hash = "sha256-5hZZtx9ZbAzM9Xvp8nf8wnF5S7O/tPC8zYmlFPecAZc=";
   };
 
   build-system = [ hatchling ];
