From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-paramiko: 5.0.0.20261006 -> 5.0.0.20261021
Date: Mon, 26 Oct 2026 18:21:16 +0000
Message-ID: <579329.patch.ba1fe50f3b19@nixpkgs.nixlore.dev>
In-Reply-To: <579329@nixpkgs.nixlore.dev>
References: <579329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579329/commits/ba1fe50f3b196e1c8127e910783de40426f17175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-paramiko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-paramiko/default.nix b/pkgs/development/python-modules/types-paramiko/default.nix
index f9b3811cebc5..14e12cb2d8f9 100644
--- a/pkgs/development/python-modules/types-paramiko/default.nix
+++ b/pkgs/development/python-modules/types-paramiko/default.nix
@@ -7,14 +7,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-paramiko";
-  version = "5.0.0.20261006";
+  version = "5.0.0.20261021";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "types_paramiko";
     inherit (finalAttrs) version;
-    hash = "sha256-MYFywJ3a5qaCknhrbr1XPCaoVbQqOobMpMIyp8EbJWo=";
+    hash = "sha256-F8VHYbRIyqYM8xzbsGlE4kuEHyGLLzAZZ8FAxjfsIbI=";
   };
 
   build-system = [ setuptools ];
