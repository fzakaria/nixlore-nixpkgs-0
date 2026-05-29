From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packges.ajpy: fix license
Date: Fri, 29 May 2026 22:01:42 +0000
Message-ID: <525734.patch.871d42f4e29e@nixpkgs.nixlore.dev>
In-Reply-To: <525734@nixpkgs.nixlore.dev>
References: <525734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525734/commits/871d42f4e29e53f1559a84dd1787219cb030de69
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ajpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ajpy/default.nix b/pkgs/development/python-modules/ajpy/default.nix
index ecf43237c7d8..9d0dc702882a 100644
--- a/pkgs/development/python-modules/ajpy/default.nix
+++ b/pkgs/development/python-modules/ajpy/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "AJP package crafting library";
     homepage = "https://github.com/hypn0s/AJPy/";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.bsd3;
   };
 })
