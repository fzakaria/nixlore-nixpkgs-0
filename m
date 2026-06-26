From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.asgiref: add miniharinn as maintainer
Date: Fri, 26 Jun 2026 18:30:59 +0000
Message-ID: <535764.patch.40533c258cd5@nixpkgs.nixlore.dev>
In-Reply-To: <535764@nixpkgs.nixlore.dev>
References: <535764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535764/commits/40533c258cd57706a03bef50efea1ee56b12ee65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5bd4f7ca04f3d7ff331f87e72faccd369539226a)
---
 pkgs/development/python-modules/asgiref/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asgiref/default.nix b/pkgs/development/python-modules/asgiref/default.nix
index 1012db942066..c0740de29df9 100644
--- a/pkgs/development/python-modules/asgiref/default.nix
+++ b/pkgs/development/python-modules/asgiref/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage (finalAttrs: {
     description = "Reference ASGI adapters and channel layers";
     homepage = "https://github.com/django/asgiref";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ miniharinn ];
   };
 })
