From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-six: 1.17.0.20251009 -> 1.17.0.20260518
Date: Thu, 09 Jul 2026 08:49:13 +0000
Message-ID: <539865.patch.7650fb37940d@nixpkgs.nixlore.dev>
In-Reply-To: <539865@nixpkgs.nixlore.dev>
References: <539865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539865/commits/7650fb37940d5c3472dc7610af764a1b92a03e2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-six/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-six/default.nix b/pkgs/development/python-modules/types-six/default.nix
index e2e946e75e2d..4a877e9ccfd8 100644
--- a/pkgs/development/python-modules/types-six/default.nix
+++ b/pkgs/development/python-modules/types-six/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-six";
-  version = "1.17.0.20251009";
+  version = "1.17.0.20260518";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_six";
     inherit (finalAttrs) version;
-    hash = "sha256-7+AwZOzQ/7D3r+EzmQojmNhJPY0cHMEP89/kdtV7pE8=";
+    hash = "sha256-sBltUYi9WJvFq5KQHtwaT/PF/UsNwZ0HSl8fghPlITo=";
   };
 
   build-system = [ setuptools ];
