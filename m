From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] weblate: 5.14 -> 5.14.1
Date: Wed, 05 Nov 2025 13:01:35 +0000
Message-ID: <458810.patch.2af7f9453e04@nixpkgs.nixlore.dev>
In-Reply-To: <458810@nixpkgs.nixlore.dev>
References: <458810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458810/commits/2af7f9453e049f413044f7d55680263f8a42f331
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.14.1
---
 pkgs/by-name/we/weblate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 8a34ea867162..743fad429b99 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -22,7 +22,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.14";
+  version = "5.14.1";
 
   pyproject = true;
 
@@ -35,7 +35,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-XIaVM9bsgv6qJ1Q/6wzfO7D04WsUEkxNnJlyLd5+bY4=";
+    hash = "sha256-/XgscuFDbUqr9p3wiLzwsR3/BZhyjpznClZTQw4YGYU=";
   };
 
   build-system = with python.pkgs; [ setuptools ];
