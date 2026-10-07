From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aionanoleaf2: 1.0.2 -> 1.0.4
Date: Wed, 07 Oct 2026 05:07:36 +0000
Message-ID: <571179.patch.d5d8db10292b@nixpkgs.nixlore.dev>
In-Reply-To: <571179@nixpkgs.nixlore.dev>
References: <571179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571179/commits/d5d8db10292ba5bc53e4685dd0dbc24420897942
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aionanoleaf2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionanoleaf2/default.nix b/pkgs/development/python-modules/aionanoleaf2/default.nix
index eb61eb10fded..12fc9bf1228c 100644
--- a/pkgs/development/python-modules/aionanoleaf2/default.nix
+++ b/pkgs/development/python-modules/aionanoleaf2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aionanoleaf2";
-  version = "1.0.2";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "loebi-ch";
     repo = "aionanoleaf2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Auh69JY07nnZKRUGPkaqo4DjZNeNkY8FIlsjch3JLu4=";
+    hash = "sha256-K2pGJe+oEmvQoKZZMFtTeVujm6xu2NPpBIDNzzH6u34=";
   };
 
   build-system = [ setuptools ];
