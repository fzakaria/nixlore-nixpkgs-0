From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] python3Packages.mwdblib: fix license
Date: Fri, 13 Nov 2026 11:32:23 +0000
Message-ID: <587622.patch.f94c71745cab@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/f94c71745cab6f0df1412b6479a1222f1db9e6c0
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/mwdblib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mwdblib/default.nix b/pkgs/development/python-modules/mwdblib/default.nix
index ded767977fa9..131d3fee5618 100644
--- a/pkgs/development/python-modules/mwdblib/default.nix
+++ b/pkgs/development/python-modules/mwdblib/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     description = "Python client library for the mwdb service";
     homepage = "https://github.com/CERT-Polska/mwdblib";
     changelog = "https://github.com/CERT-Polska/mwdblib/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "mwdb";
   };
