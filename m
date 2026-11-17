From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.aiointercept: pin to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:13 +0000
Message-ID: <589427.patch.1852ab01a9d5@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/1852ab01a9d56e648daf4c260618ff318e3e85f9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With pytest 9.2 unset options become a fatal error.
---
 pkgs/development/python-modules/aiointercept/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiointercept/default.nix b/pkgs/development/python-modules/aiointercept/default.nix
index e6e5a4353e4a..301e3b14d26d 100644
--- a/pkgs/development/python-modules/aiointercept/default.nix
+++ b/pkgs/development/python-modules/aiointercept/default.nix
@@ -8,7 +8,7 @@
   lib,
   multidict,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   requests,
   yarl,
 }:
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     ddt
     httpx
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
     requests
   ];
 
