From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] weblate: 5.14.1 -> 5.14.2
Date: Wed, 05 Nov 2025 13:01:36 +0000
Message-ID: <458810.patch.a6322887dbab@nixpkgs.nixlore.dev>
In-Reply-To: <458810@nixpkgs.nixlore.dev>
References: <458810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458810/commits/a6322887dbab53ff8806758d99d379d07657403a
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.14.2
---
 pkgs/by-name/we/weblate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 743fad429b99..977d614d16b9 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -22,7 +22,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.14.1";
+  version = "5.14.2";
 
   pyproject = true;
 
@@ -35,7 +35,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-/XgscuFDbUqr9p3wiLzwsR3/BZhyjpznClZTQw4YGYU=";
+    hash = "sha256-3Z32Zq6CaAqXELKdmEZXO6ACE9ZA6OloW+cuu34DKX8=";
   };
 
   build-system = with python.pkgs; [ setuptools ];
