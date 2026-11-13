From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] python3Packages.parse: fix license
Date: Fri, 13 Nov 2026 11:32:10 +0000
Message-ID: <587622.patch.a94fa879bdbf@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/a94fa879bdbf55050c19b69fe29f6bbae5a0302d
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/parse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/parse/default.nix b/pkgs/development/python-modules/parse/default.nix
index de81338ceece..606cdf03ce50 100644
--- a/pkgs/development/python-modules/parse/default.nix
+++ b/pkgs/development/python-modules/parse/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     description = "parse() is the opposite of format()";
     homepage = "https://github.com/r1chardj0n3s/parse";
     changelog = "https://github.com/r1chardj0n3s/parse/releases/tag/v${finalAttrs.src.tag}";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ alunduil ];
   };
 })
