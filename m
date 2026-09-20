From: "George Sandeep" <illustrio7077@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] findimports: fix license
Date: Sun, 20 Sep 2026 20:50:06 +0000
Message-ID: <565340.patch.f9481a347ae3@nixpkgs.nixlore.dev>
In-Reply-To: <565340@nixpkgs.nixlore.dev>
References: <565340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565340/commits/f9481a347ae30f9a8c7159023cdc1fee21eac34a
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #564638
---
 pkgs/development/python-modules/findimports/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/findimports/default.nix b/pkgs/development/python-modules/findimports/default.nix
index a917a3f992ef..9b6c69116c56 100644
--- a/pkgs/development/python-modules/findimports/default.nix
+++ b/pkgs/development/python-modules/findimports/default.nix
@@ -28,10 +28,7 @@ buildPythonPackage rec {
     description = "Module for the analysis of Python import statements";
     homepage = "https://github.com/mgedmin/findimports";
     changelog = "https://github.com/mgedmin/findimports/blob/${src.tag}/CHANGES.rst";
-    license = with lib.licenses; [
-      gpl2Only # or
-      gpl3Only
-    ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "findimports";
   };
