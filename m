From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iocx: fix license
Date: Wed, 07 Oct 2026 10:31:17 +0000
Message-ID: <571266.patch.96a1a0eb3959@nixpkgs.nixlore.dev>
In-Reply-To: <571266@nixpkgs.nixlore.dev>
References: <571266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571266/commits/96a1a0eb3959b4219129700ab7226b397e8b8737
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/iocx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iocx/default.nix b/pkgs/development/python-modules/iocx/default.nix
index 27532ff417ba..2ea6e40e47c9 100644
--- a/pkgs/development/python-modules/iocx/default.nix
+++ b/pkgs/development/python-modules/iocx/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     description = "IOC extraction engine for PE binaries and text";
     homepage = "https://github.com/iocx-dev/iocx";
     changelog = "https://github.com/iocx-dev/iocx/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fab ];
   };
 })
